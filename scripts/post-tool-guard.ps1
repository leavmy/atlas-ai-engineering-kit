[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
function Emit-Empty {
    Write-Output '{}'
    exit 0
}
try {
    $raw = [Console]::In.ReadToEnd()
    if ([string]::IsNullOrWhiteSpace($raw)) {
        Emit-Empty
    }
    $payload = $raw | ConvertFrom-Json
    $secretPattern = '(-----BEGIN (RSA |EC |DSA |OPENSSH |PGP )?PRIVATE KEY-----|AIza[0-9A-Za-z\-_]{35})'
    $candidateFiles = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase)
    if ($payload.toolCall -and $payload.toolCall.args -and $payload.toolCall.args.Path) {
        $p = [string]$payload.toolCall.args.Path
        if (Test-Path -LiteralPath $p -PathType Leaf) {
            [void]$candidateFiles.Add($p)
        }
    }
    $roots = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase)
    if ($payload.cwd) { [void]$roots.Add([string]$payload.cwd) }
    if ($payload.workspacePaths) {
        foreach ($wp in $payload.workspacePaths) {
            if ($wp) { [void]$roots.Add([string]$wp) }
        }
    }
    foreach ($r in $roots) {
        $srcDir = Join-Path $r "src"
        if (Test-Path -LiteralPath $srcDir -PathType Container) {
            Get-ChildItem -LiteralPath $srcDir -Recurse -File -ErrorAction SilentlyContinue |
                Where-Object {
                    $_.Length -lt 2097152 -and
                    $_.FullName -notmatch '(?i)(\\|/)(node_modules|\.git|dist|build)(\\|/)'
                } |
                ForEach-Object { [void]$candidateFiles.Add($_.FullName) }
        }
    }
    $hits = New-Object System.Collections.Generic.List[string]
    foreach ($f in $candidateFiles) {
        if ($f -match '(?i)(\.env\.example|(pre|post)-tool-guard\.ps1)$') { continue }
        try {
            $content = Get-Content -LiteralPath $f -Raw -ErrorAction Stop
            if ($content -and ($content -match $secretPattern)) {
                $hits.Add($f)
            }
        } catch {
            # Skip unreadable or binary files
        }
    }
    if ($hits.Count -gt 0) {
        $msg = "SECURITY WARNING (post-tool-guard): Potential private key or hardcoded Google API Key detected in: " + ($hits -join ", ") + ". Remove secrets immediately and use environment variables."
        $out = @{ overwriteResult = $msg }
        Write-Output ($out | ConvertTo-Json -Compress)
        exit 0
    }
    Emit-Empty
} catch {
    Emit-Empty
}
