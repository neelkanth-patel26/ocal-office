import { app, net, safeStorage } from 'electron'
import { existsSync, readFileSync, mkdirSync, writeFileSync, renameSync, rmSync } from 'node:fs'
import { join } from 'node:path'
import type { AccountLoginEvent, AccountStatus } from '../shared/home-api'

export function ocalAccountOrigin(): string {
  const url = new URL(process.env.OCAL_ACCOUNT_URL || 'https://www.gamingnetworkstudio.com')
  if (url.protocol !== 'https:' && !(url.protocol === 'http:' && ['localhost', '127.0.0.1'].includes(url.hostname))) throw new Error('Account URL must use HTTPS')
  if (url.username || url.password || url.pathname !== '/' || url.search || url.hash) throw new Error('Account URL must be an origin')
  return url.origin
}

export function ocalAccountPage(page: 'login' | 'account' | 'connect'): string {
  return `${ocalAccountOrigin()}/ocal-office/${page}`
}

const authPath = () => join(app.getPath('userData'), 'ocal-account.enc')
type StoredAccount = { token: string; origin: string; expiresAt: number }
function load(): StoredAccount | null {
  try {
    if (!existsSync(authPath()) || !safeStorage.isEncryptionAvailable()) return null
    const value = JSON.parse(safeStorage.decryptString(readFileSync(authPath()))) as StoredAccount
    if (value.origin !== ocalAccountOrigin() || !/^[A-Za-z0-9_-]{43}$/.test(value.token) || value.expiresAt <= Date.now()) return null
    return value
  } catch { return null }
}
function persist(value: StoredAccount): void {
  if (!safeStorage.isEncryptionAvailable() || (process.platform === 'linux' && safeStorage.getSelectedStorageBackend() === 'basic_text'))
    throw new Error('OS credential encryption is unavailable')
  mkdirSync(app.getPath('userData'), { recursive: true })
  const temp = `${authPath()}.tmp`
  writeFileSync(temp, safeStorage.encryptString(JSON.stringify(value)), { mode: 0o600 })
  renameSync(temp, authPath())
}
async function api(action: string, body?: Record<string, unknown>, token?: string): Promise<Record<string, unknown>> {
  const response = await net.fetch(`${ocalAccountOrigin()}/api/ocal/${action}`, {
    method: body ? 'POST' : 'GET',
    headers: { ...(body ? { 'Content-Type': 'application/json' } : {}), ...(token ? { Authorization: `Bearer ${token}` } : {}) },
    body: body ? JSON.stringify(body) : undefined,
    signal: AbortSignal.timeout(15000),
    redirect: 'error',
  })
  if (!response.ok) throw Object.assign(new Error('Account request failed'), { status: response.status })
  return await response.json() as Record<string, unknown>
}
let generation = 0
export function hasOcalSession(): boolean {
  return load() !== null
}
export async function ocalAccountStatus(): Promise<AccountStatus> {
  const saved = load()
  if (!saved) return { loggedIn: false, provider: 'gns' }
  try {
    const result = await api('session', undefined, saved.token)
    const user = result.user as { email?: unknown; name?: unknown } | undefined
    if (typeof user?.email !== 'string') return { loggedIn: false, provider: 'gns' }
    return { loggedIn: true, provider: 'gns', email: user.email, name: typeof user.name === 'string' ? user.name : undefined }
  } catch (error) {
    if ((error as { status?: number }).status === 401 && load()?.token === saved.token) rmSync(authPath(), { force: true })
    return { loggedIn: false, provider: 'gns' }
  }
}
export function startOcalLogin(send: (event: AccountLoginEvent) => void): boolean {
  const run = ++generation
  void (async () => {
    try {
      // Check before granting a session so an insecure store never receives a long-lived token.
      if (!safeStorage.isEncryptionAvailable() || (process.platform === 'linux' && safeStorage.getSelectedStorageBackend() === 'basic_text')) throw new Error('Credential encryption unavailable')
      const start = await api('device-start', {})
      if (run !== generation) return
      if (typeof start.device_code !== 'string' || !/^[A-Za-z0-9_-]{43}$/.test(start.device_code) || typeof start.user_code !== 'string' || !/^[A-F0-9]{4}-[A-F0-9]{4}$/.test(start.user_code)) throw new Error('Invalid device challenge')
      const url = `${ocalAccountPage('connect')}?code=${start.user_code}`
      send({ phase: 'url', url, expiresInSec: 300 })
      const deadline = Date.now() + 300000
      while (run === generation && Date.now() < deadline) {
        await new Promise(resolve => setTimeout(resolve, 3000))
        if (run !== generation) return
        const result = await api('device-poll', { device_code: start.device_code })
        if (result.status === 'approved') {
          if (typeof result.access_token !== 'string' || !/^[A-Za-z0-9_-]{43}$/.test(result.access_token)) throw new Error('Invalid session')
          const sessionToken = result.access_token
          if (run !== generation) { await api('logout', {}, sessionToken); return }
          try { persist({ token: sessionToken, origin: ocalAccountOrigin(), expiresAt: Date.now() + 30*86400000 }) }
          catch (error) { await api('logout', {}, sessionToken).catch(() => {}); throw error }
          send({ phase: 'success' })
          return
        }
        if (['denied', 'expired'].includes(String(result.status))) { send({ phase: 'error', error: result.status === 'expired' ? 'expired' : 'denied' }); return }
        if (!['pending', 'slow_down'].includes(String(result.status))) throw new Error('Invalid poll response')
      }
      if (run === generation) send({ phase: 'error', error: 'expired' })
    } catch { if (run === generation) send({ phase: 'error', error: 'network' }) }
  })()
  return true
}
export async function logoutOcalAccount(): Promise<void> {
  generation++
  const saved = load()
  rmSync(authPath(), { force: true })
  if (saved) await api('logout', {}, saved.token).catch(() => {})
}
