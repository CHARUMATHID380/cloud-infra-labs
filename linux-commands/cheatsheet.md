# Linux Commands — Cheatsheet

Core file and directory commands used throughout these labs.

| Command | Purpose | Example |
|---|---|---|
| `pwd` | Print current working directory | `pwd` |
| `ls -l` | List files in the current directory with details (permissions, size, owner, date) | `ls -l` |
| `cd` | Change directory | `cd /var/www` |
| `mkdir` | Create a new directory | `mkdir project` |
| `rmdir` | Remove an **empty** directory | `rmdir project` |
| `rm` | Delete a file (use `-r` for directories, carefully) | `rm notes.txt` |
| `cp <src> <dst>` | Copy a file's contents to another file/location | `cp draft.txt final.txt` |
| `mv <src> <dst>` | Move or rename a file | `mv draft.txt archive/draft.txt` |
| `cat <file>` | Print a file's contents to the terminal | `cat config.yaml` |
| `less <file>` | View a file page by page (useful for long files) | `less server.log` |
| `nano <file>` | Open a file in the nano terminal editor | `nano notes.txt` |

## Quick notes

- `rm` and `rmdir` don't move files to a trash/recycle bin — deletions
  are immediate and permanent. Double check the path before running.
- `less` supports `/searchterm` to search within the file and `q` to quit.
- `nano` shortcuts: `Ctrl+O` to save, `Ctrl+X` to exit.
