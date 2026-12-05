param (
    [string]$Token = $env:GH_TOKEN
)

$ErrorActionPreference = "Stop"
Push-Location $PSScriptRoot

try {
    if (-not $Token -and (Test-Path ".env")) {
        Get-Content ".env" | ForEach-Object {
            if ($_ -match '^\s*(?:GH_TOKEN|GITHUB_TOKEN)\s*=\s*(.+?)\s*$') {
                $Token = $matches[1].Trim('"').Trim("'")
            }
        }
    }

    if (-not $Token) {
        Write-Error "Missing GitHub token. Set GH_TOKEN/GITHUB_TOKEN or add it to .env."
        exit 1
    }

    $owner = "neelkanth-patel26"
    $repo = "ocal-office"

    $releaseInfoPath = Join-Path $PSScriptRoot "release_info.json"
    $shellPkgPath = Join-Path $PSScriptRoot "apps\shell\package.json"

    if (-not (Test-Path $releaseInfoPath)) {
        Write-Error "release_info.json not found at $releaseInfoPath"
        exit 1
    }

    $releaseData = Get-Content $releaseInfoPath -Raw | ConvertFrom-Json
    $tag = $releaseData.tag_name
    $version = (Get-Content $shellPkgPath -Raw | ConvertFrom-Json).version

    $headers = @{
        Authorization = "token $Token"
        Accept        = "application/vnd.github.v3+json"
        "User-Agent"  = "Ocal-Office-Release-Bot"
    }

    Write-Output "Checking for existing release $tag on $owner/$repo..."
    $releases = Invoke-RestMethod -Uri "https://api.github.com/repos/$owner/$repo/releases" -Method Get -Headers $headers
    $release = $releases | Where-Object { $_.tag_name -eq $tag } | Select-Object -First 1

    $rawJson = [System.IO.File]::ReadAllText($releaseInfoPath, [System.Text.Encoding]::UTF8)

    if ($release) {
        $releaseId = $release.id
        Write-Output "Existing release found. ID: $releaseId - Syncing release notes..."
        Invoke-RestMethod -Uri "https://api.github.com/repos/$owner/$repo/releases/$releaseId" -Method Patch -Headers $headers -Body $rawJson -ContentType "application/json; charset=utf-8" | Out-Null
        $release = Invoke-RestMethod -Uri "https://api.github.com/repos/$owner/$repo/releases/$releaseId" -Method Get -Headers $headers
    } else {
        Write-Output "Creating new release $tag..."
        $release = Invoke-RestMethod -Uri "https://api.github.com/repos/$owner/$repo/releases" -Method Post -Headers $headers -Body $rawJson -ContentType "application/json; charset=utf-8"
        $releaseId = $release.id
        Write-Output "New release created. ID: $releaseId"
    }

    $artifacts = @()
    $innoExe = Join-Path $PSScriptRoot "dist-inno\Ocal-Office-$version-Setup.exe"
    if (Test-Path $innoExe) { $artifacts += $innoExe }

    $latestYml = Join-Path $PSScriptRoot "apps\shell\release\latest.yml"
    if (Test-Path $latestYml) { $artifacts += $latestYml }

    $nsisExes = Get-ChildItem (Join-Path $PSScriptRoot "apps\shell\release\*$version*.exe") -ErrorAction SilentlyContinue
    if ($nsisExes) {
        foreach ($f in $nsisExes) { $artifacts += $f.FullName }
    }

    $blockmaps = Get-ChildItem (Join-Path $PSScriptRoot "apps\shell\release\*$version*.blockmap") -ErrorAction SilentlyContinue
    if ($blockmaps) {
        foreach ($f in $blockmaps) { $artifacts += $f.FullName }
    }

    if ($artifacts.Count -eq 0) {
        Write-Warning "No release artifacts found to upload. Run build-dist.ps1 or npm --workspace=@genoffice/shell run dist:win first."
        exit 1
    }

    Add-Type -AssemblyName System.Net.Http

    foreach ($file in $artifacts) {
        $fileName = Split-Path $file -Leaf
        $dotName = $fileName.Replace(' ', '.')
        $existingAssets = $release.assets | Where-Object { $_.name -eq $fileName -or $_.name -eq $dotName }
        if ($existingAssets) {
            foreach ($ea in $existingAssets) {
                Write-Output "Deleting existing asset: $($ea.name) (ID: $($ea.id))"
                try {
                    Invoke-RestMethod -Uri "https://api.github.com/repos/$owner/$repo/releases/assets/$($ea.id)" -Method Delete -Headers $headers | Out-Null
                    Start-Sleep -Seconds 2
                } catch {
                    Write-Warning "Could not delete $($ea.name): $($_.Exception.Message)"
                }
            }
        }

        $encodedName = [Uri]::EscapeDataString($fileName)
        $uploadUri = "https://uploads.github.com/repos/$owner/$repo/releases/$releaseId/assets?name=$encodedName"
        Write-Output "Uploading $fileName ($([math]::Round((Get-Item $file).Length / 1MB, 2)) MB)..."

        $maxRetries = 3
        $uploaded = $false
        for ($attempt = 1; $attempt -le $maxRetries; $attempt++) {
            try {
                $handler = New-Object System.Net.Http.HttpClientHandler
                $client = New-Object System.Net.Http.HttpClient($handler)
                $client.Timeout = [TimeSpan]::FromMinutes(20)
                $client.DefaultRequestHeaders.Add("Authorization", "token $Token")
                $client.DefaultRequestHeaders.Add("User-Agent", "Ocal-Office-Release-Bot")
                $client.DefaultRequestHeaders.Add("Accept", "application/vnd.github.v3+json")

                $fileStream = [System.IO.File]::OpenRead($file)
                try {
                    $content = New-Object System.Net.Http.StreamContent($fileStream)
                    $content.Headers.ContentType = [System.Net.Http.Headers.MediaTypeHeaderValue]::Parse("application/octet-stream")
                    $response = $client.PostAsync($uploadUri, $content).GetAwaiter().GetResult()
                    $respBody = $response.Content.ReadAsStringAsync().GetAwaiter().GetResult()
                    if (-not $response.IsSuccessStatusCode) {
                        throw "Upload failed with status $($response.StatusCode): $respBody"
                    }
                    Write-Output "Successfully uploaded $fileName"
                    $uploaded = $true
                    break
                } finally {
                    $fileStream.Dispose()
                    $client.Dispose()
                }
            } catch {
                Write-Warning "Attempt $attempt failed: $($_.Exception.Message)"
                if ($attempt -lt $maxRetries) {
                    Write-Output "Retrying in 5 seconds..."
                    Start-Sleep -Seconds 5
                }
            }
        }

        if (-not $uploaded) {
            throw "Failed to upload $fileName after $maxRetries attempts."
        }
    }

    Write-Output "Release deployment complete! View at: $($release.html_url)"
} catch {
    Write-Error "Deployment failed: $($_.Exception.Message)"
    exit 1
} finally {
    Pop-Location
}
