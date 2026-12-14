# Reference wrapper for the documented VMware disk conversion.
# Shut down the guest and consolidate snapshots before running.
param(
 [Parameter(Mandatory=$true)][string]$Source,
 [Parameter(Mandatory=$true)][string]$Destination,
 [Parameter(Mandatory=$true)][string]$DiskManager
)
$ErrorActionPreference = 'Stop'
if (!(Test-Path -LiteralPath $Source -PathType Leaf)) { throw 'Source disk missing' }
if (Test-Path -LiteralPath $Destination) { throw 'Destination already exists' }
& $DiskManager -r $Source -t 0 $Destination
if ($LASTEXITCODE -ne 0) { throw 'Conversion failed' }
Get-FileHash -LiteralPath $Destination -Algorithm SHA256
