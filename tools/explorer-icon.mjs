/** Explorer artwork in a 128-unit grid. The smaller badge uses one glyph
 * below 32 px so it stays legible in Details view and at fractional DPI. */
const designs = {
  docx: [
    'DOC',
    '#56bfff',
    '#1565ed',
    '#153ab9',
    '<path d="M50 32h22M50 46h47M50 60h38" fill="none" stroke="currentColor" stroke-width="6" stroke-linecap="round"/>',
  ],
  pptx: [
    'PPT',
    '#ffb04b',
    '#fa621d',
    '#bf3316',
    '<path d="M69 41a22 22 0 1 0 25 25H73q-4 0-4-4Z"/><path opacity=".68" d="M75 38a23 23 0 0 1 22 22H75Z"/>',
  ],
  xlsx: [
    'XLS',
    '#42dba0',
    '#05a76c',
    '#006947',
    '<rect x="48" y="42" width="52" height="44" rx="4"/><path d="M48 55h52M48 70h52M65 55v31M83 55v31" stroke="white" stroke-width="4"/>',
  ],
  md: [
    'MD',
    '#c495ff',
    '#8a50ef',
    '#5125bf',
    '<path d="M47 75V45h7l9 13 9-13h7v30h-7V56l-9 13-9-13v19ZM89 45h7v19h7L92.5 77 82 64h7Z"/>',
  ],
  pdf: [
    'PDF',
    '#ff8590',
    '#f52c46',
    '#b90936',
    '<path d="M70 31C66 38 81 58 95 60C107 62 102 51 92 52C75 53 45 59 48 67C52 77 69 51 75 36C78 27 73 25 70 31Z" fill="none" stroke="currentColor" stroke-width="4.7" stroke-linejoin="round" stroke-linecap="round"/>',
  ],
  txt: [
    'TXT',
    '#80b8d2',
    '#4784ac',
    '#285173',
    '<path d="M51 32h21M51 44h44M51 55h44M51 66h30" fill="none" stroke="currentColor" stroke-width="5" stroke-linecap="round"/>',
  ],
}

// Outlined lettering avoids font substitution on build machines.
const glyphs = {
  D: 'M0 0H7C20 0 20 20 7 20H0ZM4.6 4V16H7C14 16 14 4 7 4Z',
  O: 'M8.5 0C20 0 20 20 8.5 20S-3 0 8.5 0ZM8.5 4C3 4 3 16 8.5 16S14 4 8.5 4Z',
  C: 'M16 2V6.5C10 2 4.8 4 4.8 10S10 18 16 13.5V18C8 23 0 18 0 10S8-3 16 2Z',
  P: 'M0 0H8C19 0 19 14 8 14H4.6V20H0ZM4.6 4V10H8C12.5 10 12.5 4 8 4Z',
  T: 'M0 0H16V4H10.3V20H5.7V4H0Z',
  X: 'M0 0H5L8.5 6.3 12 0H17L11.2 10 17 20H12L8.5 13.6 5 20H0L5.8 10Z',
  L: 'M1 0H5.6V16H15V20H1Z',
  S: 'M15 1V5.5C11 3.3 5.5 3.2 5.5 5.7C5.5 8.5 16 7 16 14C16 20 8 21.8 1 18.7V14C6 17 11 16.7 11 14.3C11 11.5 1 13 1 6C1 0 8-1.5 15 1Z',
  M: 'M0 20V0H4L8.5 10 13 0H17V20H13V9L9.7 17H7.3L4 9V20Z',
  F: 'M1 0H15V4H5.6V8.3H14V12.3H5.6V20H1Z',
}

export function explorerIcon(type, size) {
  if (!Object.hasOwn(designs, type)) return null
  const [label, light, mid, dark, art] = designs[type]
  const small = size < 32
  const text = small ? (type === 'xlsx' ? 'X' : label[0]) : label
  const scale = small ? 2.25 : label.length === 2 ? 1.48 : 1.12
  const x = small ? 5 : 7,
    y = small ? 49 : 76
  const w = small ? 73 : 82,
    h = small ? 73 : 43
  const letters = [...text]
    .map((c, i) => `<path transform="translate(${i * 19} 0)" d="${glyphs[c]}"/>`)
    .join('')
  const sheet =
    'M43 4H81Q85 4 88 7L113 32Q116 35 116 39V111Q116 124 103 124H43Q30 124 30 111V17Q30 4 43 4Z'
  const transform =
    { pptx: 'translate(6 4) scale(.8)', xlsx: 'translate(6 16) scale(.88 .64)', md: 'translate(0 5) scale(1 .84)' }[
      type
    ] || ''
  return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128" width="128" height="128">
  <title>Ocal Office ${label}</title>
  <defs>
    <linearGradient id="paper" x2=".3" y2="1">
      <stop stop-color="white"/><stop offset="1" stop-color="${light}"/>
    </linearGradient>
    <linearGradient id="badge" x2=".65" y2="1">
      <stop stop-color="${light}"/><stop offset=".46" stop-color="${mid}"/><stop offset="1" stop-color="${dark}"/>
    </linearGradient>
    <linearGradient id="fold" x2="0" y2="1">
      <stop stop-color="${light}"/><stop offset="1" stop-color="${mid}"/>
    </linearGradient>
    <filter id="shadow" x="-30%" y="-30%" width="160%" height="180%">
      <feDropShadow dx="0" dy="2" stdDeviation="2" flood-color="${dark}" flood-opacity=".35"/>
    </filter>
  </defs>
  <path d="${sheet}" fill="white" stroke="${mid}" stroke-opacity=".55" stroke-width="${small ? 5 : 2}"/>
  <path d="${sheet}" fill="url(#paper)" opacity=".58"/>
  <path d="M82 4Q85 4 88 7L113 32Q116 35 116 38H93Q82 38 82 27Z" fill="url(#fold)" filter="url(#shadow)"/>
  ${small ? '<path d="M47 29h22" stroke="' + mid + '" stroke-width="9" stroke-linecap="round"/>' : '<g color="' + mid + '" fill="' + mid + '" transform="' + transform + '">' + art + '</g>'}
  <rect x="${x}" y="${y}" width="${w}" height="${h}" rx="${small ? 16 : 11}" fill="url(#badge)" filter="url(#shadow)"/>
  <g fill="white" fill-rule="evenodd" transform="translate(${x + w / 2 - ((19 * text.length - 2) * scale) / 2} ${y + h / 2 - 10 * scale}) scale(${scale})">${letters}</g>
</svg>`
}
