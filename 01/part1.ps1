$o = 1; foreach ($x in (Get-Content in.txt | Group-Object -NoElement | Sort-Object Count -Descending | Select-Object -First 3)) { $o *= [long]$x.Name } $o
