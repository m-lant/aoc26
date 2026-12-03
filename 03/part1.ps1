$l = @{}; $r = 0; $c = 0
foreach ($line in [System.IO.File]::ReadLines("$PWD\in.txt")) {
    $l[$r] = [System.Collections.Generic.List[int]]::new()
    $i = -1
    while (($i = $line.IndexOf('#', $i + 1)) -ne -1) {
        $l[$r].Add($i)
    }
    $r++
}
for ($x1 = 0; $x1 -lt $l.Count; $x1++) {
    $v = $l[$x1]
    for ($i = 0; $i -lt $v.Count - 1; $i++) {
        for ($j = $i + 1; $j -lt $v.Count; $j++) {
            $y1 = $v[$i]
            $y2 = $v[$j]
            $x2 = $x1 + $y2 - $y1
            if ($x2 -ge $l.Count) { break }
            if ($l[$x2].BinarySearch($y1) -ge 0 -and $l[$x2].BinarySearch($y2) -ge 0) {
                $c++
            }
        }
    }
}
$c
