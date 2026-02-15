# ================================
# AzCopy Logs & Plans Cleanup Script
# ================================

# Folder to clean
$LogPath = "C:\Axios\AzCopyCleanup\TestLogs"

# Retention period (days)
$RetentionDays = 5

# Calculate cutoff date
$CutoffDate = (Get-Date).AddDays(-$RetentionDays)

# Verify path exists
if (Test-Path $LogPath) {

    # Get files older than retention period
    $OldFiles = Get-ChildItem -Path $LogPath -Recurse -File |
                Where-Object { $_.LastWriteTime -lt $CutoffDate }

    foreach ($File in $OldFiles) {
        try {
            Remove-Item $File.FullName -Force -ErrorAction Stop
        }
        catch {
            Write-EventLog -LogName Application `
                           -Source "AzCopyCleanup" `
                           -EntryType Error `
                           -EventId 1001 `
                           -Message "Failed to delete file: $($File.FullName). Error: $_"
        }
    }
}
else {
    Write-EventLog -LogName Application `
                   -Source "AzCopyCleanup" `
                   -EntryType Warning `
                   -EventId 1000 `
                   -Message "AzCopy cleanup path not found: $LogPath"
}
