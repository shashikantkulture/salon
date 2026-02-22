# Script to rename logo file
$logoPath = "public\logo.png.png"
$newPath = "public\logo.png"

if (Test-Path $logoPath) {
    Rename-Item -Path $logoPath -NewName "logo.png" -Force
    Write-Host "✓ Successfully renamed logo.png.png to logo.png"
} else {
    Write-Host "File logo.png.png not found in public folder"
}
