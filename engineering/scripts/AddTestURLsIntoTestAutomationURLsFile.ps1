param (
    [string]$testsFolderPath,
    [string]$outputFilePath,
    [string]$jsonAppIdsPath,
    [string]$tenantId
)

$urls = @()

$jsonAppId = Get-Content -Path $jsonAppIdsPath -Raw
$jsonObject = $jsonAppId | ConvertFrom-Json

$folders = Get-ChildItem -Path $testsFolderPath -Directory

foreach ($folder in $folders) {
    
    $appId = ""
    foreach ($key in $jsonObject.PSObject.Properties.Name) {
        if ($folder.Name -like "$key") {
            $appId = $jsonObject.$key
            break
        }
    }
    
    $folderFullName = $folder.FullName
    $testFiles = Get-ChildItem -Path "${folderFullName}\Src\Tests" -Recurse -Filter *.yaml

    $pattern = "'([0-9a-fA-F-]+)' As TestCase"

    foreach ($file in $testFiles) {
        $fileContent = Get-Content -Path $file

        foreach ($line in $fileContent) {
            if ($line -match $pattern) {
                $testCaseId = $matches[1]
                $url = "https://apps.powerapps.com/play/${appId}?tenantId=${tenantId}&__PATestCaseId=${testCaseId}"
                $urls += $url

                Write-Output "Added: $url"
            }
        }
    }
}

$jsonObject = [PSCustomObject]@{
    TestURLs = $urls
}

$jsonOutput = $jsonObject | ConvertTo-Json -Depth 3

# Ensure that the directory exists
$outputDir = [System.IO.Path]::GetDirectoryName($outputFilePath)

if (-not (Test-Path -Path $outputDir)) {
    New-Item -ItemType Directory -Path $outputDir -Force
}

$jsonOutput | Set-Content -Path $outputFilePath -Encoding utf8
