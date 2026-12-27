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

# 名前とメールは git に入れないので、なければ前の場所かひな形から作る
$GitLocal = "$DotfilesDir\.config\git\config.local"
if (-not (Test-Path $GitLocal)) {
    if (Test-Path "$DotfilesDir\.gitconfig.local") {
        Copy-Item "$DotfilesDir\.gitconfig.local" $GitLocal
    } elseif (Test-Path "$env:USERPROFILE\.gitconfig.local") {
        Copy-Item "$env:USERPROFILE\.gitconfig.local" $GitLocal
    } else {
        Copy-Item "$GitLocal.example" $GitLocal
        Write-Host "Edit $GitLocal and set your name and email."
    }
}

# git の設定は ~/.config/git にまとめたので、~/ 直下の古いものは退避する
$BackupDir = "$env:USERPROFILE\.dotfiles-backup\$(Get-Date -Format 'yyyyMMdd-HHmmss')"
foreach ($Name in '.gitconfig', '.gitconfig.local', '.gitignore') {
    $Old = Get-Item "$env:USERPROFILE\$Name" -Force -ErrorAction SilentlyContinue
    if ($Old) {
        New-Item -ItemType Directory -Path $BackupDir -Force | Out-Null
        Move-Item $Old.FullName $BackupDir
    }
}

Write-Host "Dotfiles setup complete! (Windows)"
