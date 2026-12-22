# Lore Dev one-line install:  irm https://raw.githubusercontent.com/so-what-llc/lore-dev/main/install.ps1 | iex
# Downloads the latest release installer, checks its SHA-256 against the release manifest, then runs it.
& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

    if ($env:OS -ne 'Windows_NT' -or -not [Environment]::Is64BitOperatingSystem) {
        throw 'Lore Dev needs 64-bit Windows.'
    }

    $base = 'https://github.com/so-what-llc/lore-dev/releases/latest/download'
    $dir = Join-Path ([IO.Path]::GetTempPath()) ('lore-dev-' + [Guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory $dir | Out-Null
    try {
        Invoke-WebRequest -UseBasicParsing "$base/manifest.json" -OutFile "$dir\manifest.json"
        $manifest = Get-Content -Raw "$dir\manifest.json" | ConvertFrom-Json
        $setup = Join-Path $dir 'lore-cell-setup.exe'
        Write-Host "Downloading Lore Dev $($manifest.version -replace '-rs$') ..."
        Invoke-WebRequest -UseBasicParsing $manifest.installer.url -OutFile $setup

        $hash = (Get-FileHash $setup -Algorithm SHA256).Hash
        if ($hash -ne $manifest.installer.sha256) { throw "Checksum mismatch. Nothing was installed." }

        # LORE_INSTALL_ARGS passes extra options to the installer (used for testing).
        $extra = @()
        if ($env:LORE_INSTALL_ARGS) { $extra = $env:LORE_INSTALL_ARGS -split '\|' }
        & $setup install @extra | Out-Host
        if ($LASTEXITCODE -ne 0) { throw "Install failed (exit $LASTEXITCODE)." }
        Write-Host 'Lore Dev is installed. Restart your coding agent.'
    }
    finally { Remove-Item -Recurse -Force $dir -ErrorAction SilentlyContinue }
}
