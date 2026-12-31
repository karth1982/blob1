---
name: platform-code-review
description: Platform team code review for pull requests that change files under azuredeployment/ (Bicep, pipeline YAML, PowerShell). Use when reviewing infrastructure, deployment pipelines or deployment scripts against the platform rules SEC, BCP, PIP and PS.
---

# Platform code review

Owned by the platform team and synced from the central standards repo. Do not edit in this repo; changes here are overwritten.

The rules themselves are in `.github/instructions/platform-baseline.instructions.md` and `.github/instructions/platform-azuredeployment.instructions.md`. This skill explains how to apply them. `examples.md` in this folder shows a failing and a passing example for each rule.

## Steps

1. List the changed files and split them into two groups: under `azuredeployment/`, and everything else.
2. For each changed file under `azuredeployment/`, check the SEC rules and the BCP, PIP or PS rules for its file type.
3. For every other changed file, check only the SEC rules.
4. Before posting a comment, compare the code with the failing and passing examples in `examples.md`. If the change matches neither clearly, do not comment.
5. Write each comment as: rule ID, severity, one sentence on the problem, and the corrected code.
6. End with the review summary in the exact format from `platform-baseline.instructions.md`.

## Judgement notes

- BCP-02: only flag when an Azure Verified Module exists for that resource type. If unsure, do not flag.
- PIP-01: only flag when the pipeline repeats steps that an approved template in `azuredeployment/templates/` already provides.
- SEC-05: a comment in the code explaining why public access is needed is enough; do not flag it then.
- Values such as `<placeholder>`, `$(VariableName)`, `${{ secrets.NAME }}` or Key Vault references are not secrets.
