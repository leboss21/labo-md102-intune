$service = Get-Service -Name Spooler
if ($service.Status -ne 'Running') {
    Write-Output "Spooler arrete"
    exit 1
}
Write-Output "Spooler OK"
exit 0