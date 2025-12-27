\
Import-Module WebAdministration
$appcmd = Join-Path $env:WinDir "System32\inetsrv\appcmd.exe"
& $appcmd unlock config /section:system.webServer/handlers
& $appcmd unlock config /section:system.webServer/modules
& $appcmd unlock config /section:system.webServer/security/authentication/anonymousAuthentication
& $appcmd unlock config /section:system.webServer/security/authentication/windowsAuthentication
& $appcmd unlock config /section:system.webServer/defaultDocument
& $appcmd unlock config /section:system.webServer/staticContent
iisreset
