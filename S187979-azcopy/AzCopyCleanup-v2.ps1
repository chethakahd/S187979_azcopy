# Paths to clean
$logPath      = "F:\AzCopyLogs"
$planPath     = "F:\AzCopyPlans"
$testLogPath  = "C:\Axios\AzCopyCleanup\TestLogs"

# Retention period (days)
$daysOld = 3
$cutoff  = (Get-Date).AddDays(-$daysOld)

# Loop through all cleanup paths
foreach ($path in @($logPath, $planPath, $testLogPath)) {

    if (Test-Path $path) {
        Get-ChildItem $path -Recurse -File |
        Where-Object { $_.LastWriteTime -lt $cutoff } |
        Remove-Item -Force -ErrorAction SilentlyContinue
    }
}
