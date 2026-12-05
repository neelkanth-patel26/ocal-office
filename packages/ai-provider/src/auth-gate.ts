/**
 * Global sign-in gate for all AI operations (chat, streaming, media).
 * The Electron shell registers the live Ocal account session check at boot.
 */

let authGate: (() => boolean | Promise<boolean>) | null = null
let onAuthBlocked: (() => void) | null = null

export function setAiAuthGate(
  gate: (() => boolean | Promise<boolean>) | null,
  onBlocked?: () => void,
): void {
  authGate = gate
  onAuthBlocked = onBlocked ?? null
}

export async function assertAiAuthenticated(): Promise<void> {
  if (!authGate) return
  const ok = await authGate()
  if (!ok) {
    onAuthBlocked?.()
    throw new Error('Please sign in to your Ocal account to use AI features.')
  }
}
