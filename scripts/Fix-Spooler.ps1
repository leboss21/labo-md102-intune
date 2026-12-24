$service = Get-Service -Name Spooler
if ($service.Status -ne 'Running') {
    Start-Service -Name Spooler
    Write-Output "Spooler arrete -> redemarre"
} else {
    Write-Output "Spooler OK"
}