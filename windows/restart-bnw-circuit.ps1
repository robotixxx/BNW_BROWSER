$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$Network = Join-Path $Root 'network'
$Client = Join-Path $Network 'bnw.exe'
$Profile = Join-Path $Root 'profile'
$PidFile = Join-Path $Profile 'bnw.pid'
New-Item -ItemType Directory -Force -Path $Profile | Out-Null

function Test-BnwProxy {
    $tcp = New-Object System.Net.Sockets.TcpClient
    try {
        $async = $tcp.BeginConnect('127.0.0.1', 5165, $null, $null)
        if (-not $async.AsyncWaitHandle.WaitOne(250)) { return $false }
        $tcp.EndConnect($async)
        return $true
    } catch { return $false }
    finally { $tcp.Close() }
}

try {
    if (-not (Test-Path $Client)) { throw 'Bundled BNW client is missing.' }
    if (Test-Path $PidFile) {
        $oldPid = 0
        [void][int]::TryParse((Get-Content -Raw $PidFile), [ref]$oldPid)
        if ($oldPid -gt 0) {
            $old = Get-Process -Id $oldPid -ErrorAction SilentlyContinue
            if ($old -and $old.ProcessName -eq 'bnw') { Stop-Process -Id $oldPid -Force }
        }
    }
    $deadline = (Get-Date).AddSeconds(12)
    while ((Get-Date) -lt $deadline -and (Test-BnwProxy)) { Start-Sleep -Milliseconds 150 }
    if (Test-BnwProxy) { throw 'The previous proxy did not release 127.0.0.1:5165.' }

    $next = Start-Process -FilePath $Client -WorkingDirectory $Network `
        -ArgumentList 'proxy -config bnwrc-vps -listen 127.0.0.1:5165' -WindowStyle Hidden -PassThru
    Set-Content -Path $PidFile -Value $next.Id -Encoding Ascii
    $deadline = (Get-Date).AddSeconds(45)
    while ((Get-Date) -lt $deadline) {
        if (Test-BnwProxy) { exit 0 }
        if ($next.HasExited) { throw 'BNW exited before the new circuit became ready.' }
        Start-Sleep -Milliseconds 250
    }
    throw 'Timed out while building the new BNW circuit.'
} catch {
    Write-Error $_
    exit 1
}
