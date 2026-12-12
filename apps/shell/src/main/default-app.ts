import { execFile } from 'node:child_process'
import { existsSync, readFileSync } from 'node:fs'
import { homedir } from 'node:os'
import { dirname, join } from 'node:path'
import { decodeCommandOutput } from '@genoffice/electron-utils'
import type { DefaultAppStatus } from '../shared/home-api'

// macOS writes the LaunchServices user choice via osascript (no helper binary to
// ship), Linux via xdg-mime; Windows apps cannot set defaults, only open the page.

interface OfficeType {
  ext: string
  uti: string
  mime: string
  /** Windows ProgId written by installer.iss (OcalOffice.*) or legacy NSIS */
  progId: string
  ocalProgId: string
}

export const OFFICE_TYPES: readonly OfficeType[] = [
  {
    ext: 'docx',
    uti: 'org.openxmlformats.wordprocessingml.document',
    mime: 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    progId: 'Word Document',
    ocalProgId: 'OcalOffice.DOCX',
  },
  {
    ext: 'xlsx',
    uti: 'org.openxmlformats.spreadsheetml.sheet',
    mime: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    progId: 'Excel Workbook',
    ocalProgId: 'OcalOffice.XLSX',
  },
  {
    ext: 'xlsm',
    uti: 'org.openxmlformats.spreadsheetml.sheet.macroenabled',
    mime: 'application/vnd.ms-excel.sheet.macroEnabled.12',
    progId: 'Excel Macro-Enabled Workbook',
    ocalProgId: 'OcalOffice.XLSX',
  },
  {
    ext: 'xls',
    uti: 'com.microsoft.excel.xls',
    mime: 'application/vnd.ms-excel',
    progId: 'Excel 97-2003 Workbook',
    ocalProgId: 'OcalOffice.XLSX',
  },
  {
    ext: 'pptx',
    uti: 'org.openxmlformats.presentationml.presentation',
    mime: 'application/vnd.openxmlformats-officedocument.presentationml.presentation',
    progId: 'PowerPoint Presentation',
    ocalProgId: 'OcalOffice.PPTX',
  },
]

const WINDOWS_LINEUP_ASSOCS: ReadonlyArray<readonly [string, string, string]> = [
  ['.docx', 'OcalOffice.DOCX', 'Ocal Office Document'],
  ['.doc', 'OcalOffice.DOCX', 'Ocal Office Document'],
  ['.odt', 'OcalOffice.DOCX', 'Ocal Office Document'],
  ['.hwpx', 'OcalOffice.DOCX', 'Ocal Office Document'],
  ['.xlsx', 'OcalOffice.XLSX', 'Ocal Office Spreadsheet'],
  ['.xlsm', 'OcalOffice.XLSX', 'Ocal Office Spreadsheet'],
  ['.xls', 'OcalOffice.XLSX', 'Ocal Office Spreadsheet'],
  ['.ods', 'OcalOffice.XLSX', 'Ocal Office Spreadsheet'],
  ['.csv', 'OcalOffice.XLSX', 'Ocal Office Spreadsheet'],
  ['.pptx', 'OcalOffice.PPTX', 'Ocal Office Presentation'],
  ['.ppt', 'OcalOffice.PPTX', 'Ocal Office Presentation'],
  ['.odp', 'OcalOffice.PPTX', 'Ocal Office Presentation'],
  ['.md', 'OcalOffice.MD', 'Ocal Markdown Document'],
  ['.markdown', 'OcalOffice.MD', 'Ocal Markdown Document'],
  ['.txt', 'OcalOffice.TXT', 'Ocal Text Document'],
  ['.log', 'OcalOffice.TXT', 'Ocal Text Document'],
  ['.json', 'OcalOffice.JSON', 'Ocal JSON Document'],
  ['.html', 'OcalOffice.HTML', 'Ocal HTML Document'],
  ['.htm', 'OcalOffice.HTML', 'Ocal HTML Document'],
  ['.pdf', 'OcalOffice.PDF', 'Ocal PDF Document'],
]

const LINUX_DESKTOP_ID = 'genoffice.desktop'
const WINDOWS_DEFAULT_APPS_URL = 'ms-settings:defaultapps'

export type RunCommand = (cmd: string, args: string[]) => Promise<string>

