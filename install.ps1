$dest = "$env:USERPROFILE\.vscode\extensions\vsc-afl-synt-7.10.0"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item -Path ".\package.json", ".\language-configuration.json", ".\README.md" -Destination $dest -Force
Copy-Item -Path ".\syntaxes", ".\themes" -Destination $dest -Recurse -Force