# Installing Ocal Office

Ocal Office is built for **Windows 10 and Windows 11 (64-bit)**. Every release is published on GitHub at `https://github.com/neelkanth-patel26/ocal-office/releases/latest` as a standalone Windows installer (`Ocal-Office-<version>-Setup.exe`).

## System requirements

| Component        | Requirement                                  |
| ---------------- | -------------------------------------------- |
| Operating system | Windows 10 (1809+) or Windows 11 (64-bit)    |
| Architecture     | x64 (Intel / AMD)                            |
| Storage          | ~500 MB free disk space                      |
| Network          | Not required for editing; needed for Ocal AI |

## Installing on Windows

1. Download `Ocal-Office-<version>-Setup.exe` from the latest GitHub release.
2. Run the installer and click **Accept and Install** (or expand **Installation options** to customize the install folder, desktop shortcut, document associations, PDF viewer, or system-wide install).
3. Ocal Office installs to your user AppData or `Program Files` and registers `.docx`, `.xlsx`, `.pptx`, `.pdf`, `.md`, and `.csv` so double-clicking any document opens it directly.

## In-app automatic updates

You do not need to visit GitHub manually to update Ocal Office:

- Open **Help ▸ Check for Updates…** (or **Settings ▸ About** and click **Check for updates**).
- When a new version is available, click **Update now** to download the installer directly inside Ocal Office.
- Click **Restart & Install** to apply the update silently and relaunch the updated app.

You can switch between **Stable** and **Beta** update channels in **Settings ▸ About**.

## Uninstalling

Ocal Office includes a clean uninstaller accessible from **Windows Settings ▸ Apps** or **Start Menu ▸ Ocal Office ▸ Uninstall Ocal Office**. Uninstalling removes the application files and restores Windows file associations cleanly.

## Command line (`ocaloffice`)

Every installation includes the `ocaloffice` CLI that talks to the same document engines as the desktop window. Run `ocaloffice install-cli` to add it to your Windows `PATH`. See [Command line and agents](help://cli) for available commands.
