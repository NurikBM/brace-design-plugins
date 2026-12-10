$ErrorActionPreference = "Stop"
git config core.hooksPath .githooks
Write-Host "Installed Brace git hooks: core.hooksPath = $(git config --get core.hooksPath)"
