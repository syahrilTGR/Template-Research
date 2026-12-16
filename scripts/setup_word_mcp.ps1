<#
## 🔍 File Properties (Inline Index Block)
- **File Path:** `scripts/setup_word_mcp.ps1`
- **Purpose:** Portable Windows PowerShell 5.1 setup script to install and register `word-mcp-live` in Antigravity global `mcp_config.json`.
- **Functions & Roles:** Resolves `uvx` or `$HOME\thesis_venv\Scripts\word-mcp-live.exe` dynamically, backs up existing `mcp_config.json` to `%TEMP%`, and safely merges `word-mcp-live` into `%USERPROFILE%\.gemini\config\mcp_config.json`.
- **Upstream Dependencies:** `scripts/setup_env.ps1` (optional, for `$HOME\thesis_venv`)
- **Downstream Dependencies:** `supportFiles/word_mcp_live_setup.md`, `supportFiles/FILE_INDEX.md`
#>

param(
    [string]$Author = "",
    [string]$Initials = "",
    [ValidateSet("auto", "uvx", "venv")]
    [string]$Mode = "auto",
    [string]$ConfigPath = (Join-Path $env:USERPROFILE ".gemini\config\mcp_config.json")
)

$ErrorActionPreference = "Stop"

Write-Host "--- Portable word-mcp-live MCP Setup ---" -ForegroundColor Cyan

# 1. Resolve Author & Initials
if ([string]::IsNullOrWhiteSpace($Author)) {
    $Author = Read-Host "Enter author name for Word comments/track changes (MCP_AUTHOR)"
    if ([string]::IsNullOrWhiteSpace($Author)) {
        $Author = $env:USERNAME
    }
}

if ([string]::IsNullOrWhiteSpace($Initials)) {
    $defaultInitials = ($Author -split "\s+" | Where-Object { $_ -ne "" } | ForEach-Object { $_.Substring(0, 1).ToUpper() }) -join ""
    if ([string]::IsNullOrWhiteSpace($defaultInitials)) { $defaultInitials = "AI" }
    $inputInitials = Read-Host "Enter author initials [default: $defaultInitials]"
    if ([string]::IsNullOrWhiteSpace($inputInitials)) {
        $Initials = $defaultInitials
    } else {
        $Initials = $inputInitials.Trim()
    }
}

# 2. Decide Execution Mode (uvx vs local thesis_venv)
$uvxCmd = Get-Command uvx -ErrorAction SilentlyContinue
$selectedMode = $Mode
if ($selectedMode -eq "auto") {
    if ($null -ne $uvxCmd) {
        $selectedMode = "uvx"
    } else {
        $selectedMode = "venv"
    }
}

$serverCommand = ""
$serverArgs = @()

if ($selectedMode -eq "uvx") {
    if ($null -eq $uvxCmd) {
        Write-Host "Error: 'uvx' not found in PATH. Install uv or run with -Mode venv." -ForegroundColor Red
        exit 1
    }
    Write-Host "[1/3] Using portable 'uvx' mode (zero hardcoded path)." -ForegroundColor Green
    $serverCommand = "uvx"
    $serverArgs = @("word-mcp-live")
} else {
    $venvPath = Join-Path $HOME "thesis_venv"
    $venvPython = Join-Path $venvPath "Scripts\python.exe"
    $wordMcpExe = Join-Path $venvPath "Scripts\word-mcp-live.exe"

    if (-not (Test-Path $venvPython)) {
        Write-Host "Error: Virtual environment not found at $venvPath. Run scripts\setup_env.ps1 first." -ForegroundColor Red
        exit 1
    }

    if (-not (Test-Path $wordMcpExe)) {
        Write-Host "[1/3] Installing word-mcp-live into $venvPath..." -ForegroundColor Yellow
        & $venvPython -m pip install --upgrade word-mcp-live
        if ($LASTEXITCODE -ne 0) {
            Write-Host "Error: Failed to install word-mcp-live via pip." -ForegroundColor Red
            exit 1
        }
    } else {
        Write-Host "[1/3] Found existing word-mcp-live at $wordMcpExe" -ForegroundColor Green
    }

    if (-not (Test-Path $wordMcpExe)) {
        Write-Host "Error: word-mcp-live.exe still missing after install at $wordMcpExe" -ForegroundColor Red
        exit 1
    }

    $serverCommand = $wordMcpExe
    $serverArgs = @()
}

# 3. Load or initialize Antigravity global mcp_config.json
Write-Host "[2/3] Updating Antigravity global MCP config at $ConfigPath..." -ForegroundColor Yellow
$configDir = Split-Path $ConfigPath -Parent
if (-not (Test-Path $configDir)) {
    New-Item -ItemType Directory -Path $configDir -Force | Out-Null
}

$configObj = $null
if (Test-Path $ConfigPath) {
    $backupPath = Join-Path $env:TEMP "mcp_config.json.bak"
    Copy-Item -Path $ConfigPath -Destination $backupPath -Force
    Write-Host "Backup saved to $backupPath" -ForegroundColor DarkGray

    $rawJson = Get-Content -Path $ConfigPath -Raw -Encoding UTF8
    if (-not [string]::IsNullOrWhiteSpace($rawJson)) {
        $configObj = $rawJson | ConvertFrom-Json
    }
}

if ($null -eq $configObj) {
    $configObj = [PSCustomObject]@{}
}

if (-not ($configObj.PSObject.Properties.Name -contains "mcpServers") -or $null -eq $configObj.mcpServers) {
    $configObj | Add-Member -MemberType NoteProperty -Name "mcpServers" -Value ([PSCustomObject]@{}) -Force
}

$wordServerEntry = [PSCustomObject]@{
    command = $serverCommand
    args    = $serverArgs
    env     = [PSCustomObject]@{
        MCP_AUTHOR          = $Author
        MCP_AUTHOR_INITIALS = $Initials
    }
}

$configObj.mcpServers | Add-Member -MemberType NoteProperty -Name "word-mcp-live" -Value $wordServerEntry -Force

# 4. Write UTF-8 (no BOM) JSON safely
$jsonOutput = $configObj | ConvertTo-Json -Depth 10
$utf8NoBom = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText($ConfigPath, ($jsonOutput + "`n"), $utf8NoBom)

Write-Host "[3/3] Done! Registered 'word-mcp-live' ($selectedMode mode) for author '$Author' ($Initials)." -ForegroundColor Green
Write-Host "Restart Antigravity / reload MCP servers to activate word-mcp-live." -ForegroundColor Cyan
