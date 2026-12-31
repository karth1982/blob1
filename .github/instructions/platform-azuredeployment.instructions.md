---
applyTo: "azuredeployment/**"
---

# Platform rules for azuredeployment/

Owned by the platform team and synced from the central standards repo. Do not edit in this repo; changes here are overwritten.

These rules add to `platform-baseline.instructions.md` for files under `azuredeployment/`. Report them on the "Platform changes" line of the summary. For worked examples, use the `platform-code-review` skill.

## Bicep (*.bicep, *.bicepparam)

- BCP-01 (Must fix) Require the tags `Environment`, `Owner` and `CostCenter` on every resource that supports tags.
- BCP-02 (Should fix) Use an Azure Verified Module (`br/public:avm/...`) when one exists for the resource type.
- BCP-03 (Must fix) Flag hardcoded locations; use a `location` parameter or `resourceGroup().location`.
- BCP-04 (Should fix) Flag hardcoded SKUs and sizes; expose them as parameters with `@allowed` values.
- BCP-05 (Should fix) Require a `@description` decorator on every parameter.
- BCP-06 (Must fix) Mark parameters that carry secrets with `@secure()`, and never give them a default value.

## Pipeline YAML (azure-pipelines*.yml, pipelines/**, .github/workflows/**)

- PIP-01 (Should fix) Extend or reference the approved platform templates in `azuredeployment/templates/` instead of copying their steps inline.
- PIP-02 (Must fix) Flag inline secrets; read them from a variable group linked to Key Vault or from GitHub secrets.
- PIP-03 (Should fix) Pin task and action versions to a major version or commit SHA; flag `@latest`, `@main` or unpinned tasks.
- PIP-04 (Must fix) Require an environment with an approval check before any stage that deploys to production.

## PowerShell (*.ps1, *.psm1)

- PS-01 (Must fix) Wrap Az and Microsoft Graph calls in `try`/`catch`, and stop or rethrow on failure.
- PS-02 (Should fix) Start scripts with `Set-StrictMode -Version Latest` and `$ErrorActionPreference = 'Stop'`.
- PS-03 (Should fix) Give every function comment-based help with at least `.SYNOPSIS` and `.PARAMETER` entries.
- PS-04 (Must fix) Flag `ConvertTo-SecureString -AsPlainText` with a literal string, and any credential written in the script.
