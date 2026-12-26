# Windows setup script for dotfiles
# Run as Administrator for symlink support

$DotfilesDir = "$env:USERPROFILE\dotfiles"
$ConfigDir = "$env:USERPROFILE\.config"

if (-not (Test-Path $ConfigDir)) {
    New-Item -ItemType Directory -Path $ConfigDir | Out-Null
}

# ~/.config 配下
New-Item -ItemType SymbolicLink -Path "$ConfigDir\nvim" -Target "$DotfilesDir\nvim" -Force
New-Item -ItemType SymbolicLink -Path "$ConfigDir\fish" -Target "$DotfilesDir\fish" -Force
New-Item -ItemType SymbolicLink -Path "$ConfigDir\wezterm" -Target "$DotfilesDir\wezterm" -Force
New-Item -ItemType SymbolicLink -Path "$ConfigDir\git" -Target "$DotfilesDir\.config\git" -Force

# ~/ 直下
New-Item -ItemType SymbolicLink -Path "$env:USERPROFILE\.gitconfig" -Target "$DotfilesDir\.gitconfig" -Force
New-Item -ItemType SymbolicLink -Path "$env:USERPROFILE\.gitconfig.local" -Target "$DotfilesDir\.gitconfig.local" -Force
New-Item -ItemType SymbolicLink -Path "$env:USERPROFILE\.gitignore" -Target "$DotfilesDir\.gitignore" -Force

Write-Host "Dotfiles setup complete! (Windows)"