export interface DefaultAppDeps {
  platform: NodeJS.Platform
  /** packaged app only: dev builds run inside Electron.app and must never claim the types */
  packaged: boolean
  exePath: string
  run: RunCommand
  openExternal: (url: string) => Promise<void>
  readFile?: (path: string) => string
}

export interface DefaultAppService {
  status(): Promise<DefaultAppStatus>
  /** apply (mac/linux) or open the system page (win); resolves to the status afterwards */
  set(): Promise<DefaultAppStatus>
}

const UNSUPPORTED: DefaultAppStatus = { state: 'unsupported', others: [], manualOnly: false }

export function execFileRunner(cmd: string, args: string[]): Promise<string> {
  return new Promise((resolve, reject) => {
    execFile(
      cmd,
      args,
      { timeout: 15_000, windowsHide: true, encoding: 'buffer' },
      (err, stdout) => {
        if (err) reject(err)
        else resolve(decodeCommandOutput(stdout))
      },
    )
  })
}

/** /Applications/GenOffice.app/Contents/MacOS/GenOffice → /Applications/GenOffice.app */
export function macAppBundlePath(exePath: string): string | null {
  let dir = exePath
  for (let i = 0; i < 6; i++) {
    dir = dirname(dir)
    if (dir.endsWith('.app')) return dir
    if (dir === dirname(dir)) break
  }
  return null
}

// JXA: argv[0] = our .app path, argv[1..] = UTIs → JSON [{uti, id, name}] of the
// current handler per type (id === own bundle id when we are the default).
const MAC_STATUS_SCRIPT = `function run(argv) {
  ObjC.import('CoreServices'); ObjC.import('AppKit')
  var ws = $.NSWorkspace.sharedWorkspace
  var me = $.NSBundle.bundleWithPath(argv[0]).bundleIdentifier.js
  var out = { me: me, types: [] }
  for (var i = 1; i < argv.length; i++) {
    var ref = $.LSCopyDefaultRoleHandlerForContentType($(argv[i]), 0xFFFFFFFF)
    var obj = ObjC.castRefToObject(ref)
    var id = obj.isNil() ? null : obj.js
    var name = null
    if (id) {
      var url = ws.URLForApplicationWithBundleIdentifier(id)
      if (!url.isNil()) {
        var b = $.NSBundle.bundleWithURL(url)
        name = ObjC.unwrap(b.objectForInfoDictionaryKey('CFBundleDisplayName')) ||
          ObjC.unwrap(b.objectForInfoDictionaryKey('CFBundleName')) || null
      }
    }
    out.types.push({ uti: argv[i], id: id, name: name })
  }
  return JSON.stringify(out)
}`

const MAC_SET_SCRIPT = `function run(argv) {
  ObjC.import('CoreServices')
  var me = $.NSBundle.bundleWithPath(argv[0]).bundleIdentifier.js
  var failed = []
  for (var i = 1; i < argv.length; i++) {
    if ($.LSSetDefaultRoleHandlerForContentType($(argv[i]), 0xFFFFFFFF, $(me)) !== 0) failed.push(argv[i])
  }
  return JSON.stringify({ me: me, failed: failed })
}`

function summarize(owners: Array<string | null>, ours: (id: string) => boolean): DefaultAppStatus {
  const others: string[] = []
  let allOurs = true
  let known = false
  for (const owner of owners) {
    if (owner === null) {
      allOurs = false
      continue
    }
    known = true
    if (ours(owner)) continue
    allOurs = false
    if (!others.includes(owner)) others.push(owner)
  }
  if (!known) return { state: 'unknown', others: [], manualOnly: false }
  return { state: allOurs ? 'default' : 'other', others, manualOnly: false }
}

export function parseMacStatus(json: string): DefaultAppStatus {
  const data = JSON.parse(json) as {
    me: string
    types: Array<{ id: string | null; name: string | null }>
  }
  const owners = data.types.map((t) =>
    t.id === null ? null : t.id === data.me ? data.me : (t.name ?? t.id),
  )
  return summarize(owners, (id) => id === data.me)
}

export function parseLinuxStatus(outputs: string[]): DefaultAppStatus {
  const owners = outputs.map((o) => o.trim() || null)
  return summarize(owners, (id) => id === LINUX_DESKTOP_ID)
}

