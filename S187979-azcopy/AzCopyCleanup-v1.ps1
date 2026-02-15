$logPath  = "F:\AzCopyLogs"
$planPath = "F:\AzCopyPlans"
$daysOld  = 7

$cutoff = (Get-Date).AddDays(-$daysOld)

foreach ($path in @($logPath, $planPath)) {
    if (Test-Path $path) {
        Get-ChildItem $path -Recurse -File |
        Where-Object { $_.LastWriteTime -lt $cutoff } |
        Remove-Item -Force -ErrorAction SilentlyContinue
    }
}
