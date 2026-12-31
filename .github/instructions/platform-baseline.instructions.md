---
applyTo: "**"
---

# Platform review baseline

Owned by the platform team and synced from the central standards repo. Do not edit in this repo; changes here are overwritten.

These rules apply to every file in a pull request. Files under `azuredeployment/` also follow `platform-azuredeployment.instructions.md`.

## How to comment

- Comment only when a change breaks a numbered rule. Start each comment with the rule ID in brackets, for example `[SEC-01]`.
- Give each comment a severity: **Must fix** (security risk or broken deployment) or **Should fix** (standards gap with low risk).
- Explain the problem in one sentence and show the corrected line or block.
- Comment only on lines this pull request adds or changes.
- Post one comment per problem, and at most 10 comments per review. If there are more, list the remaining rule IDs in the summary.
- If you are not sure a rule is broken, do not comment.

## Do not comment on

- Formatting, whitespace, line length or ordering.
- Naming style, unless a numbered rule covers it.
- Spelling and grammar in comments or documentation.
- Code that this pull request did not change.
- Matters a linter or formatter already checks.
- Suggestions to add comments, logging or tests, unless a numbered rule requires them.
- Restating what the code does.

## Security rules (all files)

- SEC-01 Flag any password, key, token, PAT, connection string or certificate written in plain text.
- SEC-02 Require secrets to come from Key Vault references or the platform's secret store, not from variables or parameters with values.
- SEC-03 Flag service principal client secrets where a managed identity or workload identity federation could be used.
- SEC-04 Flag role assignments of Owner, Contributor or User Access Administrator at subscription scope or higher.
- SEC-05 Flag resources or endpoints opened to the public internet (for example `0.0.0.0/0`, `*` or public network access enabled) without a comment explaining why.

## Review summary format

End every review with this summary, using exactly these lines:

```
Platform changes (azuredeployment/): Ready for platform approval | Changes needed: <rule IDs> | No platform changes
Other changes: No blocking issues | Changes needed: <rule IDs> | No other changes
Risk: Low | Medium | High
Summary: two or three sentences for the approvers about what changed and what must be fixed before merge.
```

- Use "Changes needed" when any Must fix comment applies to that area.
- Risk is High if any Must fix applies, Medium if only Should fix comments apply, and Low otherwise.
