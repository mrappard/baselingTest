# Vaultie GitHub Baseline

A ready-to-push repository template that enforces the working model described in the Vaultie branching and repository governance document.

This template is designed to support:

- short-lived ticket-based branches
- pull-request based merges
- Jira ticket enforcement in branch names, commits, and PR titles
- tag-based deployments from `production`
- cleanup of stale branches
- documented repository ownership and review expectations

## What this template enforces

From repository code and workflows:

- PR titles must begin with a Jira-style ticket key such as `PROJ-123:`
- branch names must match one of:
  - `feature/PROJ-123-description`
  - `bugfix/PROJ-123-description`
  - `release/v1.2.3`
  - `patch/v1.2.4`
  - `production`
  - `main`
- commit messages are linted against a Jira-style prefix such as `PROJ-123: ...`
- CI runs on pull requests targeting `main`, `release/*`, `patch/*`, and `production`
- deployments trigger only from semantic version tags like `v1.2.3`
- stale branches can be reported and optionally deleted on a schedule

From GitHub settings or org policy:

- branch protection / rulesets
- auto-delete merged branches
- restrict who can push to protected branches
- required reviews and status checks

## Quick start

```bash
git init
cp -R . /path/to/new-repo
cd /path/to/new-repo
npm install
npm run prepare
```

Then:

1. Push the repo to GitHub.
2. Enable the repository's Actions permissions.
3. Apply the GitHub rulesets in `docs/github-rulesets.json`.
4. Turn on **Automatically delete head branches** in GitHub settings.
5. Update `CODEOWNERS`, the Jira key regexes, and deployment command placeholders.

## Required GitHub secrets

If you wire the deploy workflow to a real environment, add the required secrets for that environment. The template includes a placeholder deployment step.

## Notes

- `main` is the integration branch, not the deployment artifact.
- `production` is the branch intended to reflect the currently deployed build.
- tags are the deployment record.
- release and patch branches are temporary.
