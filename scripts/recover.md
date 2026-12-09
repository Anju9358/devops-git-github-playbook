# Git Recovery Cheat Sheet

| Situation | Command |
|---|---|
| Undo last commit, keep changes | `git reset --soft HEAD~1` |
| Undo last commit, discard changes | `git reset --hard HEAD~1` |
| Find "lost" commits | `git reflog` |
| Restore a lost commit/branch | `git checkout -b rescue <sha-from-reflog>` |
| Undo a pushed commit safely | `git revert <sha>` |
| Recover a deleted file | `git checkout <sha> -- path/to/file` |
| Recover stashed work | `git stash list` then `git stash apply stash@{n}` |
| Abort a bad merge | `git merge --abort` |
| Abort a bad rebase | `git rebase --abort` |
| Remove a committed secret from history | `git filter-repo --path secrets.txt --invert-paths` (then ROTATE the secret) |
