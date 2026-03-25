# Branching Strategy

This repository follows the Vaultie governance model.

## Rules

- `main` is the integration branch.
- `production` represents the currently deployed state.
- work branches are temporary and tied to a Jira ticket.
- release and patch branches are temporary.
- production deployments are driven from tags.

## Branch patterns

- `feature/PROJ-123-description`
- `bugfix/PROJ-123-description`
- `release/v1.2.3`
- `patch/v1.2.4`

## Commit format

- `PROJ-123: Add logging to payment service`
- `PROJ-123 #close Fixed the payment bug`

## PR title format

- `PROJ-123: Add logging to payment service`
