$ErrorActionPreference = "Stop"

# Build all projects
dotnet build -c Release

# Publish outputs
dotnet publish OfficeAttendanceTracker.Desktop -c Release -o ./publish/desktop
dotnet publish OfficeAttendanceTracker.Service -c Release -o ./publish/service

# Determine suffix: git SHA (7 chars) or date
$suffix = ""

try {
    $suffix = (git rev-parse --short=7 HEAD).Trim()
} catch {
    $suffix = (Get-Date -Format "yyyyMMdd")
}

# Zip files
$desktopZip = "OfficeAttendanceTracker.Desktop.$suffix.zip"
$serviceZip = "OfficeAttendanceTracker.Service.$suffix.zip"

# Remove old zips 
Remove-Item ./publish/$desktopZip, ./publish/$serviceZip -ErrorAction SilentlyContinue


# Create zips
Compress-Archive -Path ./publish/desktop/* -DestinationPath ./publish/$desktopZip
Compress-Archive -Path ./publish/service/* -DestinationPath ./publish/$serviceZip

Write-Host "Created:"
Write-Host " - $desktopZip"
Write-Host " - $serviceZip"
