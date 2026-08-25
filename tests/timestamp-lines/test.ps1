Write-Host "Line one"
Write-Host "Line two"

$VerbosePreference = 'Continue'
$DebugPreference = 'Continue'
$InformationPreference = 'Continue'

Write-Warning "Waring one"
Write-Debug "Debug one"
Write-Verbose "Verbose one"
Write-Information "Information One"
Write-Error "Error one"

Write-Host "---EOF"