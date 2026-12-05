import { useEffect, useMemo, useRef, useState } from 'react'
import type { KeyboardEvent as ReactKeyboardEvent } from 'react'
import { Markdown } from '@genoffice/ui'
import { HELP_GROUPS, HELP_TOPICS, helpBody, helpImage, searchTopics } from './help-registry'
import { useI18n } from '../../locale'
import { groupTitle, topicTitle } from './help-titles'
import './help.css'

/**
 * The in-app User Guide: sidebar topic list with full-text search,
 * sticky right-hand "On this page" outline, and Previous/Next navigation.
 */
export function HelpScreen(): React.ReactElement {
  const { t, lang } = useI18n()
  const [query, setQuery] = useState('')
  const [activeId, setActiveId] = useState(HELP_TOPICS[0]!.id)
  const [hits, setHits] = useState<Set<string>>(() => new Set(HELP_TOPICS.map((t) => t.id)))
  const [raw, setRaw] = useState<string | null>(null)
  const searchRef = useRef<HTMLInputElement>(null)
  const mainRef = useRef<HTMLElement>(null)

  const active = HELP_TOPICS.find((t) => t.id === activeId) ?? null
  const body = raw === null ? null : raw.replace(/^#\s+[^\n]*\n+/, '')

  useEffect(() => {
    if (!active) {
      setRaw(null)
      return
    }
    let live = true
    void helpBody(active.id, lang).then((text) => {
      if (live) setRaw(text)
    })
    return () => {
      live = false
    }
  }, [active, lang])

  useEffect(() => {
    let live = true
    const handle = setTimeout(() => {
      void searchTopics(query, lang).then((found) => {
        if (live) setHits(found)
      })
    }, 120)
    return () => {
      live = false
      clearTimeout(handle)
    }
  }, [query, lang])

  const orderedTopics = useMemo(
    () =>
      [...HELP_TOPICS].sort(
        (a, b) =>
          HELP_GROUPS.findIndex((g) => g.id === a.group) -
            HELP_GROUPS.findIndex((g) => g.id === b.group) || a.order - b.order,
      ),
    [],
  )

  const visibleTopics = useMemo(
    () => orderedTopics.filter((t) => hits.has(t.id)),
    [orderedTopics, hits],
  )

  const activeIndex = orderedTopics.findIndex((t) => t.id === activeId)
  const prevTopic = activeIndex > 0 ? orderedTopics[activeIndex - 1]! : null
  const nextTopic =
    activeIndex >= 0 && activeIndex < orderedTopics.length - 1
      ? orderedTopics[activeIndex + 1]!
      : null

  const toc = useMemo(() => {
    if (body === null) return [] as string[]
    const out: string[] = []
    for (const line of body.split('\n')) {
      const m = /^## (.+)$/.exec(line)
      if (m) out.push(m[1]!.trim())
    }
    return out
  }, [body])

  useEffect(() => {
    mainRef.current?.scrollTo({ top: 0 })
  }, [activeId])

  const gotoTopic = (id: string) => {
    if (HELP_TOPICS.some((t) => t.id === id)) setActiveId(id)
  }

  const stepTopic = (dir: 1 | -1) => {
    const i = visibleTopics.findIndex((t) => t.id === activeId)
    const next = visibleTopics[Math.min(Math.max(i + dir, 0), visibleTopics.length - 1)]
    if (next && next.id !== activeId) setActiveId(next.id)
  }

  const onKeyDown = (e: ReactKeyboardEvent<HTMLDivElement>) => {
    if (e.target instanceof HTMLInputElement) {
      if (e.key === 'Escape') {
        setQuery('')
        e.currentTarget.focus()
      }
      return
    }
    if (e.key === 'ArrowDown' || e.key === 'ArrowUp') {
      e.preventDefault()
      stepTopic(e.key === 'ArrowDown' ? 1 : -1)
    } else if (e.key === '/') {
      e.preventDefault()
      searchRef.current?.focus()
    }
  }

  const scrollToHeading = (index: number) => {
    const headings = mainRef.current?.querySelectorAll('.help-article .ai-md-h2')
    headings?.[index]?.scrollIntoView({ behavior: 'smooth', block: 'start' })
  }

  return (
    <div className="help-root" onKeyDown={onKeyDown} tabIndex={-1}>
      <aside className="help-side">
        <div className="help-side-header">
          <span className="help-side-brand">Ocal Office</span>
          <span className="help-side-badge">Windows</span>
        </div>
        <div className="help-search-row">
          <input
            ref={searchRef}
            className="help-search"
            type="search"
            placeholder={t('helpSearchPlaceholder')}
            value={query}
            aria-label={t('helpSearchLabel')}
            onChange={(e) => setQuery(e.target.value)}
          />
          {query && (
            <span className="help-hit-count">
              {t(visibleTopics.length === 1 ? 'helpHitCountOne' : 'helpHitCount', {
                n: visibleTopics.length,
              })}
            </span>
          )}
        </div>
        <nav className="help-nav" aria-label={t('helpContentsLabel')}>
          {HELP_GROUPS.map((g) => {
            const topics = visibleTopics.filter((t) => t.group === g.id)
            if (topics.length === 0) return null
            return (
              <div key={g.id} className="help-group">
                <div className="help-group-title">{groupTitle(g.id, lang)}</div>
                {topics.map((topic) => (
                  <button
                    key={topic.id}
                    type="button"
                    className={`help-topic${topic.id === activeId ? ' active' : ''}`}
                    onClick={() => setActiveId(topic.id)}
                  >
                    {topicTitle(topic.id, lang)}
                  </button>
                ))}
              </div>
            )
          })}
        </nav>
      </aside>
      <main className="help-main" ref={mainRef}>
        {active ? (
          <div className="help-layout">
            <article className="help-article" key={active.id}>
              <header className="help-article-header">
                <div className="help-article-kicker">{groupTitle(active.group, lang)}</div>
                <h1>{topicTitle(active.id, lang)}</h1>
              </header>
              {toc.length > 1 && (
                <nav className="help-toc help-toc-inline" aria-label={t('helpOnThisPage')}>
                  <div className="help-toc-title">{t('helpOnThisPage')}</div>
                  <div className="help-toc-inline-list">
                    {toc.map((h, i) => (
                      <button
                        key={i}
                        type="button"
                        className="help-toc-item"
                        onClick={() => scrollToHeading(i)}
                      >
                        {h}
                      </button>
                    ))}
                  </div>
                </nav>
              )}
              {body !== null ? (
                <Markdown
                  text={body}
                  images={{ resolve: (href) => helpImage(href, lang) }}
                  nav={{
                    scheme: 'help://',
                    onNavigate: (href) => {
                      const id = href.replace(/^help:\/\//, '').replace(/\/$/, '')
                      gotoTopic(id)
                    },
                  }}
                />
              ) : (
                <p className="help-missing">{t('helpTopicMissing')}</p>
              )}
              {(prevTopic || nextTopic) && (
                <footer className="help-pager">
                  {prevTopic ? (
                    <button
                      type="button"
                      className="help-pager-btn prev"
                      onClick={() => setActiveId(prevTopic.id)}
                    >
                      <span className="help-pager-dir">← Previous</span>
                      <span className="help-pager-title">{topicTitle(prevTopic.id, lang)}</span>
                    </button>
                  ) : (
                    <span />
                  )}
                  {nextTopic && (
                    <button
                      type="button"
                      className="help-pager-btn next"
                      onClick={() => setActiveId(nextTopic.id)}
                    >
                      <span className="help-pager-dir">Next →</span>
                      <span className="help-pager-title">{topicTitle(nextTopic.id, lang)}</span>
                    </button>
                  )}
                </footer>
              )}
            </article>
            {toc.length > 1 && (
              <aside className="help-toc-rail" aria-label={t('helpOnThisPage')}>
                <div className="help-toc-rail-inner">
                  <div className="help-toc-title">{t('helpOnThisPage')}</div>
                  {toc.map((h, i) => (
                    <button
                      key={i}
                      type="button"
                      className="help-toc-item"
                      onClick={() => scrollToHeading(i)}
                    >
                      {h}
                    </button>
                  ))}
                </div>
              </aside>
            )}
          </div>
        ) : null}
      </main>
    </div>
  )
}
