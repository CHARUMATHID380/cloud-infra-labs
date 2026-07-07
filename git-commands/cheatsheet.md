# Git Commands — Cheatsheet

Core Git workflow used to track and publish this repo.

| Command | Purpose | Example |
|---|---|---|
| `git init` | Create a new Git repository (adds a hidden `.git` folder with all history/config) | `git init` |
| `git add` | Stage changes (new, modified, or deleted files) for the next commit | `git add README.md` or `git add .` |
| `git commit` | Record the staged changes as a permanent point in the project's history | `git commit -m "Add S3 static site lab"` |
| `git branch` | Create, list, or manage branches | `git branch feature/iam-lab` |
| `git remote` | Manage links between your local repo and remotes (GitHub, GitLab, etc.) | `git remote add origin https://github.com/<user>/<repo>.git` |
| `git push` | Upload local commits to a remote repository | `git push origin main` |

## Typical first-push workflow

```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/<your-username>/<your-repo>.git
git push -u origin main
```

## Notes

- `git status` (not listed above but worth knowing) shows what's staged,
  unstaged, and untracked — run it often.
- Write commit messages that describe *why*, not just *what*, when the
  change isn't obvious from the diff.
- `git remote -v` shows the URLs Git currently has configured for
  fetch/push.
