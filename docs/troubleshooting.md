
# Troubleshooting

## Overview

This document contains common Git and GitHub troubleshooting procedures
used during the project.

## Main Branch Is Not Up to Date

Check the current branch and repository status:

```bash
git status

Switch to main:

git switch main

Update it from GitHub:

git pull --ff-only origin main

The --ff-only option prevents Git from creating an unexpected merge
commit when updating the local main branch.

Remote Branch Still Appears After Deletion

After a feature branch is merged and deleted on GitHub, stale remote
references may still appear locally.

Run:

git fetch --prune

Then verify the branches:

git branch -vv
Merge Conflict

When Git reports a merge conflict, first inspect the repository:

git status

Open the conflicted file and resolve the conflict manually.

After resolving the conflict:

git add <file>
git commit

If the merge should be cancelled:

git merge --abort
Accidentally Tracked a Sensitive File

If a sensitive file was already tracked by Git, adding it to .gitignore
alone is not enough.

Remove it from Git tracking while keeping the local file:

git rm --cached <file>

Then update .gitignore and commit the change.

Verify .gitignore Rules

To determine which .gitignore rule is excluding a file:

git check-ignore -v <file>

Example:

git check-ignore -v .env

This shows the .gitignore file and rule responsible for ignoring it.

GitHub Actions Troubleshooting

When a GitHub Actions workflow fails:

Open the failed workflow run.
Identify the failed job.
Identify the failed step.
Read the workflow logs.
Check the YAML syntax.
Check required secrets and variables.
Verify the workflow trigger.
Re-run the workflow after fixing the problem.
SSH Authentication

If GitHub authentication fails through SSH, verify the configured
remote:

git remote -v

Test the SSH connection:

ssh -T git@github.com

If required, verify that the SSH key is available locally and that the
public key is configured in GitHub.

Working Tree Problems

Before switching branches or creating a commit, check:

git status

This helps identify:

Modified files
Untracked files
Staged changes
The current branch
Whether the local branch is ahead or behind the remote branch
Recovery

If a commit or branch appears to have been lost, inspect the Git
reference log:

git reflog

The reflog can help locate previous HEAD positions and recover work
that is no longer visible through the normal branch history.
