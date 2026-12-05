# renovate-config

Shared Renovate preset for DevArtsLab org repos + self-hosted runner
(GitHub Actions, no third-party app install).

## Adopt in a repo

Add `renovate.json` at the repo root:

```json
{
  "$schema": "https://docs.renovatebot.com/renovate-schema.json",
  "extends": ["github>DevArtsLab/renovate-config"]
}
```

Or merge the onboarding PR Renovate raises in each discovered repo; it
already carries this `extends` line.

## Policy mapping (mirrors tool-pnpm-fleet)

| Lab rule                                        | Preset setting                          |
| ----------------------------------------------- | --------------------------------------- |
| `minimum-release-age=1440` in `.npmrc`          | `minimumReleaseAge: "1 day"`            |
| Single pinned pnpm toolchain                    | `packageManager` updates disabled; `pnpm-fleet pin` re-pins the fleet |
| Weekly batched updates (Dependabot precedent)   | `schedule: before 6am on Monday` ET     |
| Minor/patch batching                            | grouped, `minimumGroupSize: 2`          |
| No auto-merge                                   | off (config:recommended)                |

## Runner

`.github/workflows/renovate.yml` runs `renovatebot/github-action` weekly
(Mon 06:00 UTC) plus `workflow_dispatch` for manual runs. Autodiscovery is
scoped to `DevArtsLab/*`. Dispatch inputs: `dry_run` for safe previews,
`repositories` to scope a run by name.

Required secret: `RENOVATE_TOKEN` - fine-grained PAT on the DevArtsLab org
(Contents: read/write, Pull requests: read/write, Metadata: read, all
repositories). Set with:

    gh secret set RENOVATE_TOKEN --repo DevArtsLab/renovate-config

## Rollout

Phase 1 (prove the flow): `tool-pnpm-fleet`, `devartslab-site`,
`voice-quote`, `tool-ai-costs`, `platforms`.

- `tool-ai-costs` already runs Dependabot: merge its onboarding PR, then
  remove `.github/dependabot.yml` so only one update bot runs.
- `platforms` carries a fork-inherited `renovate.json`: replace its
  `extends` with this preset.

Then let autodiscover onboard the rest of the org repo by repo; each one
is gated by its own onboarding PR.
