import { afterEach, expect, it, vi } from 'vitest'
import { ocalAccountOrigin, ocalAccountPage } from '../src/main/ocal-account'

vi.mock('electron', () => ({ app: {}, net: {}, safeStorage: {} }))

afterEach(() => {
  vi.unstubAllEnvs()
})

it('uses the www domain for the account API and desktop links', () => {
  vi.stubEnv('OCAL_ACCOUNT_URL', undefined)
  const origin = 'https://www.gamingnetworkstudio.com'
  expect(ocalAccountOrigin()).toBe(origin)
  expect(ocalAccountPage('login')).toBe(`${origin}/ocal-office/login`)
  expect(ocalAccountPage('account')).toBe(`${origin}/ocal-office/account`)
  expect(ocalAccountPage('connect')).toBe(`${origin}/ocal-office/connect`)
})

it('keeps browser links on the configured account server', () => {
  vi.stubEnv('OCAL_ACCOUNT_URL', 'http://localhost:3000/')
  expect(ocalAccountPage('login')).toBe('http://localhost:3000/ocal-office/login')
})
