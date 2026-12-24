<div align="center">

# zizmor

**Static analysis for GitHub Actions.**

![GitHub Release](https://img.shields.io/github/v/release/zizmorcore/zizmor?display_name=tag)
![GitHub License](https://img.shields.io/github/license/zizmorcore/zizmor)

</div>

## About

zizmor finds security problems in GitHub Actions workflows, composite
actions, Dependabot and pre-commit configuration: template injection,
dangerous triggers such as `pull_request_target`, credential persistence,
unpinned or impostor action references, excessive permissions, cache
poisoning and more. Run `zizmor .` in a repository to audit everything
GitHub Actions would use. Findings come as cargo-style diagnostics, or as
JSON, SARIF or GitHub annotations with `--format`; `--fix` repairs some of
them automatically, and `--lsp` runs it as a language server for your
editor.

**Network use.** Without a GitHub token zizmor runs offline and never
touches the network. If `GH_TOKEN`, `GITHUB_TOKEN` or `ZIZMOR_GITHUB_TOKEN`
is set (or `--gh-token` is given), it also runs online audits that query the
GitHub API, and it can audit a remote `user/repo` slug. Pass `--offline` (or
set `ZIZMOR_OFFLINE=true`) to stay offline even with a token in your
environment; `--no-online-audits` disables only the online audits. Online
mode needs the system CA certificates (`ca-certificates`). zizmor collects no
telemetry and never upgrades itself: updates come through apt.

Bash, zsh and fish completions are included.

**[Read the documentation](https://docs.zizmor.sh/)**
