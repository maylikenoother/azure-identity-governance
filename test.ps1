$ErrorActionPreference = 'Stop'
$rows = @(& "$PSScriptRoot/Review-Access.ps1")
$actual = @($rows | ForEach-Object { "$($_.Person)/$($_.Action)/$($_.Group)" })
$expected = @('joiner/Request/cv-read','mover/Remove/cv-logs','leaver/Remove/cv-logs','leaver/Remove/cv-read','leaver/Escalate/external')
if ($actual.Count -ne 5 -or (Compare-Object $expected $actual)) { throw 'Access review differed from policy' }
$rows | Format-Table
'PASS: four identity states'