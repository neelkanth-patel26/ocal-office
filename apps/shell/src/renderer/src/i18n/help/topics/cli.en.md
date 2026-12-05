# Command line and agents

Every install ships a `ocaloffice` command that drives the same engines the window does — the same parsers, the same writer, the same renderer. A file the app saves and a file the command writes are the same file, and a check the app's AI panel passes is a check the command passes.

```sh
ocaloffice --help          # every command
ocaloffice guide slides    # the op reference, for writing your own
```

That is the whole surface in one screen — every command with a line saying what it does, then the global options and the exit codes:

## Getting the command

Windows ships it inside the app installation folder. To use it from any terminal, run `ocaloffice install-cli` once to add it to your user `PATH`.

## The commands worth knowing

| Command           | What it does                                                                                                                                                                                                        |
| ----------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `open`            | Open a document in the app; starts the app if it is not running.                                                                                                                                                    |
| `selection`       | What the user has selected in that file right now, while the app is running — the pointer for "this one" / "here". Returns a block range, a sheet range, slide elements or a page, whichever editor the file is in. |
| `convert`         | Convert between formats using the app's own engines.                                                                                                                                                                |
| `create`          | Create a document from structured content.                                                                                                                                                                          |
| `render`          | One PNG per page, as the renderer lays it out.                                                                                                                                                                      |
| `pdf`             | Read a PDF's text layer page by page, with no app process.                                                                                                                                                          |
| `info`            | Metadata and a structure summary of a document.                                                                                                                                                                     |
| `search`          | Web or image search through the provider configured in the app.                                                                                                                                                     |
| `image` / `media` | Generate an image, or describe and ask questions about an image, video or audio file.                                                                                                                               |
| `merge`           | Fill `{{key}}` placeholders in a `.docx`, `.pptx` or `.xlsx` template.                                                                                                                                              |
| `capabilities`    | Report which cloud features are configured on this machine.                                                                                                                                                         |
| `guide`           | The op reference and design guides, generated from the same definitions the executor validates against — so it cannot drift from what `apply` accepts. `--json` returns it with each op's schema.                   |
| `install-cli`     | Put `ocaloffice` on the `PATH`.                                                                                                                                                                                      |
| `skill`           | List the coding agents found on this machine and install or update the Ocal Office skill in them.                                                                                                                     |
| `mcp`             | Serve every command as a Model Context Protocol tool. See **Connecting a coding agent**.                                                                                                                            |

## Editing: docs, sheets, slides

Each of `ocaloffice docs`, `ocaloffice sheet` and `ocaloffice slides` takes a sub-command first — `read`, `apply`, `check`, and for slides `audit`, `render`, `replace` — and goes through the same write path the app uses. They share one vocabulary: an **op** is a single edit, and a **spec** is a list of ops applied in order.

```sh
ocaloffice sheet read report.xlsx
ocaloffice slides apply deck.pptx --ops ops.json --dry-run
ocaloffice docs apply brief.docx --ops ops.json
```

`--dry-run` reports what a batch would do and writes nothing, which is the cheap way to check a spec before it lands. The AI panel in the app runs on exactly these ops, so anything you can ask it to do you can script.

## Model Context Protocol

`ocaloffice mcp` serves every command as an MCP tool, and `ocaloffice mcp install <agent|all>` registers it in a coding agent's own config. See **Connecting a coding agent** for that side.

## What the command does not do

It reads and writes the file. It is not the app: there is no window, and the in-app update dialog does not apply. Anything that needs the window — the AI panel, the QC pass over a rendered slide — has to wait for you to open the file. `ocaloffice render` gets you the pixels without it, and `ocaloffice slides` audits a deck's layout on its own.
