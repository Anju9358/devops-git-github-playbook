# Enterprise DevOps Repository

A reference monorepo for application code, infrastructure, and delivery pipelines.

## Layout

| Path | Purpose |
|---|---|
| `application/` | Flask sample service and tests |
| `docker/` | Dockerfile and docker-compose |
| `terraform/` | AWS infrastructure as code |
| `kubernetes/` | Raw manifests |
| `helm/` | Helm chart for the app |
| `scripts/` | Deploy, hooks, branch-protection and recovery helpers |
| `.github/` | Workflows, PR template, CODEOWNERS |

## Quick start

```bash
# Run locally
docker compose -f docker/docker-compose.yml up --build
curl localhost:8080/health

# Tests
cd application && pip install -r requirements.txt && pytest

# Deploy
./scripts/deploy.sh dev <image-tag>
```

## Branching model

- `main`: protected, always deployable
- `develop`: integration branch
- `feature/*`, `fix/*`, `hotfix/*`: short-lived, merged by PR

Commit style: `type(scope): message` (feat, fix, docs, chore, ci, infra).

## Security rules

1. Never commit secrets. Use GitHub Secrets, a vault, or `kubectl create secret`.
2. Install the pre-commit hook: `cp scripts/pre-commit-secret-scan.sh .git/hooks/pre-commit`
3. If a secret leaks, rotate it first, then clean history (see `scripts/recover.md`).

## Branch protection

```bash
./scripts/setup-branch-protection.sh <owner>/<repo>
```

## Recovery

See [scripts/recover.md](scripts/recover.md).
