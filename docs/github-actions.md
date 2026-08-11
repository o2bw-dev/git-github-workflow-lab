# GitHub Actions

## Overview

GitHub Actions is a CI/CD automation platform integrated with GitHub.

In this project, GitHub Actions is used to automatically run a workflow
when changes are pushed to the repository.

## Workflow

The workflow follows this basic process:

Developer
    |
    | git push
    v
GitHub Repository
    |
    v
GitHub Actions
    |
    +-- Set up job
    |
    +-- Checkout repository
    |
    +-- Run workflow steps
    |
    +-- Complete job

## Workflow File

The workflow is stored in:

`.github/workflows/hello.yml`

The workflow uses the following configuration:

```yaml
on:
  push:
This means the workflow is triggered when changes are pushed to GitHub.

Runner

The workflow runs on:

runs-on: ubuntu-latest

GitHub provides an Ubuntu runner to execute the workflow.

Checkout Repository

The workflow uses:

- name: Checkout repository
  uses: actions/checkout@v4

The actions/checkout@v4 action checks out the repository so that
the workflow can access the project files.

Workflow Steps

The project contains a simple step that runs:

echo "Hello DevOps!"

The workflow was successfully executed on GitHub Actions.

Verification

The workflow was verified through the GitHub Actions interface.

The workflow completed successfully and the job logs showed:

Hello DevOps!
CI/CD Relationship

GitHub Actions connects Git/GitHub with CI/CD automation:

Developer
|
| git commit
v
Git push
|
v
GitHub
|
v
GitHub Actions
|
+-- Build
|
+-- Test
|
+-- Deploy

This project currently demonstrates the workflow and automation
foundation that will later be extended with build, test, and deployment
stages.

Project Learning

Through this project, I practiced:

Creating a GitHub Actions workflow
Using YAML workflow configuration
Using ubuntu-latest runners
Using actions/checkout@v4
Running commands inside a workflow
Reading GitHub Actions logs
Verifying successful workflow execution
Understanding the relationship between Git, GitHub, and CI/CD
