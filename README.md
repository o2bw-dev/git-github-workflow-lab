# Git & GitHub DevOps Lab

A practical DevOps portfolio project focused on Git, GitHub, GitHub Actions, branching workflows, Pull Requests, repository security, and basic Linux automation.

This repository documents hands-on practice with a professional Git and GitHub workflow.

---

## Project Overview

The goal of this project is to demonstrate practical Git and GitHub skills used in a Junior DevOps workflow.

The project covers:

- Git fundamentals
- Branching and merging
- Merge conflict handling
- GitHub repositories
- Remote repositories
- Pull Requests
- Code review workflow
- GitHub Actions
- GitHub Secrets
- Git security practices
- Tags and releases
- Git troubleshooting
- Basic Linux automation

---

## Git Workflow

The project follows a feature-branch workflow designed to keep the `main` branch stable.

```text
main
  |
  +-- feature branch
          |
          +-- changes
          |
          +-- git diff
          |
          +-- git add
          |
          +-- git commit
          |
          +-- git push
          |
          +-- Pull Request
          |
          +-- Review
          |
          +-- Merge
          |
         main

Typical workflow:

git switch main
git pull --ff-only origin main

git switch -c feature/example

git diff
git add .
git commit -m "feat: add example"

git push -u origin feature/example

The feature branch is then reviewed through a Pull Request before being merged into main.

Repository Structure
git-github-workflow-lab/
│
├── .github/
│   └── workflows/
│       └── hello.yml
│
├── docs/
│   ├── branching.md
│   ├── git-workflow.md
│   ├── github-actions.md
│   ├── security.md
│   └── troubleshooting.md
│
├── scripts/
│   └── system-info.sh
│
├── .gitignore
├── README.md
├── commit-notes.md
├── feature-notes.md
├── fetch-demo.md
├── main-notes.md
└── test-script.sh
Git Skills Practiced

The repository was used to practice:

git init
git clone
git status
git add
git commit
git diff
git diff --staged
git log
git show
git branch
git switch
git checkout
git merge
git merge --abort
git stash
git rebase
git cherry-pick
git revert
git reset
git reflog
git tag
git push
git pull
git fetch

The project also includes practical exercises involving branch creation, merging, Pull Requests, remote tracking, branch deletion, and recovery.

GitHub Workflow

The project uses GitHub as the remote repository.

The workflow practiced in this project includes:

Create a feature branch.
Make changes locally.
Review changes with Git.
Commit changes using meaningful commit messages.
Push the feature branch to GitHub.
Open a Pull Request.
Review the changes.
Verify GitHub Actions checks.
Merge the Pull Request into main.
Delete the feature branch.
Pull Requests

Pull Requests were used to practice a collaborative development workflow.

Example:

Developer
    |
    v
Feature Branch
    |
    v
Push to GitHub
    |
    v
Pull Request
    |
    v
Checks
    |
    v
Review
    |
    v
Merge
    |
    v
main

The project includes real Pull Request exercises for GitHub Actions and GitHub Secrets.

GitHub Actions

The repository contains a basic GitHub Actions workflow:

.github/
└── workflows/
    └── hello.yml

The workflow uses:

actions/checkout@v4

The workflow was tested through GitHub Actions and successfully executed a job containing:

Set up job
Checkout repository
Say Hello
Check Secret
Complete job

The project demonstrates the foundation required to extend the workflow later with build, test, and deployment stages.

GitHub Secrets

The project demonstrates how sensitive configuration should be handled using GitHub Secrets.

Example secret:

DEVOPS_TRAINING_SECRET

The workflow accesses the secret using:

${{ secrets.DEVOPS_TRAINING_SECRET }}

The workflow verifies that the secret is available without printing its actual value.

The secret value is never stored in the repository.

Git Security

Sensitive information must not be committed to Git repositories.

Examples of sensitive data include:

.env
passwords
API tokens
AWS credentials
private keys
secret configuration files

The project uses .gitignore to prevent sensitive files from being tracked.

Example:

.env
*.log
secrets.txt
test-secret.txt
*.pem

The project also demonstrates that deleting a sensitive file from the latest commit does not necessarily remove it from Git history.

If a real credential is exposed:

Revoke or rotate the credential immediately.
Remove the sensitive data from the repository.
Review the Git history.
Replace the exposed credential with a new one.
Verify that the new credential is stored securely.
Linux Automation

The project contains a basic Bash system information script:

scripts/system-info.sh

Run it with:

./scripts/system-info.sh

The script displays:

Hostname
Current user
Date
Linux kernel version
System uptime
Disk usage
Memory usage
System load

Example workflow:

Linux System
     |
     +-- Hostname
     +-- User
     +-- Kernel
     +-- Uptime
     +-- Disk
     +-- Memory
     +-- Load
Documentation

Detailed documentation is available in the docs/ directory.

Document	Description
branching.md	Git branches, merging, conflicts, tracking, and branch workflow
git-workflow.md	Standard feature-branch workflow
github-actions.md	GitHub Actions workflow and CI/CD relationship
security.md	Git and GitHub security practices
troubleshooting.md	Git, SSH, GitHub Actions, and recovery troubleshooting
Releases

The project also practices Git tags and Semantic Versioning.

Example:

v1.0.0

A release can be created using:

git tag -a v1.0.0 -m "First release"
git push origin v1.0.0
Skills Demonstrated
Git
Repository management
Staging and commits
Branching
Merging
Merge conflicts
Rebase
Stash
Cherry-pick
Revert
Reset
Reflog
Tags
GitHub
Remote repositories
Push / Pull / Fetch
SSH authentication
Pull Requests
Code review workflow
Branch management
Repository security
GitHub Secrets
Releases
GitHub Actions
YAML workflow configuration
Ubuntu runners
actions/checkout@v4
Workflow execution
Job and step logs
Secret usage
CI/CD fundamentals
Linux
Bash scripting
System information
Disk monitoring
Memory monitoring
System load monitoring
Executable scripts
Project Learning

Through this project, I practiced building a Git and GitHub workflow similar to a real development environment.

The project helped me understand the relationship between:

Git
  |
  v
GitHub
  |
  v
GitHub Actions
  |
  v
CI/CD
  |
  v
Build / Test / Deploy

This repository represents the Git & GitHub stage of my DevOps learning path and provides the foundation for the next stages of the journey.

Project Status
Git                  [Completed]
GitHub               [Completed]
Branching            [Completed]
Pull Requests        [Completed]
GitHub Actions       [Completed]
Git Security         [Completed]
Linux Automation     [Completed]
