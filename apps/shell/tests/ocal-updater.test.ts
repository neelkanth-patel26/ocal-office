import { createHash } from 'node:crypto'
import { mkdtempSync, rmSync, readFileSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { join } from 'node:path'
import { afterEach, beforeEach, expect, it, vi } from 'vitest'

const fetchMock = vi.fn()
const show = vi.fn()
const push = vi.fn()
const quit = vi.fn()
const once = vi.fn()
const spawn = vi.hoisted(() => vi.fn(() => ({ on: vi.fn(), unref: vi.fn() })))
let temp: string
vi.mock('node:child_process', () => ({ spawn }))
vi.mock('electron', () => ({
  app: { isPackaged: true, getVersion: () => '0.12.63', getPath: () => temp, quit, once },
  net: { fetch: fetchMock },
}))
vi.mock('electron-updater', () => ({ autoUpdater: {} }))
vi.mock('../src/main/update-window', () => ({
  showUpdateWindow: show,
  pushUpdateState: push,
  closeUpdateWindow: vi.fn(),
  setUpdateParentWindow: vi.fn(),
  isUpdateWindowOpen: () => false,
  clearUpdateState: vi.fn(),
  rememberUpdate: vi.fn(),
}))

const name = 'Ocal-Office-0.12.64-Setup.exe'
const url = 'https://github.com/neelkanth-patel26/ocal-office/releases/download/v0.12.64/' + name
const asset = {
  name,
  browser_download_url: url,
  size: 4,
  digest: 'sha256:' + createHash('sha256').update('test').digest('hex'),
}
const release = { tag_name: 'v0.12.64', assets: [asset] }
const platform = Object.getOwnPropertyDescriptor(process, 'platform')!
beforeEach(() => {
  vi.resetModules()
  vi.clearAllMocks()
  fetchMock.mockReset()
  Object.defineProperty(process, 'platform', { value: 'win32' })
  temp = mkdtempSync(join(tmpdir(), 'office-test-'))
})
afterEach(() => {
  vi.useRealTimers()
  Object.defineProperty(process, 'platform', platform)
  rmSync(temp, { recursive: true, force: true })
})
async function start() {
  const updater = await import('../src/main/updater')
  updater.initAutoUpdater(
    () => null,
    'stable',
    () => false,
  )
  return updater
}
it('uses one release request and only starts verified Inno setup on confirmed quit', async () => {
  const updater = await start()
  fetchMock
    .mockResolvedValueOnce(Response.json(release))
    .mockResolvedValueOnce(new Response('test'))
  expect(await updater.checkFromSettings()).toMatchObject({
    isUpdateAvailable: true,
    latestVersion: '0.12.64',
  })
  expect(fetchMock).toHaveBeenCalledTimes(1)
  const actions = show.mock.calls[0][2]
  actions.onDownload()
  await vi.waitFor(() => expect(push).toHaveBeenCalledWith({ phase: 'downloaded', percent: 100 }))
  expect(fetchMock.mock.calls[1][0]).toBe(url)
  actions.onInstall()
  expect(quit).toHaveBeenCalledOnce()
  expect(spawn).not.toHaveBeenCalled()
  expect(once.mock.calls[0][0]).toBe('will-quit')
  once.mock.calls[0][1]()
  expect(spawn).toHaveBeenCalledWith(
    expect.stringContaining(name),
    expect.arrayContaining(['/SILENT', '/UPDATE=1', '/RELAUNCH=1']),
    expect.objectContaining({ detached: true }),
  )
  expect(readFileSync(spawn.mock.calls[0][0], 'utf8')).toBe('test')
})
it('distinguishes an API failure or missing installer from an up-to-date installation', async () => {
  const updater = await start()
  fetchMock
    .mockResolvedValueOnce(new Response('', { status: 403 }))
    .mockResolvedValueOnce(Response.json({ ...release, assets: [] }))
    .mockResolvedValueOnce(Response.json({ tag_name: 'v0.12.63' }))
  expect((await updater.checkFromSettings()).latestVersion).toBeNull()
  expect((await updater.checkFromSettings()).latestVersion).toBeNull()
  expect(await updater.checkFromSettings()).toMatchObject({
    latestVersion: '0.12.63',
    isUpdateAvailable: false,
  })
  expect(show).not.toHaveBeenCalled()
})
it('rejects a same-length corrupt download after three retries', async () => {
  const updater = await start()
  fetchMock
    .mockResolvedValueOnce(Response.json(release))
    .mockImplementation(async () => new Response('oops'))
  await updater.checkFromSettings()
  show.mock.calls[0][2].onDownload()
  await vi.waitFor(() => expect(push).toHaveBeenCalledWith({ phase: 'error' }), { timeout: 8500 })
  expect(fetchMock).toHaveBeenCalledTimes(5)
  expect(once).not.toHaveBeenCalled()
}, 10000)

it('checks at startup and installs on exit without reopening when silent updates are enabled', async () => {
  vi.useFakeTimers()
  const updater = await import('../src/main/updater')
  fetchMock
    .mockResolvedValueOnce(Response.json(release))
    .mockResolvedValueOnce(new Response('test'))
  updater.initAutoUpdater(
    () => null,
    'stable',
    () => true,
    () => true,
  )
  await vi.advanceTimersByTimeAsync(3000)
  expect(fetchMock.mock.calls[0][0]).toBe(
    'https://api.github.com/repos/neelkanth-patel26/ocal-office/releases/latest',
  )
  await vi.waitFor(() => expect(push).toHaveBeenCalledWith({ phase: 'downloaded', percent: 100 }))
  expect(show).not.toHaveBeenCalled()
  expect(quit).not.toHaveBeenCalled()
  once.mock.calls[0][1]()
  expect(spawn.mock.calls[0][1]).toContain('/VERYSILENT')
  expect(spawn.mock.calls[0][1]).not.toContain('/RELAUNCH=1')
})
it('ignores the previous channel when its request finishes after a channel switch', async () => {
  const updater = await start()
  let finish!: (response: Response) => void
  fetchMock
    .mockReturnValueOnce(
      new Promise<Response>((resolve) => {
        finish = resolve
      }),
    )
    .mockResolvedValueOnce(Response.json([{ tag_name: 'v0.12.63' }]))
  const pending = updater.checkFromSettings()
  updater.applyUpdateChannel('beta')
  finish(Response.json(release))
  await pending
  expect(show).not.toHaveBeenCalled()
})
