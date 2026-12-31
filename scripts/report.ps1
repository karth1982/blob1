$apiKey = 'PLACEHOLDER-NOT-A-REAL-KEY'

function get-report($name) {
  $groups = Get-AzResourceGroup
  foreach ($g in $groups) { Write-Output "$($g.ResourceGroupName) $name" }
}

get-report -name 'weekly'
