# Git Workflow

## Overview

This project follows a feature-branch workflow to keep the `main` branch stable.

## Standard Workflow

main
  |
  +-- feature branch
          |
       changes
          |
       git diff
          |
       git add
          |
       git commit
          |
       git push
          |
    Pull Request
          |
       Review
          |
       Merge
          |
         main

## Basic Workflow

### 1. Update the main branch

```bash
git switch main
git pull --ff-only origin main
