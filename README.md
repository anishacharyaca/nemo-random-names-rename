# Nemo Random Name Rename

A small Nemo action that renames selected files to random UUID-style names while keeping the last extension.

## Features

- Works on one or multiple selected files.
- Preserves the final extension, so `photo.jpg` becomes `uuid.jpg`.
- Skips directories and missing paths.
- Avoids collisions by retrying with a new random name.

## Install

```bash
./install.sh
nemo --quit
```

Reopen Nemo, then right-click selected files and choose `Rename to Random Name`.

## Documentation

See [INSTALL.md](./INSTALL.md) for the full install, manual install, troubleshooting, and uninstall steps.

## Files

- `random-rename.sh` contains the rename logic.
- `random-rename.nemo_action` defines the Nemo context-menu entry.
- `install.sh` installs both files into `~/.local/share/nemo/actions/`.
