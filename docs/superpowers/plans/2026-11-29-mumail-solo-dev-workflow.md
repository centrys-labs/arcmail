# mumail Solo Dev Workflow & Repo Setup Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Set up a clean `feature/* -> staging -> main` Git workflow with CI checks and `mumail` branding in `.github/` for `centrys-labs/arcmail`.

**Architecture:** Replace upstream `Mail-0/Zero` / `0.email` workflows and templates with a streamlined solo-dev CI pipeline (`ci.yml` on PRs to `staging` and `main`), remove incompatible upstream automation (`lingo-dev.yml`, `deploy-to-prod-command.yml`, `sync-production.yml`), and create the `staging` branch from `main`. Branch protection rulesets on GitHub require `gh auth login` or GitHub UI configuration.

**Tech Stack:** Git, GitHub Actions, pnpm, Turborepo, oxlint.

## Global Constraints

- Repository: `centrys-labs/arcmail` (`mumail` branding).
- Solo-dev branch protection model: PR required, CI required, 0 required approvals, no direct push or force-push on `main` and `staging`.
- No auto-deploy to Cloudflare in GitHub Actions (manual/local deploy for now).
- Do not modify application code, database schemas, `apps/server/wrangler.jsonc`, or `.env.local`.

---

### Task 1: Clean up and update `.github/workflows/`

**Files:**
- Modify: `.github/workflows/ci.yml`
- Delete: `.github/workflows/lingo-dev.yml`
- Delete: `.github/workflows/deploy-to-prod-command.yml`
- Delete: `.github/workflows/sync-production.yml`

- [ ] **Step 1: Update `.github/workflows/ci.yml`**

Replace `.github/workflows/ci.yml` so it runs on `pull_request` targeting `main` and `staging` (plus `workflow_dispatch`), with a `ci` job running `oxlint` and `build:frontend` (using pnpm cache):

```yaml
name: CI

on:
  pull_request:
    branches:
      - main
      - staging
  workflow_dispatch:

concurrency:
  group: ${{ github.workflow }}-${{ github.ref }}
  cancel-in-progress: true

jobs:
  ci:
    name: Lint & Build
    timeout-minutes: 15
    runs-on: ubuntu-latest
    steps:
      - name: Checkout Code
        uses: actions/checkout@v4

      - name: Setup pnpm
        uses: pnpm/action-setup@v4

      - name: Setup Node
        uses: actions/setup-node@v4
        with:
          node-version: 22
          cache: pnpm

      - name: Install dependencies
        run: pnpm install --frozen-lockfile

      - name: Lint JS
        run: pnpm dlx oxlint@latest --deny-warnings

      - name: Build Frontend
        run: pnpm build:frontend
```

- [ ] **Step 2: Remove incompatible upstream workflows**

Run: `git rm .github/workflows/lingo-dev.yml .github/workflows/deploy-to-prod-command.yml .github/workflows/sync-production.yml`
Expected: All three files removed from `.github/workflows/`.

- [ ] **Step 3: Validate YAML syntax**

Run: `python3 -c "import yaml; yaml.safe_load(open('.github/workflows/ci.yml'))"`
Expected: Exit code 0 with no syntax errors.

---

### Task 2: Update `.github/` templates & docs for `mumail` branding

**Files:**
- Modify: `.github/PULL_REQUEST_TEMPLATE.md`
- Modify: `.github/ISSUE_TEMPLATE/bug_report.yml`
- Modify: `.github/CONTRIBUTING.md`

- [ ] **Step 1: Simplify `.github/PULL_REQUEST_TEMPLATE.md` for `mumail` solo dev**

Update `.github/PULL_REQUEST_TEMPLATE.md` to a concise solo-dev PR template referencing `mumail` (removing `Mail-0/Zero` links and anti-AI boilerplate).

- [ ] **Step 2: Update `.github/ISSUE_TEMPLATE/bug_report.yml` for `mumail`**

Update description/header text to reference **mumail** instead of generic/upstream wording.

- [ ] **Step 3: Update `.github/CONTRIBUTING.md` for `mumail` (`centrys-labs/arcmail`)**

Update repository URLs, project name (`0.email` / `Mail-0/Zero` -> `mumail` / `centrys-labs/arcmail`), and workflow instructions (`feature/* -> staging -> main`).

- [ ] **Step 4: Verify no stray `Mail-0/Zero` or `0.email` branding in `.github/`**

Run: `rg -n "Mail-0/Zero|0\.email" .github/`
Expected: No matches.

---

### Task 3: Create `staging` branch & verify repo state

- [ ] **Step 1: Create local `staging` branch from `main` (if not already present)**

Run: `git branch staging main`
Expected: `staging` branch created at `main` HEAD.

- [ ] **Step 2: Verify `git status`, `git branch`, and workflow files**

Run: `git status -s && git branch -a && ls -la .github/workflows`
Expected: Only `ci.yml` in `.github/workflows/`, `staging` branch present, clean working tree ready to commit & push.
