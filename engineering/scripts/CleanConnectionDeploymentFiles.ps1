param (
    [string]$projectSourceFolder,
    [string]$deploymentFilesFolder
)

if(-not ($projectSourceFolder -and $deploymentFilesFolder))
{
    Write-Error "You must set the following parameters:"
    Write-Error '-projectSourceFolder - The project folder path'
    Write-Error '-deploymentFilesFolder - The path to the folder containing all the deployment-settings'
    exit 1
}

if (-not (Test-Path -Path $projectSourceFolder -PathType Container))
{
    Write-Error "The folder containing the project-files does not exist"
    exit 1;
}

if (-not (Test-Path -Path $deploymentFilesFolder -PathType Container))
{
    Write-Error "The folder containing the deployment-files does not exist."
    exit 1;
}

$customizationsFile=$projectSourceFolder + "/Other/Customizations.xml"
if (-not (Test-Path -Path $customizationsFile -PathType Leaf))
{
    Write-Error "The customization file was not found."
    exit 1
}

$environmentVariableFolder=$projectSourceFolder + "/environmentvariabledefinitions"
$includeEnvironmentVariables = $true
if (-not (Test-Path -Path $environmentVariableFolder -PathType Container))
{
    Write-Information "The folder containing the environment variables was not found; skipping environment variables"
    $includeEnvironmentVariables = $false
}

## convert environment-variable-xml-files to json format (with the same property order) for easier comparison
$environmentObjects = @()
if ($includeEnvironmentVariables) {
    Get-ChildItem $environmentVariableFolder -Directory | ForEach-Object {
        [xml]$xml = Get-Content -Path "$($_.FullName)/environmentvariabledefinition.xml"

        $environmentObj =
            [ordered]@{
                SchemaName = $xml.environmentvariabledefinition.schemaname
                Value = $xml.environmentvariabledefinition.defaultvalue # required due to a bug in the import tool
            }

        if ($xml.environmentvariabledefinition.defaultvalue) {
            $environmentObj.DefaultValue = $xml.environmentvariabledefinition.defaultvalue
        }

        $environmentObj += [ordered]@{
            Name = [ordered]@{
                Default = $xml.environmentvariabledefinition.displayname.default
            }
            TypeId = [int]$xml.environmentvariabledefinition.type
        }

        if ($xml.environmentvariabledefinition.description) {
            $environmentObj.Description = [ordered]@{
                Default = $xml.environmentvariabledefinition.description.default
            }
        }

        if ($xml.environmentvariabledefinition.description.label) {
            $environmentObj.Description += [ordered]@{
                ByLcid = @{
                    $xml.environmentvariabledefinition.description.label.languagecode = $xml.environmentvariabledefinition.description.label.description
                }
            }
        }

        if ($xml.environmentvariabledefinition.displayname.label) {
            $environmentObj.Name += [ordered]@{
                ByLcid = @{
                    $xml.environmentvariabledefinition.displayname.label.languagecode = $xml.environmentvariabledefinition.displayname.label.description
                }
            }
        }

        $environmentObj += [ordered]@{
            IsRequired = [bool]($xml.environmentvariabledefinition.isrequired -eq "1")
        }

        $environmentObjects += $environmentObj
    }
}

# grep all the connection references from the Customizations.xml
# use the convert to json from powershell to read the file
# check for the connections and remove the element in the array if it is missing.
[xml]$customization = Get-Content -Path $customizationsFile
$connections = $customization.DocumentElement.SelectNodes("//connectionreference/@connectionreferencelogicalname").Value
$connectionReferences = $customization.DocumentElement.SelectNodes("//connectionreference")

# useful for the pipeline to determine if we made changes
$modified = @()

Get-ChildItem $deploymentFilesFolder -Filter *.json | 
Foreach-Object {
    $content = Get-Content $_.FullName -Raw | ConvertFrom-Json
    $contentResult = Get-Content $_.FullName -Raw | ConvertFrom-Json
    $contentResult.ConnectionReferences = @()

    $changes = 0;
    # remove old references
    foreach ($cr in $content.ConnectionReferences) {
        if ($connections -contains $cr.LogicalName) {
            $contentResult.ConnectionReferences += $cr
        } else {
            Write-Information "removed connection reference $($key)"
            $changes += 1
        }
    }

    # add new references
    $existingConnections = $contentResult.ConnectionReferences.LogicalName
    foreach ($cr in $connectionReferences) {
        if (-Not ($existingConnections -contains $cr.connectionreferencelogicalname)) {
            Write-Information "Added connection reference $($key)"
            $contentResult.ConnectionReferences += New-Object PSObject -Property @{
                LogicalName=$cr.connectionreferencelogicalname
                ConnectionId=''
                ConnectorId=$cr.connectorid
            }
            $changes += 1
        }
    }

    if ($includeEnvironmentVariables) {
        $hashEnvVars1 = @{}
        $hashEnvVars2 = @{}

        foreach ($var in $contentResult.EnvironmentVariables) {
            $hashEnvVars1[$var.SchemaName] = $var
        }

        foreach ($var in $environmentObjects) {
            $hashEnvVars2[$var.SchemaName] = $var
        }

        # added environment variable
        foreach ($key in $hashEnvVars2.Keys) {
            if (-not $hashEnvVars1.ContainsKey($key)) {
                Write-Information "Added environment variable $($key)"
                $changes += 1
            }
        }

        # removed environment variable
        foreach ($key in $hashEnvVars1.Keys) {
            if (-not $hashEnvVars2.ContainsKey($key)) {
                Write-Information "Removed environment variable $($key)"
                $changes += 1
            }
        }

        # use the new environment variables but keep the old configured values
        foreach ($var in $environmentObjects) {
            if ($hashEnvVars1.ContainsKey($var.SchemaName)) {
                if ($hashEnvVars1[$var.SchemaName].Value -ne $var.Value) {
                    $var.Value = $hashEnvVars1[$var.SchemaName].Value
                }
                if (($hashEnvVars1[$var.SchemaName].IsRequired -ne $var.IsRequired) -or ($hashEnvVars1[$var.SchemaName].DefaultValue -ne $var.DefaultValue) -or ($hashEnvVars1[$var.SchemaName].TypeId -ne $var.TypeId)) {
                    Write-Information "Some variable update $($var)"
                    $changes += 1
                }
            }
        }
        $contentResult.EnvironmentVariables = $environmentObjects
    }



    # only write if a connection reference or environment variable was changed (this avoids changed files just because of pretty printing)
    if ($changes -ne 0) {
        $contentResult | ConvertTo-Json -depth 100 | Set-Content $_.FullName
        $modified += $_.Name
        Write-Host "Changed file $_"
    }
}

if ($modified.count -ne 0) {
    Write-Output $modified
}
