$ErrorActionPreference = 'Stop'
$s = New-Object Microsoft.PowerShell.Commands.WebRequestSession
$r = Invoke-WebRequest -UseBasicParsing -WebSession $s http://localhost:8080/login
"GET /login -> $($r.StatusCode)"
if ($r.Content -match '_csrf"\s+value="([^"]+)"') { $csrf = $Matches[1] } else { throw 'CSRF not found' }
"CSRF found (prefix): $($csrf.Substring(0,8))..."
$body = @{ username = 'admin'; password = '123456'; _csrf = $csrf }
$login = Invoke-WebRequest -UseBasicParsing -WebSession $s -Method Post -Body $body http://localhost:8080/login
"POST /login -> $($login.StatusCode) FinalUri: $($login.BaseResponse.ResponseUri)"
if ($login.Content -match 'Dashboard') { 'LOGIN_PASS: landed on Dashboard' } else { 'LOGIN_FAIL: no Dashboard in response'; $login.Content.Substring(0,[Math]::Min(500,$login.Content.Length)) }
$dash = Invoke-WebRequest -UseBasicParsing -WebSession $s http://localhost:8080/dashboard
"DASH content has admin: $($dash.Content -match 'admin')"
$s2 = New-Object Microsoft.PowerShell.Commands.WebRequestSession
$unauth = Invoke-WebRequest -UseBasicParsing -WebSession $s2 http://localhost:8080/dashboard
"UNAUTH /dashboard -> $($unauth.BaseResponse.ResponseUri) has Login form: $($unauth.Content -match 'Login')"
