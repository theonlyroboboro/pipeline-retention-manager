#Requires -Modules @{ ModuleName = 'Pester'; ModuleVersion = '5.0' }

# Runs the tests and writes coverage in SonarQube's generic format
$root = Split-Path $PSScriptRoot
$results = New-Item -ItemType Directory -Force "$root/testresults"

$config = New-PesterConfiguration
$config.Run.Path = $PSScriptRoot
$config.Run.PassThru = $true
$config.CodeCoverage.Enabled = $true
$config.CodeCoverage.Path = "$root/src/tasks/RetentionLease/run.ps1"
$config.CodeCoverage.OutputPath = "$results/pester-coverage.xml"
$run = Invoke-Pester -Configuration $config

$covered = $run.CodeCoverage.CommandsExecuted
$commands = @($covered) + @($run.CodeCoverage.CommandsMissed)

$xml = @('<coverage version="1">')
foreach ($file in $commands | Group-Object File) {
    $path = [IO.Path]::GetRelativePath($root, $file.Name).Replace('\', '/')
    $xml += "  <file path=`"$path`">"
    foreach ($line in $file.Group | Group-Object Line) {
        $hit = [bool]($covered | Where-Object { $_.File -eq $file.Name -and $_.Line -eq [int]$line.Name })
        $xml += "    <lineToCover lineNumber=`"$($line.Name)`" covered=`"$($hit.ToString().ToLower())`"/>"
    }
    $xml += '  </file>'
}
$xml += '</coverage>'
Set-Content "$results/coverage.xml" $xml

if ($run.Result -ne 'Passed') { exit 1 }
