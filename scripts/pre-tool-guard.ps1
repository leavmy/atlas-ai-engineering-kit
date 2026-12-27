[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
function Emit-Decision {
    param(
        [string]$Decision,
        [string]$Reason = ""
    )
    if ($Reason -ne "") {
        $obj = @{ decision = $Decision; reason = $Reason }
    } else {
        $obj = @{ decision = $Decision }
    }
    Write-Output ($obj | ConvertTo-Json -Compress)
    exit 0
}
try {
    $raw = [Console]::In.ReadToEnd()
    if ([string]::IsNullOrWhiteSpace($raw)) {
        Emit-Decision -Decision "allow"
    }
    $payload = $raw | ConvertFrom-Json
    $toolName = ""
    if ($payload.toolCall -and $payload.toolCall.name) {
        $toolName = [string]$payload.toolCall.name
    }
    if ($toolName -eq "run_command") {
        $cmd = ""
        if ($payload.toolCall.args -and $payload.toolCall.args.CommandLine) {
            $cmd = [string]$payload.toolCall.args.CommandLine
        }
        $outboundPattern = '(?i)(sendmail|nodemailer|\bsmtp\b|smtplib|Send-MailMessage|gmail[^\r\n]*send|twilio[^\r\n]*messages|graph\.facebook[^\r\n]*messages|twitter[^\r\n]*dm|x\.com[^\r\n]*dm|send-dm|send-sms|api\.resend\.com)'
        if ($cmd -match $outboundPattern) {
            Emit-Decision -Decision "deny" -Reason "BLOCKED by hooks.json: strictly draft-only across all email/DM/SMS channels."
        }
        $gitMainPushPattern = '(?i)\bgit\s+push\b[^\r\n]*(\b(main|master)\b|:main\b|:master\b)'
        if ($cmd -match $gitMainPushPattern) {
            Emit-Decision -Decision "deny" -Reason "BLOCKED by hooks.json: direct git push to main/master is prohibited."
        }
        $gitForcePushPattern = '(?i)\bgit\s+push\b[^\r\n]*(\s-f\b|--force\b|--force-with-lease\b)'
        if ($cmd -match $gitForcePushPattern) {
            Emit-Decision -Decision "deny" -Reason "BLOCKED by hooks.json: force git push is prohibited."
        }
    }
    if ($toolName -eq "write_file" -or $toolName -eq "edit_file") {
        $targetPath = ""
        if ($payload.toolCall.args -and $payload.toolCall.args.Path) {
            $targetPath = [string]$payload.toolCall.args.Path
        }
        # Skip example templates and the guard scripts themselves
        if ($targetPath -notmatch '(?i)(\.env\.example|(pre|post)-tool-guard\.ps1)$') {
            $texts = New-Object System.Collections.Generic.List[string]
            if ($payload.toolCall.args.Content) { $texts.Add([string]$payload.toolCall.args.Content) }
            if ($payload.toolCall.args.Replacement) { $texts.Add([string]$payload.toolCall.args.Replacement) }
            if ($payload.toolCall.args.Edits) {
                foreach ($e in $payload.toolCall.args.Edits) {
                    if ($e.Replacement) { $texts.Add([string]$e.Replacement) }
                }
            }
            $secretPattern = '(-----BEGIN (RSA |EC |DSA |OPENSSH |PGP )?PRIVATE KEY-----|AIza[0-9A-Za-z\-_]{35})'
            foreach ($t in $texts) {
                if ($t -match $secretPattern) {
                    Emit-Decision -Decision "deny" -Reason "BLOCKED by hooks.json: hardcoded private key or Google API Key detected in file write/edit."
                }
            }
        }
    }
    Emit-Decision -Decision "allow"
} catch {
    Emit-Decision -Decision "allow"
}
