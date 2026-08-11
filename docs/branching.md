# Git Branching

## Overview

Git branches allow changes to be developed independently from the `main` branch.

Branches are commonly used to isolate features, fixes, experiments, and other changes before they are merged into the main codebase.

---

## Branch Model

A Git branch is a movable pointer to a commit.

Example:

```text
A --- B --- C        main
           \
            D --- E  feature

The main branch points to commit C, while the feature branch points to commit E.

The commits are shared between the branches until the histories diverge.

HEAD

HEAD represents the currently checked-out location in the repository.

Normally, HEAD points to the current branch.

Example:

HEAD
 |
 v
main
 |
 v
C

When switching to another branch:

HEAD
 |
 v
feature
 |
 v
E

The current branch can be checked with:

git branch

The * symbol indicates the current branch.

Creating a Branch

Create a new branch:

git branch feature/example

Create and switch to a new branch:

git switch -c feature/example

The modern command git switch is preferred for normal branch switching.

Switching Branches

Switch to an existing branch:

git switch feature/example

Switch back to main:

git switch main

The older command can also be used:

git checkout feature/example

git checkout is still important to understand because it is widely used in existing projects and documentation.

Listing Branches

List local branches:

git branch

List branches with commit information:

git branch -v

List local and remote-tracking branches:

git branch -vv

Example:

feature/example  123abcd Add example
* main           456efgh Merge feature
Feature Branch Workflow

A common workflow is to keep main stable and develop changes in feature branches.

main
 |
 +--- feature branch
        |
        +--- changes
        |
        +--- commit
        |
        +--- push
        |
        +--- Pull Request
        |
        +--- Review
        |
        +--- Merge
        |
       main

Typical commands:

git switch main
git pull --ff-only origin main

git switch -c feature/new-feature

# Make changes

git diff
git add .
git commit -m "feat: add new feature"

git push -u origin feature/new-feature

The feature branch can then be submitted as a Pull Request on GitHub.

Branch Tracking

A local branch can track a remote branch.

Example:

feature/new-feature
        |
        v
origin/feature/new-feature

When pushing a new branch for the first time:

git push -u origin feature/new-feature

The -u option establishes the upstream tracking relationship.

After that, the following commands can usually be used:

git push
git pull
Remote-Tracking Branches

Remote-tracking branches represent branches known from the remote repository.

Example:

origin/main
origin/feature/example

View them with:

git branch -r

View both local and remote-tracking branches:

git branch -a
Updating Remote Branch Information

Fetch remote changes without merging them:

git fetch origin

Fetch and remove references to remote branches that no longer exist:

git fetch --prune

Example:

origin/feature/old-branch
        |
        X

After the remote branch is deleted:

git fetch --prune

the outdated remote-tracking reference is removed.

Merging Branches

To merge a feature branch into main:

git switch main
git merge feature/example

Git combines the histories of the branches.

Fast-Forward Merge

A fast-forward merge occurs when main has not changed since the feature branch was created.

Example:

A --- B --- C        main
           \
            D --- E  feature

After merging:

A --- B --- C --- D --- E    main

No additional merge commit is required.

Three-Way Merge

A three-way merge is required when both branches contain new commits.

Example:

        D --- E       feature
       /
A --- B --- C         main

Git creates a merge commit that combines the two histories.

        D --- E
       /       \
A --- B --- C --- M    main

M represents the merge commit.

Merge Conflicts

A merge conflict occurs when Git cannot automatically combine changes.

Example:

main:
Hello DevOps

feature:
Hello GitHub

If both branches modify the same part of a file, Git may report a conflict.

Check the conflict status:

git status

Git marks the conflicting section in the file:

<<<<<<< HEAD
Hello DevOps
=======
Hello GitHub
>>>>>>> feature/example

The conflict must be resolved manually.

After resolving the file:

git add .
git commit

The merge is then completed.

Aborting a Merge

If a merge conflict should not be resolved at the moment, the merge can be cancelled:

git merge --abort

This returns the working tree to the state before the merge started.

Deleting a Local Branch

After a feature branch has been successfully merged:

git branch -d feature/example

The -d option performs a safe deletion and normally refuses to delete an unmerged branch.

Force deletion:

git branch -D feature/example

Use -D carefully because it can remove a branch that contains commits not merged elsewhere.

Deleting a Remote Branch

A remote branch can be deleted with:

git push origin --delete feature/example

After deleting the remote branch, local remote-tracking references can be cleaned with:

git fetch --prune
Branch Protection

In a team environment, the main branch should normally be protected.

A typical workflow is:

Developer
    |
    v
Feature Branch
    |
    v
Pull Request
    |
    v
Code Review
    |
    v
Checks
    |
    v
Merge
    |
    v
main

This prevents developers from directly pushing changes to the production branch without review.

Best Practices

Recommended Git branching practices:

Keep main stable.
Create a separate branch for each feature or fix.
Use descriptive branch names.
Make small, focused commits.
Review changes before committing.
Use Pull Requests for team collaboration.
Do not commit secrets or credentials.
Delete feature branches after they are merged.
Keep branches synchronized with main.
Avoid long-lived feature branches when possible.

Example branch names:

feature/github-actions
feature/docker-deployment
fix/nginx-config
docs/update-readme
chore/update-dependencies
Project Practice

This repository was used to practice a real feature-branch workflow.

The workflow included:

main
 |
 +--- feature/readme-improvements
 |
 +--- feature/github-actions-checkout
 |
 +--- feature/git-security
 |
 +--- feature/github-secrets

Each feature was developed independently and then integrated into main through Pull Requests.

The repository also included practical exercises involving:

Branch creation
Branch switching
Remote tracking
Pull Requests
Merge
Branch deletion
GitHub Actions
GitHub Secrets
Git security
Useful Commands
git branch
git branch -v
git branch -vv
git branch -r
git branch -a

git switch main
git switch -c feature/example

git merge feature/example
git merge --abort

git branch -d feature/example
git branch -D feature/example

git push -u origin feature/example
git push origin --delete feature/example

git fetch origin
git fetch --prune
Summary

Git branching provides an isolated way to develop changes without directly modifying the stable main branch.

A professional Git workflow commonly follows:

main
  |
  v
feature branch
  |
  v
changes
  |
  v
commit
  |
  v
push
  |
  v
Pull Request
  |
  v
Review
  |
  v
Merge
  |
  v
main

Understanding branches, merging, conflicts, tracking branches, and Pull Requests is essential for collaborative software development and DevOps workflows.
