$port = 8092
$sitePath = $PSScriptRoot
$iisExpress = "C:\Program Files\IIS Express\iisexpress.exe"

Write-Host "Stopping any running IIS Express..."
Get-Process -Name iisexpress -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Seconds 1

Write-Host "Starting IIS Express on port $port pointing to $sitePath..."
$proc = Start-Process -FilePath $iisExpress -ArgumentList "/path:`"$sitePath`" /port:$port /clr:v4.0" -PassThru -WindowStyle Hidden

Start-Sleep -Seconds 3

$pages = @(
    "Default.aspx",
    "DonateFood.aspx",
    "Explore.aspx",
    "FoodDetails.aspx",
    "FindFood.aspx",
    "HowItWorks.aspx",
    "NGOs.aspx",
    "RegisterNGO.aspx",
    "RestaurantOnboarding.aspx",
    "Volunteer.aspx",
    "Deliveries.aspx",
    "Impact.aspx",
    "DatabaseSchema.aspx",
    "About.aspx",
    "Contact.aspx",
    "Login.aspx",
    "Register.aspx",
    "Profile.aspx",
    "Certificate.aspx",
    "ForgotPassword.aspx",
    "VerifyOTP.aspx",
    "OTPVerified.aspx",
    "ResetPassword.aspx",
    "PasswordSuccess.aspx",
    "Dashboard.aspx",
    "Notifications.aspx",
    "Admin.aspx"
)

$allPassed = $true

foreach ($p in $pages) {
    $url = "http://localhost:$port/$p"
    try {
        $resp = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 15
        if ($resp.StatusCode -eq 200) {
            Write-Host "[OK 200] $p" -ForegroundColor Green
        } else {
            Write-Host "[$($resp.StatusCode)] $p" -ForegroundColor Red
            $allPassed = $false
        }
    } catch {
        Write-Host "[FAIL] $p : $_" -ForegroundColor Red
        $allPassed = $false
    }
}

Write-Host "`nAll pages tested. Stopping IIS Express..."
Stop-Process -Id $proc.Id -Force

if ($allPassed) {
    Write-Host "`n>>> ALL $($pages.Count) ASP.NET WEB PAGES COMPILED & PASSED WITH HTTP 200 OK! <<<" -ForegroundColor Green
} else {
    Write-Host "`n>>> SOME PAGES FAILED TO COMPILE OR RETURNED ERRORS. <<<" -ForegroundColor Red
}
