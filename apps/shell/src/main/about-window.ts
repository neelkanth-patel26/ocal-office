import { BrowserWindow, nativeTheme } from 'electron'

let aboutWin: BrowserWindow | null = null

/**
 * Shows a modern, frameless, theme-aware About Ocal Office modal card
 * centered over the parent window.
 */
export function showAboutWindow(
  parent: BrowserWindow | null,
  version: string,
  onCheckUpdates: () => void,
): void {
  if (aboutWin && !aboutWin.isDestroyed()) {
    aboutWin.show()
    aboutWin.focus()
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

  const safeVersion = version.replace(/[<>&"']/g, '')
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
    padding: 20px 24px 22px; border-radius: 12px;
  }
  .topbar {
    display: flex; justify-content: flex-end; -webkit-app-region: drag;
  }
  .close-btn {
    -webkit-app-region: no-drag;
    width: 28px; height: 28px; border: none; border-radius: 7px;
    background: transparent; color: ${muted}; font-size: 16px;
    cursor: pointer; display: grid; place-items: center;
  }
  .close-btn:hover { background: ${btnBg}; color: ${text}; }
  .hero {
    display: flex; flex-direction: column; align-items: center; text-align: center;
    margin-top: 2px;
  }
  .logo {
    width: 58px; height: 58px; border-radius: 15px;
    margin-bottom: 14px;
  }
  h1 {
    margin: 0; font-size: 20px; font-weight: 700; letter-spacing: -0.02em;
  }
  .ver-pill {
    margin-top: 6px; font-size: 11.5px; font-weight: 600;
    padding: 3px 10px; border-radius: 999px;
    background: rgba(33, 89, 220, 0.14); color: #4f83ff;
  }
  .meta-card {
    margin-top: 18px; padding: 12px 14px; border-radius: 10px;
    background: ${card};
    text-align: center; font-size: 12px; line-height: 1.6; color: ${muted};
  }
  .meta-card strong { color: ${text}; font-weight: 600; }
  .actions {
    margin-top: auto; display: flex; gap: 10px; padding-top: 16px;
  }
  .btn {
    flex: 1; height: 36px; border-radius: 9px; font-size: 12.5px; font-weight: 600;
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
      <button class="close-btn" id="closeBtn" title="Close">✕</button>
    </div>
    <div class="hero">
      <svg class="logo" viewBox="0 0 240 240" fill="none" xmlns="http://www.w3.org/2000/svg">
        <rect width="240" height="240" rx="56" fill="#2159DC"/>
        <circle cx="120" cy="120" r="54" stroke="#FFFFFF" stroke-width="22"/>
        <circle cx="120" cy="120" r="20" fill="#6CE1D2"/>
      </svg>
      <h1>Ocal Office</h1>
      <div class="ver-pill">Version ${safeVersion}</div>
    </div>
    <div class="meta-card">
      <div><strong>Gaming Network Studio</strong></div>
      <div>Ocal Office &bull; Apache-2.0 License</div>
    </div>
    <div class="actions">
      <button class="btn" id="copyBtn">Copy Version</button>
      <button class="btn primary" id="updateBtn">Check for Updates</button>
    </div>
  </div>
  <script>
    const closeBtn = document.getElementById('closeBtn');
    const copyBtn = document.getElementById('copyBtn');
    const updateBtn = document.getElementById('updateBtn');
    closeBtn.onclick = () => window.close();
    window.addEventListener('keydown', (e) => { if (e.key === 'Escape') window.close(); });
    copyBtn.onclick = async () => {
      try {
        await navigator.clipboard.writeText('Ocal Office ${safeVersion}');
        copyBtn.textContent = '✓ Copied';
        setTimeout(() => { copyBtn.textContent = 'Copy Version'; }, 1500);
      } catch {}
    };
    updateBtn.onclick = () => {
      window.location.href = 'ocal-about://check-updates';
    };
  </script>
</body>
</html>`

  const win = new BrowserWindow({
    width: 420,
    height: 345,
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

  aboutWin = win
  win.setMenuBarVisibility(false)

  win.webContents.on('will-navigate', (e, url) => {
    if (url.startsWith('ocal-about://check-updates')) {
      e.preventDefault()
      if (!win.isDestroyed()) win.close()
      onCheckUpdates()
    }
  })

  win.once('ready-to-show', () => {
    if (!win.isDestroyed()) win.show()
  })
  win.on('closed', () => {
    if (aboutWin === win) aboutWin = null
  })

  void win.loadURL(`data:text/html;charset=utf-8,${encodeURIComponent(html)}`)
}
