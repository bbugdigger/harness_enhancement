# Standardized boot + verify. Edit the three commands for this project.
$INSTALL_CMD = "{{INSTALL_CMD}}"
$VERIFY_CMD  = "{{VERIFY_CMD}}"
$START_CMD   = "{{START_CMD}}"

Write-Host "cwd: $(Get-Location)"
if ($INSTALL_CMD) { Write-Host "== install =="; Invoke-Expression $INSTALL_CMD }
if ($VERIFY_CMD) {
  Write-Host "== verify =="
  Invoke-Expression $VERIFY_CMD
  if ($LASTEXITCODE -ne 0) { Write-Error "Baseline verification FAILED. Fix the baseline before new feature work."; exit 1 }
}
Write-Host "== start command (run manually) =="
Write-Host $START_CMD
if ($env:RUN_START_COMMAND -eq "1" -and $START_CMD) { Invoke-Expression $START_CMD }