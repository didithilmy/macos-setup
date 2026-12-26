# AGENTS.md

A chezmoi source repository that sets up a developer Mac. It is public.

## Layout

- `bootstrap.sh`: entry point, run with `curl ... | bash`.
- `Brewfile`: Homebrew formulae and casks.
- `dot_*`: files chezmoi writes to the home directory.
- `run_onchange_before_10-packages.sh.tmpl`: runs `brew bundle` when the Brewfile changes.
- `run_onchange_after_20-java.sh`: SDKMAN, JDK, Maven and Gradle.
- `run_onchange_after_30-node.sh`: nvm, Node LTS and npm.

## Rules

- Never commit passwords, tokens or keys.
- Manage Java, Maven and Gradle with SDKMAN, and Node with nvm, not Homebrew.
- List any new file that must not be copied to the home directory in `.chezmoiignore`.
- Keep scripts safe to run more than once.
- Read from `/dev/tty` for prompts, because `bootstrap.sh` is piped into bash.
- Update `README.md` when setup steps change.

## Checks

    for file in bootstrap.sh run_onchange_after_*.sh; do bash -n "$file"; done
    chezmoi diff
