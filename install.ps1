$ErrorActionPreference = "Stop"

$Repo = "ktechhydle/insite"
$InstallDir = "$env:LOCALAPPDATA\Programs\insite"

# Detect architecture
$Arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture

switch ($Arch) {
    "X64" {
        $Asset = "insite-windows-x86_64.exe"
    }
    "Arm64" {
        Write-Error "Windows ARM64 is not currently supported."
        exit 1
    }
    default {
        Write-Error "Unsupported architecture: $Arch"
        exit 1
    }
}

$Url = "https://github.com/$Repo/releases/latest/download/$Asset"

Write-Host "Installing Insite..."

# Create installation directory
New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null

# Download executable
Invoke-WebRequest -Uri $Url -OutFile "$InstallDir\insite.exe"

# Add to user PATH if necessary
$UserPath = [Environment]::GetEnvironmentVariable("Path", "User")

if ($UserPath -notlike "*$InstallDir*") {
    [Environment]::SetEnvironmentVariable(
        "Path",
        "$UserPath;$InstallDir",
        "User"
    )

    Write-Host "Added Insite to your user PATH."
}

Write-Host "Insite installed successfully!"
Write-Host "Restart your terminal to use 'insite'."