/** value of a `reg query` line: `    ProgId    REG_SZ    Word.Document.12` */
export function parseRegValue(output: string): string | null {
  for (const line of output.split(/\r?\n/)) {
    const m = /^\s*\S.*?\s+REG_\w+\s+(.+?)\s*$/.exec(line)
    if (m) return m[1]
  }
  return null
}

function linuxDesktopName(id: string, readFile: (p: string) => string): string {
  const dirs = [
    join(homedir(), '.local/share/applications'),
    '/usr/local/share/applications',
    '/usr/share/applications',
  ]
  for (const dir of dirs) {
    try {
      const m = /^Name=(.+)$/m.exec(readFile(join(dir, id)))
      if (m) return m[1].trim()
    } catch {
      // not installed there
    }
  }
  return id.replace(/\.desktop$/, '')
}

export function createDefaultAppService(deps: DefaultAppDeps): DefaultAppService {
  const readFile = deps.readFile ?? ((p: string) => readFileSync(p, 'utf8'))
  const utis = OFFICE_TYPES.map((t) => t.uti)
  const mimes = OFFICE_TYPES.map((t) => t.mime)

  const macBundle = deps.platform === 'darwin' ? macAppBundlePath(deps.exePath) : null

  async function status(): Promise<DefaultAppStatus> {
    if (!deps.packaged && deps.platform !== 'win32') return UNSUPPORTED
    try {
      if (deps.platform === 'darwin') {
        if (!macBundle) return UNSUPPORTED
        const out = await deps.run('osascript', [
          '-l',
          'JavaScript',
          '-e',
          MAC_STATUS_SCRIPT,
          macBundle,
          ...utis,
        ])
        return parseMacStatus(out)
      }
      if (deps.platform === 'linux') {
        const outs = await Promise.all(
          mimes.map((m) => deps.run('xdg-mime', ['query', 'default', m])),
        )
        const st = parseLinuxStatus(outs)
        return { ...st, others: st.others.map((id) => linuxDesktopName(id, readFile)) }
      }
      if (deps.platform === 'win32') {
        const owners = await Promise.all(OFFICE_TYPES.map((t) => windowsOwner(t)))
        const st = summarize(owners, (id) =>
          OFFICE_TYPES.some((t) => t.ocalProgId === id || t.progId === id),
        )
        const names = await Promise.all(st.others.map((id) => windowsProgIdName(id)))
        return { ...st, others: [...new Set(names)], manualOnly: true }
      }
    } catch {
      return { state: 'unknown', others: [], manualOnly: deps.platform === 'win32' }
    }
    return UNSUPPORTED
  }

  async function windowsOwner(t: OfficeType): Promise<string | null> {
    const userChoice = `HKCU\\Software\\Microsoft\\Windows\\CurrentVersion\\Explorer\\FileExts\\.${t.ext}\\UserChoice`
    try {
      const v = parseRegValue(await deps.run('reg', ['query', userChoice, '/v', 'ProgId']))
      if (v) return v
    } catch {
      // no explicit user choice: fall through to the class default
    }
    try {
      return parseRegValue(await deps.run('reg', ['query', `HKCR\\.${t.ext}`, '/ve']))
    } catch {
      return null
    }
  }

  async function windowsProgIdName(progId: string): Promise<string> {
    try {
      const name =
        parseRegValue(await deps.run('reg', ['query', `HKCR\\${progId}`, '/ve'])) ?? progId
      // A code page we still cannot decode would surface as replacement
      // characters. The ProgId is ASCII and stays readable, so prefer it.
      return name.includes('\uFFFD') ? progId : name
    } catch {
      return progId
    }
  }

  function resolveWindowsExePath(): string | null {
    if (deps.packaged && deps.exePath) return deps.exePath
    if (deps.exePath && /ocal office\.exe$/i.test(deps.exePath)) return deps.exePath
    const candidates = [
      process.env.LOCALAPPDATA
        ? join(process.env.LOCALAPPDATA, 'Programs', 'Ocal Office', 'Ocal Office.exe')
        : '',
      'C:\\Program Files\\Ocal Office\\Ocal Office.exe',
      'C:\\Program Files (x86)\\Ocal Office\\Ocal Office.exe',
    ].filter(Boolean)
    for (const c of candidates) {
      if (existsSync(c)) return c
    }
    return null
  }

  async function registerWindowsLineup(): Promise<void> {
    const exePath = resolveWindowsExePath()
    if (!exePath) return
    const capKey = 'HKCU\\Software\\OcalOffice\\Capabilities'
    const assocKey = `${capKey}\\FileAssociations`
    const appKey = 'HKCU\\Software\\Classes\\Applications\\Ocal Office.exe'
    const supportedKey = `${appKey}\\SupportedTypes`
    const cmd = `"${exePath}" "%1"`
    const ops: Array<Promise<string>> = [
      deps.run('reg', ['add', capKey, '/v', 'ApplicationName', '/d', 'Ocal Office', '/f']),
      deps.run('reg', ['add', capKey, '/v', 'ApplicationIcon', '/d', `${exePath},0`, '/f']),
      deps.run('reg', [
        'add',
        capKey,
        '/v',
        'ApplicationDescription',
        '/d',
        'Modern AI-native Office suite for documents, spreadsheets, presentations, PDFs, and Markdown',
        '/f',
      ]),
      deps.run('reg', [
        'add',
        'HKCU\\Software\\RegisteredApplications',
        '/v',
        'Ocal Office',
        '/d',
        'Software\\OcalOffice\\Capabilities',
        '/f',
      ]),
      deps.run('reg', ['add', appKey, '/ve', '/d', 'Ocal Office', '/f']),
      deps.run('reg', ['add', appKey, '/v', 'FriendlyAppName', '/d', 'Ocal Office', '/f']),
      deps.run('reg', ['add', `${appKey}\\DefaultIcon`, '/ve', '/d', `${exePath},0`, '/f']),
      deps.run('reg', ['add', `${appKey}\\shell\\open`, '/v', 'FriendlyAppName', '/d', 'Ocal Office', '/f']),
      deps.run('reg', ['add', `${appKey}\\shell\\open\\command`, '/ve', '/d', cmd, '/f']),
    ]
    const seenProgIds = new Set<string>()
    for (const [ext, progId, desc] of WINDOWS_LINEUP_ASSOCS) {
      ops.push(deps.run('reg', ['add', assocKey, '/v', ext, '/d', progId, '/f']))
      ops.push(deps.run('reg', ['add', supportedKey, '/v', ext, '/d', '', '/f']))
      if (!seenProgIds.has(progId)) {
        seenProgIds.add(progId)
        const icon = join(dirname(exePath), progId.slice('OcalOffice.'.length).toLowerCase() + '.ico')
        ops.push(
          deps.run('reg', ['add', `HKCU\\Software\\Classes\\${progId}`, '/ve', '/d', desc, '/f']),
          deps.run('reg', [
            'add',
            `HKCU\\Software\\Classes\\${progId}\\DefaultIcon`,
            '/ve',
            '/d',
            `${existsSync(icon) ? icon : exePath},0`,
            '/f',
          ]),
          deps.run('reg', [
            'add',
            `HKCU\\Software\\Classes\\${progId}\\shell\\open`,
            '/v',
            'FriendlyAppName',
            '/d',
            'Ocal Office',
            '/f',
          ]),
          deps.run('reg', [
            'add',
            `HKCU\\Software\\Classes\\${progId}\\shell\\open\\command`,
            '/ve',
            '/d',
            cmd,
            '/f',
          ]),
        )
      }
    }
    await Promise.allSettled(ops)
  }

  async function set(): Promise<DefaultAppStatus> {
    if (!deps.packaged && deps.platform !== 'win32') return UNSUPPORTED
    try {
      if (deps.platform === 'darwin' && macBundle) {
        await deps.run('osascript', ['-l', 'JavaScript', '-e', MAC_SET_SCRIPT, macBundle, ...utis])
      } else if (deps.platform === 'linux') {
        await deps.run('xdg-mime', ['default', LINUX_DESKTOP_ID, ...mimes])
      } else if (deps.platform === 'win32') {
        await registerWindowsLineup()
        await deps.openExternal(WINDOWS_DEFAULT_APPS_URL)
      }
    } catch {
      // status() below reports whatever actually stuck
    }
    return status()
  }

  return { status, set }
}
