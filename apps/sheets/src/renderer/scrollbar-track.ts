import { ScrollBar } from '@univerjs/engine-render'

/// Excel draws its scrollbars on a visible rail: a light grey track edged by a
/// hairline, the thumb a solid grey on it. Univer paints the track in
/// half-transparent white, so on a white sheet only a faint thumb shows and
/// the bars are hard to find. These are canvas UI chrome, not document
/// content: Univer's canvas colour service inverts them for the dark page, so
/// both themes start from the same light values.
export const SCROLLBAR_CANVAS_COLORS = {
  track: 'rgba(0, 0, 0, 0.025)',
  trackBorder: 'transparent',
  thumb: 'rgba(100, 116, 139, 0.35)',
  thumbHover: 'rgba(100, 116, 139, 0.58)',
  thumbActive: 'rgba(100, 116, 139, 0.78)',
} as const

interface ScrollBarColors {
  _trackBackgroundColor: string
  _trackBorderColor: string
  _trackThickness: number
  _trackBorderThickness: number
  _hThumbMargin: number
  _vThumbMargin: number
  _thumbDefaultBackgroundColor: string
  _thumbHoverBackgroundColor: string
  _thumbActiveBackgroundColor: string
  _initialScrollRect(): void
}

let installed = false

/// Patch before any sheet renders: sleek modern pill scrollbar without heavy rails.
export function installScrollbarTrack(): void {
  if (installed) return
  const proto = ScrollBar.prototype as unknown as ScrollBarColors
  const original = proto._initialScrollRect
  if (!original) return
  installed = true
  proto._initialScrollRect = function (this: ScrollBarColors) {
    this._trackBackgroundColor = SCROLLBAR_CANVAS_COLORS.track
    this._trackBorderColor = SCROLLBAR_CANVAS_COLORS.trackBorder
    this._trackThickness = 10
    this._trackBorderThickness = 0
    this._hThumbMargin = 2
    this._vThumbMargin = 2
    this._thumbDefaultBackgroundColor = SCROLLBAR_CANVAS_COLORS.thumb
    this._thumbHoverBackgroundColor = SCROLLBAR_CANVAS_COLORS.thumbHover
    this._thumbActiveBackgroundColor = SCROLLBAR_CANVAS_COLORS.thumbActive
    return original.call(this)
  }
}

installScrollbarTrack()
