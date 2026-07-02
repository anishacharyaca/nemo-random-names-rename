# Installation Guide

This project adds a custom Nemo right-click action that renames selected files to random UUID-style names while preserving the file extension.

## What you need

- Linux with Nemo installed.
- Bash available at `/bin/bash` or in your PATH.
- `uuidgen` is preferred, but the script will fall back to `/proc/sys/kernel/random/uuid` and then `openssl` if needed.

## Files in this project

- `random-rename.sh`: the script that performs the rename.
- `random-rename.nemo_action`: the Nemo Action definition that shows up in the right-click menu.
- `install.sh`: copies both files into Nemo's action directory and sets permissions.

## Recommended install

From this workspace directory, run:

```bash
./install.sh
```

That copies the action into:

```bash
~/.local/share/nemo/actions/
```

and makes the script executable.

## Manual install

If you prefer to install the files yourself, run:

```bash
mkdir -p ~/.local/share/nemo/actions
cp random-rename.sh ~/.local/share/nemo/actions/
cp random-rename.nemo_action ~/.local/share/nemo/actions/
chmod +x ~/.local/share/nemo/actions/random-rename.sh
```

## Enable the action

After installation, restart Nemo so it reloads custom actions:

```bash
nemo --quit
```

Then open Nemo again from your desktop environment or terminal.

If Nemo is still running in the background, log out and back in, or kill any remaining Nemo process and start it again.

## How to use it

1. Select one or more files in Nemo.
2. Right-click the selection.
3. Choose `Rename to Random Name`.
4. Each selected file is renamed in place.

Examples:

- `photo.jpg` becomes something like `7df6686d-c3dd-40e6-a630-b5c28531b0e2.jpg`
- `document.pdf` becomes something like `f9652ef4-a3a0-4338-93d6-53cda8ab5db0.pdf`
- `noext` becomes something like `b1e8dd96-1aa6-43b0-8c3d-01f9d6a7f8b4`

## Behavior details

- Multiple selected files are handled one by one.
- The script keeps the last extension only.
- Files with spaces in the name are supported.
- Existing names are never overwritten; if a collision happens, the script generates a new random name.
- Directories are skipped.

## Troubleshooting

If the menu item does not appear:

- Confirm the files are in `~/.local/share/nemo/actions/`.
- Confirm `random-rename.sh` is executable.
- Restart Nemo with `nemo --quit`, then reopen it.
- Make sure the action file is named with the `.nemo_action` extension.

If the action appears but does nothing:

- Run Nemo in debug mode:

```bash
nemo --quit
NEMO_DEBUG=Actions nemo --debug
```

- Check whether `uuidgen` or `openssl` is available.
- Confirm the selected files are real files, not directories.

## Uninstall

Remove both files from Nemo's actions directory:

```bash
rm -f ~/.local/share/nemo/actions/random-rename.sh
rm -f ~/.local/share/nemo/actions/random-rename.nemo_action
```

Then restart Nemo.
