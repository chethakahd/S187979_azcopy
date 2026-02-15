$logPath = "C:\AzCopyLogs"
   

$planPath = "C:\AzCopyPlans"
   

$daysOld = 7 # Adjust retention period
      

Get-ChildItem $logPath -Recurse | Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-$daysOld) } | Remove-Item -Force
   

Get-ChildItem $planPath -Recurse | Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-$daysOld) } | Remove-Item -Force
     