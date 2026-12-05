import { BrowserWindow, nativeTheme } from 'electron'

export interface StyledMessageBoxOptions {
  readonly type?: 'warning' | 'info' | 'error' | 'question' | 'none'
  readonly message: string
  readonly detail?: string
  readonly buttons: readonly string[]
  readonly defaultId?: number
  readonly cancelId?: number
}

function escapeHtml(text: string): string {
  return text
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&#39;')
}

/**
 * Displays a frameless, shadowless, theme-aware modal dialog styled to match
 * Ocal Office instead of the native OS `dialog.showMessageBox`.
 */
export function showStyledMessageBox(
  parent: BrowserWindow | null | undefined,
  options: StyledMessageBoxOptions,
): Promise<{ response: number }> {
  const dark = nativeTheme.shouldUseDarkColors
  const bg = dark ? '#18181b' : '#ffffff'
  const card = dark ? '#222226' : '#f8fafc'
  const text = dark ? '#f4f4f5' : '#0f172a'
  const muted = dark ? '#a1a1aa' : '#64748b'
  const btnBg = dark ? '#2a2a30' : '#f1f5f9'
  const btnHover = dark ? '#34343c' : '#e2e8f0'

  const defaultId = options.defaultId ?? 0
  const cancelId = options.cancelId ?? Math.max(0, options.buttons.length - 1)
  const kind = options.type ?? 'warning'

  const iconMarkup =
    kind === 'warning'
      ? `<div class="icon-wrap warn">
          <svg width="24" height="24" viewBox="0 0 24 24" fill="none">
            <path d="M12 3.5L21 19.5H3L12 3.5Z" stroke="#d97706" stroke-width="2" stroke-linejoin="round"/>
            <path d="M12 9.5V14" stroke="#d97706" stroke-width="2" stroke-linecap="round"/>
            <circle cx="12" cy="17" r="1.1" fill="#d97706"/>
          </svg>
        </div>`
      : kind === 'error'
        ? `<div class="icon-wrap err">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none">
              <circle cx="12" cy="12" r="9" stroke="#dc2626" stroke-width="2"/>
              <path d="M9 9L15 15M15 9L9 15" stroke="#dc2626" stroke-width="2" stroke-linecap="round"/>
            </svg>
          </div>`
        : `<div class="icon-wrap info">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none">
              <circle cx="12" cy="12" r="9" stroke="#2159DC" stroke-width="2"/>
              <path d="M12 11V16" stroke="#2159DC" stroke-width="2" stroke-linecap="round"/>
              <circle cx="12" cy="8" r="1.1" fill="#2159DC"/>
            </svg>
          </div>`

  const buttonsHtml = options.buttons
    .map((label, idx) => {
      const isPrimary = idx === defaultId
      return `<button class="btn${isPrimary ? ' primary' : ''}" data-idx="${idx}">${escapeHtml(label)}</button>`
    })
    .join('')

  const detailHtml = options.detail
    ? `<div class="detail">${escapeHtml(options.detail)}</div>`
    : ''

  const hasDetail = Boolean(options.detail)
  const height = hasDetail ? 236 : 200

  const html = `<!doctype html>
<html>
<head>
<meta charset="utf-8" />
<style>
  * { box-sizing: border-box; user-select: none; }
  html, body {
    margin: 0; padding: 0; width: 100%; height: 100%;
    font-family: 'Segoe UI', -apple-system, BlinkMacSystemFont, sans-serif;
    background: ${bg}; color: ${text}; overflow: hidden;
  }
  .shell {
    height: 100%; display: flex; flex-direction: column;
    padding: 16px 22px 20px; border-radius: 12px;
  }
  .topbar {
    display: flex; align-items: center; justify-content: space-between;
    -webkit-app-region: drag;
  }
  .brand {
    display: flex; align-items: center; gap: 8px;
    font-size: 12px; font-weight: 600; color: ${muted};
  }
  .brand-dot {
    width: 8px; height: 8px; border-radius: 999px; background: #2159dc;
  }
  .close-btn {
    -webkit-app-region: no-drag;
    width: 28px; height: 28px; border: none; border-radius: 7px;
    background: transparent; color: ${muted}; font-size: 15px;
    cursor: pointer; display: grid; place-items: center;
  }
  .close-btn:hover { background: ${btnBg}; color: ${text}; }
  .hero {
    display: flex; align-items: flex-start; gap: 14px; margin-top: 14px;
  }
  .icon-wrap {
    width: 42px; height: 42px; border-radius: 11px; flex-shrink: 0;
    display: grid; place-items: center;
  }
  .icon-wrap.warn { background: rgba(245, 158, 11, 0.14); }
  .icon-wrap.err { background: rgba(220, 38, 38, 0.14); }
  .icon-wrap.info { background: rgba(33, 89, 220, 0.14); }
  .copy { min-width: 0; flex: 1; }
  h1 {
    margin: 2px 0 0; font-size: 16px; font-weight: 700;
    letter-spacing: -0.015em; line-height: 1.35;
  }
  .detail {
    margin-top: 8px; padding: 10px 12px; border-radius: 9px;
    background: ${card}; font-size: 12.5px; line-height: 1.45; color: ${muted};
    white-space: pre-line;
  }
  .actions {
    margin-top: auto; display: flex; justify-content: flex-end; gap: 8px; padding-top: 16px;
  }
  .btn {
    height: 36px; padding: 0 16px; border-radius: 8px; font-size: 13px; font-weight: 600;
    cursor: pointer; border: none; background: ${btnBg}; color: ${text};
    transition: background 0.12s ease;
  }
  .btn:hover { background: ${btnHover}; }
  .btn.primary {
    background: #2159dc; color: #ffffff;
  }
  .btn.primary:hover { background: #1a4bc0; }
</style>
</head>
<body>
  <div class="shell">
    <div class="topbar">
      <div class="brand">
        <span class="brand-dot"></span>
        <span>Ocal Office</span>
      </div>
      <button class="close-btn" id="closeBtn" title="Close">✕</button>
    </div>
    <div class="hero">
      ${iconMarkup}
      <div class="copy">
        <h1>${escapeHtml(options.message)}</h1>
        ${detailHtml}
      </div>
    </div>
    <div class="actions">
      ${buttonsHtml}
    </div>
  </div>
  <script>
    const pick = (idx) => {
      window.location.href = 'ocal-dialog://choice/' + idx;
    };
    document.querySelectorAll('.btn').forEach((btn) => {
      btn.addEventListener('click', () => pick(btn.getAttribute('data-idx')));
    });
    document.getElementById('closeBtn').onclick = () => pick(${cancelId});
    window.addEventListener('keydown', (e) => {
      if (e.key === 'Escape') pick(${cancelId});
      else if (e.key === 'Enter') pick(${defaultId});
    });
  </script>
</body>
</html>`

  return new Promise<{ response: number }>((resolve) => {
    let settled = false
    const finish = (response: number) => {
      if (settled) return
      settled = true
      resolve({ response })
    }

    const hasParent = Boolean(parent && !parent.isDestroyed())
    const win = new BrowserWindow({
      width: 440,
      height,
      parent: hasParent ? (parent ?? undefined) : undefined,
      modal: hasParent,
      frame: false,
      resizable: false,
      minimizable: false,
      maximizable: false,
      show: false,
      backgroundColor: bg,
      hasShadow: false,
      roundedCorners: true,
      webPreferences: {
        contextIsolation: true,
        nodeIntegration: false,
        sandbox: true,
      },
    })

    win.setMenuBarVisibility(false)

    win.webContents.on('will-navigate', (e, url) => {
      if (!url.startsWith('ocal-dialog://choice/')) return
      e.preventDefault()
      const idx = Number(url.slice('ocal-dialog://choice/'.length))
      finish(Number.isInteger(idx) && idx >= 0 && idx < options.buttons.length ? idx : cancelId)
      if (!win.isDestroyed()) win.close()
    })

    win.once('ready-to-show', () => {
      if (!win.isDestroyed()) win.show()
    })

    win.on('closed', () => {
      finish(cancelId)
    })

    void win.loadURL(`data:text/html;charset=utf-8,${encodeURIComponent(html)}`)
  })
}
