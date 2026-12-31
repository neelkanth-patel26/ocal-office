import { useLayoutEffect, useRef, useState, type ReactNode } from 'react'

/** Keep quick actions and window controls stationary when the tab list overflows. */
export function RibbonTabStrip({ children }: { children: ReactNode }) {
  const strip = useRef<HTMLDivElement>(null)
  const [overflow, setOverflow] = useState(false)
  const [edges, setEdges] = useState({ start: true, end: true })

  useLayoutEffect(() => {
    const el = strip.current!
    const row = el.firstElementChild as HTMLElement
    const measure = () => {
      const offset = Math.abs(el.scrollLeft)
      const start = offset < 1
      const end = offset + el.clientWidth >= el.scrollWidth - 1
      setEdges((old) => (old.start === start && old.end === end ? old : { start, end }))
    }
    const reveal = () => {
      const width = el.parentElement!.clientWidth
      setOverflow(row.scrollWidth > width + 1)
      if (el.scrollWidth > el.clientWidth) {
        row.querySelector('.active')?.scrollIntoView({ block: 'nearest', inline: 'nearest' })
      }
      measure()
    }
    const resize = typeof ResizeObserver === 'undefined' ? null : new ResizeObserver(reveal)
    resize?.observe(el)
    resize?.observe(row)
    resize?.observe(el.parentElement!)
    const selection = new MutationObserver(reveal)
    selection.observe(row, { subtree: true, childList: true, attributeFilter: ['class'] })
    el.addEventListener('scroll', measure)
    reveal()
    return () => {
      el.removeEventListener('scroll', measure)
      selection.disconnect()
      resize?.disconnect()
    }
  }, [])

  // Move focus without changing the current tools or losing the document selection.
  const navigate = (event: React.KeyboardEvent<HTMLDivElement>) => {
    if (event.altKey || event.ctrlKey || event.metaKey || event.shiftKey) return
    const buttons = Array.from(
      event.currentTarget.querySelectorAll<HTMLButtonElement>('button:not(:disabled)'),
    )
    const index = buttons.indexOf(event.target as HTMLButtonElement)
    if (index < 0) return
    const step = event.currentTarget.matches(':dir(rtl)') ? -1 : 1
    let next: number
    switch (event.key) {
      case 'Home':
        next = 0
        break
      case 'End':
        next = buttons.length - 1
        break
      case 'ArrowRight':
        next = index + step
        break
      case 'ArrowLeft':
        next = index - step
        break
      default:
        return
    }
    event.preventDefault()
    event.stopPropagation()
    buttons[(next + buttons.length) % buttons.length].focus()
  }

  const arrow = (back: boolean) => {
    if (!overflow) return null
    return (
      <button
        type="button"
        className="qa-btn ribbon-scroll"
        aria-label={back ? 'Scroll tabs backward' : 'Scroll tabs forward'}
        disabled={back ? edges.start : edges.end}
        onMouseDown={(event) => event.preventDefault()}
        onClick={() => {
          const el = strip.current!
          const rtl = getComputedStyle(el).direction === 'rtl'
          el.scrollBy({ left: (back === rtl ? 1 : -1) * Math.max(48, el.clientWidth * 0.75) })
        }}
      >
        <svg width="14" height="14" viewBox="0 0 16 16" fill="none" aria-hidden="true">
          <path
            d={back ? 'M10 3 5 8l5 5' : 'm6 3 5 5-5 5'}
            stroke="currentColor"
            strokeWidth="1.6"
            strokeLinecap="round"
            strokeLinejoin="round"
          />
        </svg>
      </button>
    )
  }

  return (
    <div className="ribbon-tab-strip">
      {arrow(true)}
      <div
        className="ribbon-tab-scroller"
        ref={strip}
        data-start={edges.start}
        data-end={edges.end}
        onKeyDown={navigate}
      >
        <div className="ribbon-tab-list">{children}</div>
      </div>
      {arrow(false)}
    </div>
  )
}
