# Git Security

## Overview

Sensitive information must never be committed to a Git repository.

Examples of sensitive data include:

- Passwords
- API tokens
- AWS access keys
- AWS secret keys
- Private SSH keys
- `.env` files
- Database credentials

## Using .gitignore

Sensitive files are excluded using `.gitignore`.

Example:

```gitignore
.env
*.log
secrets.txt
test-secret.txt
*.pem
The project verifies .gitignore rules using:
git check-ignore -v <file>

GitHub Secrets

Sensitive values required by GitHub Actions should be stored as
GitHub repository secrets instead of being written directly inside
workflow files.

The project uses the following repository secret:

DEVOPS_TRAINING_SECRET

The secret is accessed by the workflow using:

${{ secrets.DEVOPS_TRAINING_SECRET }}

The actual secret value is never stored in the repository.

Secret Verification

The workflow verifies that the secret is available without exposing
its value in the workflow logs.

if [ -n "${{ secrets.DEVOPS_TRAINING_SECRET }}" ]; then
    echo "Secret is available"
else
    echo "Secret is missing"
    exit 1
fi

The GitHub Actions log confirms:

Secret is available

The actual secret value is not printed.

Secret Exposure

Removing a sensitive file from the latest commit does not necessarily
remove the secret from Git history.

If a real credential is exposed:

Revoke or rotate the credential immediately.
Remove the sensitive data from the repository.
Review the Git history.
Replace the exposed credential with a new one.
Security Rules

This project follows these basic rules:

Never commit passwords.
Never commit API tokens.
Never commit AWS credentials.
Never commit private keys.
Never commit .env files.
Use .gitignore for local sensitive files.
Use GitHub Secrets for CI/CD credentials.
Never print secret values in workflow logs.
