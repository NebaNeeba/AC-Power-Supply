[CmdletBinding()]
param(
    [string]$KiCadCli
)

$ErrorActionPreference = 'Stop'

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$designDirectory = Join-Path $repositoryRoot 'hardware\ac_power_supply'
$schematicFile = Join-Path $designDirectory 'ac_power_supply.kicad_sch'
$boardFile = Join-Path $designDirectory 'ac_power_supply.kicad_pcb'
$reportDirectory = Join-Path $repositoryRoot 'build\kicad'

if (-not $KiCadCli) {
    $cliCommand = Get-Command 'kicad-cli' -ErrorAction SilentlyContinue
    if ($cliCommand) {
        $KiCadCli = $cliCommand.Source
    }
    else {
        $windowsCandidate = 'C:\Program Files\KiCad\10.0\bin\kicad-cli.exe'
        if (Test-Path -LiteralPath $windowsCandidate) {
            $KiCadCli = $windowsCandidate
        }
    }
}

if (-not $KiCadCli -or -not (Test-Path -LiteralPath $KiCadCli)) {
    throw 'KiCad CLI was not found. Install KiCad 10.x or pass -KiCadCli with its full path.'
}

$versionText = (& $KiCadCli version 2>&1 | Select-Object -Last 1).ToString().Trim()
if ($versionText -notmatch '^10\.') {
    throw "This project requires KiCad 10.x; found '$versionText'."
}

New-Item -ItemType Directory -Force -Path $reportDirectory | Out-Null

$ercReport = Join-Path $reportDirectory 'erc.json'
& $KiCadCli sch erc --format json --units mm --severity-all --exit-code-violations --output $ercReport $schematicFile
if ($LASTEXITCODE -ne 0) {
    throw "KiCad ERC failed. See $ercReport"
}

$drcReport = Join-Path $reportDirectory 'drc.json'
& $KiCadCli pcb drc --format json --units mm --severity-all --exit-code-violations --output $drcReport $boardFile
if ($LASTEXITCODE -ne 0) {
    throw "KiCad DRC failed. See $drcReport"
}

Write-Host "KiCad $versionText verification passed."
Write-Host "ERC: $ercReport"
Write-Host "DRC: $drcReport"
Write-Warning 'Passing ERC/DRC validates configured CAD rules only. It is not fabrication, energization, or safety approval.'
