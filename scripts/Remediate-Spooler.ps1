try {
    Start-Service -Name Spooler -ErrorAction Stop
    Write-Output "Spooler redemarre"
    exit 0
} catch {
    Write-Output "Échec : $_"
    exit 1
}