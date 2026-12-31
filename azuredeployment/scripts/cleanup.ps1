param([string]$ResourceGroupName)

function Remove-OldDeployments {
    param([string]$Name)
    $deployments = Get-AzResourceGroupDeployment -ResourceGroupName $Name
    $deployments | Where-Object { $_.Timestamp -lt (Get-Date).AddDays(-30) } | Remove-AzResourceGroupDeployment
}

$pw = ConvertTo-SecureString 'PLACEHOLDER-NOT-A-REAL-PASSWORD' -AsPlainText -Force
$rg = Get-AzResourceGroup -Name $ResourceGroupName
Remove-OldDeployments -Name $rg.ResourceGroupName
