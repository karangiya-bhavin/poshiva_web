$src = "C:\Users\Smit koyani\.gemini\antigravity\scratch\PoshivaWeb"
$dst1 = "C:\Users\Smit koyani\OneDrive\Desktop\PoshivaWeb"
$dst2 = "C:\Users\Smit koyani\Desktop\PoshivaWeb"

Write-Host "Syncing to OneDrive Desktop: $dst1"
if (-not (Test-Path $dst1)) {
    New-Item -ItemType Directory -Path $dst1 -Force | Out-Null
}
Copy-Item -Path "$src\*" -Destination $dst1 -Recurse -Force

if (Test-Path "C:\Users\Smit koyani\Desktop") {
    Write-Host "Syncing to standard Desktop: $dst2"
    if (-not (Test-Path $dst2)) {
        New-Item -ItemType Directory -Path $dst2 -Force | Out-Null
    }
    Copy-Item -Path "$src\*" -Destination $dst2 -Recurse -Force
}

Write-Host "Sync finished successfully!"
Get-ChildItem -Path $dst1 | Select-Object Name, Length, LastWriteTime
