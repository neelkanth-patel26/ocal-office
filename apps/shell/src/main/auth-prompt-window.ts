import { BrowserWindow, nativeTheme } from 'electron'

let signInWin: BrowserWindow | null = null

/**
 * Shows a modern, frameless, theme-aware modal card prompting the user to
 * sign in to use Ocal AI, with a primary button that opens Settings -> Account.
 */
export function showSignInPromptWindow(
  parent: BrowserWindow | null,
  onOpenAccountSettings: () => void,
): void {
  if (signInWin && !signInWin.isDestroyed()) {
    signInWin.show()
    signInWin.focus()
    return
  }

  const dark = nativeTheme.shouldUseDarkColors
  const bg = dark ? '#18181b' : '#ffffff'
  const card = dark ? '#222226' : '#f8fafc'
  const border = dark ? '#2e2e34' : '#e2e8f0'
  const text = dark ? '#f4f4f5' : '#0f172a'
  const muted = dark ? '#a1a1aa' : '#64748b'
  const btnBg = dark ? '#2a2a30' : '#f1f5f9'
  const btnHover = dark ? '#34343c' : '#e2e8f0'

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
    padding: 18px 24px 22px; border-radius: 12px;
  }
  .topbar {
    display: flex; align-items: center; justify-content: space-between;
    -webkit-app-region: drag;
  }
  .badge {
    font-size: 11px; font-weight: 600; padding: 3px 10px; border-radius: 999px;
    background: rgba(33, 89, 220, 0.14); color: #4f83ff;
  }
  .close-btn {
    -webkit-app-region: no-drag;
    width: 28px; height: 28px; border: none; border-radius: 7px;
    background: transparent; color: ${muted}; font-size: 15px;
    cursor: pointer; display: grid; place-items: center;
  }
  .close-btn:hover { background: ${btnBg}; color: ${text}; }
  .hero {
    display: flex; align-items: center; gap: 14px; margin-top: 14px;
  }
  .logo {
    width: 48px; height: 48px; flex-shrink: 0; border-radius: 13px;
  }
  h1 {
    margin: 0; font-size: 18px; font-weight: 700; letter-spacing: -0.02em;
  }
  .sub {
    margin-top: 3px; font-size: 12.5px; color: ${muted};
  }
  .info-card {
    margin-top: 16px; padding: 12px 14px; border-radius: 10px;
    background: ${card};
    font-size: 12.5px; line-height: 1.55; color: ${muted};
  }
  .actions {
    margin-top: auto; display: flex; gap: 10px; padding-top: 16px;
  }
  .btn {
    height: 38px; padding: 0 16px; border-radius: 9px; font-size: 13px; font-weight: 600;
    cursor: pointer; border: none; background: ${btnBg}; color: ${text};
    transition: background 0.12s ease;
  }
  .btn:hover { background: ${btnHover}; }
  .btn.primary {
    flex: 1; background: #2159dc; color: #ffffff;
  }
  .btn.primary:hover { background: #1a4bc0; }
</style>
</head>
<body>
  <div class="shell">
    <div class="topbar">
      <span class="badge">Sign in required</span>
      <button class="close-btn" id="closeBtn" title="Close">✕</button>
    </div>
    <div class="hero">
      <svg class="logo" viewBox="0 0 240 240" fill="none" xmlns="http://www.w3.org/2000/svg">
        <rect width="240" height="240" rx="56" fill="#2159DC"/>
        <circle cx="120" cy="120" r="54" stroke="#FFFFFF" stroke-width="22"/>
        <circle cx="120" cy="120" r="20" fill="#6CE1D2"/>
      </svg>
      <div>
        <h1>Sign in to use Ocal AI</h1>
        <div class="sub">Connect your Gaming Network Studio account</div>
      </div>
    </div>
    <div class="info-card">
      An active Ocal account session is required to run any AI feature across Docs, Sheets, Slides, PDF, Markdown, or HTML.
    </div>
    <div class="actions">
      <button class="btn" id="cancelBtn">Cancel</button>
      <button class="btn primary" id="goSettingsBtn">Go to Account Settings</button>
    </div>
  </div>
  <script>
    document.getElementById('closeBtn').onclick = () => window.close();
    document.getElementById('cancelBtn').onclick = () => window.close();
    window.addEventListener('keydown', (e) => { if (e.key === 'Escape') window.close(); });
    document.getElementById('goSettingsBtn').onclick = () => {
      window.location.href = 'ocal-auth://account-settings';
    };
  </script>
</body>
</html>`

  const win = new BrowserWindow({
    width: 430,
    height: 290,
    parent: parent && !parent.isDestroyed() ? parent : undefined,
    modal: Boolean(parent && !parent.isDestroyed()),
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

  signInWin = win
  win.setMenuBarVisibility(false)

  win.webContents.on('will-navigate', (e, url) => {
    if (url.startsWith('ocal-auth://account-settings')) {
      e.preventDefault()
      if (!win.isDestroyed()) win.close()
      onOpenAccountSettings()
    }
  })

  win.once('ready-to-show', () => {
    if (!win.isDestroyed()) win.show()
  })
  win.on('closed', () => {
    if (signInWin === win) signInWin = null
  })

  void win.loadURL(`data:text/html;charset=utf-8,${encodeURIComponent(html)}`)
}
