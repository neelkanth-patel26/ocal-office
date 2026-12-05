# Quick start: the interface and the basics

Ocal Office is a fast, local-first office suite for **Windows** that runs entirely on your machine: one window, one row of tabs, holding six editors — **Docs** (word processing), **Sheets** (spreadsheets), **Slides** (presentations), **PDF**, **Markdown**, and **HTML**. Files are genuine `.docx`, `.xlsx`, `.pptx`, and `.pdf`, fully interchangeable with Microsoft Word, Excel, and PowerPoint. No network is required.

## Interface overview

The window has three main areas:

- **Tab strip (top)**: every open file is a tab. The leftmost **Home** tab is always present and cannot be closed; the other tabs are your documents. Double-click a tab to rename its file inline.
- **Content area**: the editor (or Home) belonging to the active tab.
- **Menu bar**: accessible from the top-left menu button (`≡`). The File, Edit, and View menus adapt to match the active editor.
- **Interface scale**: **View ▸ Interface Zoom In / Interface Zoom Out / Reset Interface Zoom** scales the entire window between 80% and 150% (`Ctrl+Alt+=`, `Ctrl+Alt+-`, `Ctrl+Alt+0`).

## Creating a document

Use any of these:

- Click a card in the **Quick start** row on **Home** (`Docs`, `Sheets`, `Slides`, `Markdown`, `HTML`, or `PDF`).
- Click `+` on the tab bar or **File ▸ New** (`Ctrl+N` for Docs).
- Drag a file onto the window, or double-click a file in Windows Explorer.

A new document opens untitled; the file on disk is created when you save for the first time.

## Opening files

- **File ▸ Open** (`Ctrl+O`) opens the Windows file picker for `.docx`, `.doc`, `.xlsx`, `.xls`, `.csv`, `.tsv`, `.pptx`, `.ppt`, `.pdf`, `.md`, and `.html`.
- Click any file in Home's **Recent** list or pinned folders.
- Open files from PowerShell or Command Prompt using the CLI.

## The save model

- **Manual save**: press `Ctrl+S` or **File ▸ Save / Save As**. The first save asks for a folder and file name.
- **Autosave** activates only after you have saved the file manually at least once — a PDF you only read is never silently rewritten.
- Closing a tab with unsaved changes prompts **Save / Discard / Cancel** first.
- Every write lands atomically (temp file + rename), so an unexpected shutdown cannot corrupt a file.

## Common Windows shortcuts

| Action             | Shortcut  |
| ------------------ | --------- |
| New Docs document  | `Ctrl+N`  |
| Open file          | `Ctrl+O`  |
| Save               | `Ctrl+S`  |
| Close tab          | `Ctrl+W`  |
| Open User Guide    | `F1`      |
| Fold the ribbon    | `Ctrl+F1` |
| Compact ribbon     | `Ctrl+Alt+K` |
| Keyboard shortcuts | `Ctrl+/`  |

**Folding the ribbon** works in every editor. The tab row stays visible while the command band below it hides; clicking any tab brings the band back.

## Docs & Sheets quick chords

**Docs**

| Shortcut           | Action             |
| ------------------ | ------------------ |
| `Ctrl+Alt+1 / 2 / 3` | Heading 1 / 2 / 3 |
| `Ctrl+Alt+0`       | Normal (body text) |
| `Ctrl+Alt+M`       | Paragraph dialog   |
| `Ctrl+Alt+A`       | New comment        |
| `Ctrl+Alt+F`       | Insert footnote    |
| `Ctrl+Alt+D`       | Insert endnote     |
| `Ctrl+G`           | Go To              |

**Sheets** (while the grid has focus)

| Shortcut       | Action          |
| -------------- | --------------- |
| `Ctrl+Shift+7` | Outside borders |
| `Ctrl+Shift+-` | No border       |

## Where to go next

- Where files live: [The Home screen](help://home-screen)
- Managing many open files: [Tabs and window management](help://tabs-and-windows)
- Using the AI assistant: [The AI assistant panel](help://ai-panel)
- Language, theme, and updates: [Settings, language, theme and MCP integrations](help://settings-integrations)
