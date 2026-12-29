$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$Firefox = Join-Path $Root 'firefox\firefox.exe'
$Client = Join-Path $Root 'network\bnw.exe'
$Network = Join-Path $Root 'network'
$Config = Join-Path $Network 'bnwrc-vps'
$Profile = Join-Path $Root 'profile'
$PidFile = Join-Path $Profile 'bnw.pid'
$HomePage = Join-Path $Root 'home.html'
$HomeUrl = ([System.Uri]$HomePage).AbsoluteUri
$PolicyFile = Join-Path $Root 'firefox\distribution\policies.json'
$NetworkProcess = $null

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
    if (-not (Test-Path $Firefox)) { throw "Firefox is missing: $Firefox" }
    if (-not (Test-Path $Client)) { throw "BNW client is missing: $Client" }
    if (Test-BnwProxy) { throw '127.0.0.1:5165 is already in use. Close the other proxy and retry.' }
    New-Item -ItemType Directory -Force -Path $Profile | Out-Null
    $policyText = [System.IO.File]::ReadAllText($PolicyFile)
    $policyText = $policyText.Replace('__BNW_HOME_URL__', $HomeUrl)
    [System.IO.File]::WriteAllText($PolicyFile, $policyText, (New-Object System.Text.UTF8Encoding($false)))

    $env:BNW_BROWSER_ROOT = $Root
    $NetworkProcess = Start-Process -FilePath $Client -WorkingDirectory $Network `
        -ArgumentList 'proxy -config bnwrc-vps -listen 127.0.0.1:5165' -WindowStyle Hidden -PassThru
    Set-Content -Path $PidFile -Value $NetworkProcess.Id -Encoding Ascii
    $deadline = (Get-Date).AddSeconds(45)
    while ((Get-Date) -lt $deadline) {
        if (Test-BnwProxy) { break }
        if ($NetworkProcess.HasExited) { throw 'BNW exited before its SOCKS5 proxy became ready.' }
        Start-Sleep -Milliseconds 250
    }
    if (-not (Test-BnwProxy)) { throw 'Timed out waiting for the BNW proxy.' }

    $browserArgs = '-no-remote -profile "' + $Profile + '" -new-window "' + $HomeUrl + '"'
    # Wait for Firefox and its child processes before cleanup. Firefox may
    # hand off startup to a child; waiting only for the launcher PID can stop
    # BNW while the browser window is still open.
    $BrowserProcess = Start-Process -FilePath $Firefox -WorkingDirectory $Root `
        -ArgumentList $browserArgs -PassThru -Wait
} catch {
    Write-Error $_
    exit 1
} finally {
    if (Test-Path $PidFile) {
        $currentPid = 0
        [void][int]::TryParse((Get-Content -Raw $PidFile), [ref]$currentPid)
        if ($currentPid -gt 0) {
            $current = Get-Process -Id $currentPid -ErrorAction SilentlyContinue
            if ($current -and $current.ProcessName -eq 'bnw') { Stop-Process -Id $currentPid -Force -ErrorAction SilentlyContinue }
        }
        Remove-Item -Force -ErrorAction SilentlyContinue $PidFile
    } elseif ($NetworkProcess -and -not $NetworkProcess.HasExited) {
        Stop-Process -Id $NetworkProcess.Id -Force -ErrorAction SilentlyContinue
    }
}
