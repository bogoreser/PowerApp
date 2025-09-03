# Define variables
param (
    [string]$clientId,
    [string]$clientSecret,
    [string]$tenantId,
    [string]$environmentUrl,
    [string]$solutionName
)

try {
    Install-Module -Name MSAL.PS -Force -Scope CurrentUser -AllowClobber
} catch {
    Write-Host "Failed to install MSAL.PS"
    Exit 1
}

Write-Host "Modules installed successfully."

Write-Host "Acquiring access token..."

function Get-AccessToken {
    param (
        [string]$tenantId,
        [string]$clientId,
        [string]$clientSecret
    )

    try {
        $authority = "https://login.microsoftonline.com/$tenantId"
        $scope = "$environmentUrl/.default"

        # Convert clientSecret to SecureString
        $secureClientSecret = ConvertTo-SecureString $clientSecret -AsPlainText -Force

        $params = @{
            ClientId     = $clientId
            ClientSecret = $secureClientSecret
            TenantId     = $tenantId
            Authority    = $authority
            Scope        = $scope
        }

        $tokenResponse = Get-MsalToken @params
        return $tokenResponse.AccessToken
    } catch {
        Write-Host "##vso[task.logissue type=error] An error occurred while obtaining the access token: $_"
        throw $_
    }
}

$accessToken = Get-AccessToken -tenantId $tenantId -clientId $clientId -clientSecret $clientSecret

Write-Host "Access token acquired."

$exitCode = 0
try {
    Write-Host "Fetching connected connection references..."
    $connectionrefFetch = @"
<fetch>
    <entity name='connectionreference' >
        <attribute name='connectionreferenceid' />
        <attribute name='connectionid' />
        <filter>
            <condition attribute='connectionid' operator='not-null' />
        </filter>
        <link-entity name='solutioncomponent' from='objectid' to='connectionreferenceid' >
            <link-entity name='solution' from='solutionid' to='solutionid' >
                <filter>
                    <condition attribute='uniquename' operator='eq' value='$solutionName' />
                </filter>
            </link-entity>
        </link-entity>
    </entity>
</fetch>
"@
    $connectionRefUri = "$($environmentUrl)/api/data/v9.1/connectionreferences?fetchXml=" + [System.Web.HttpUtility]::UrlEncode($connectionrefFetch)
    
    $connectionRefsResponse = Invoke-RestMethod -Method Get -Uri $connectionRefUri -Headers @{
        "Authorization" = "Bearer $accessToken"
        "Content-Type" = "application/json"
    }

    $connectionsrefs = $connectionRefsResponse.value

    if ($connectionsrefs.Count -eq 0) {
        Write-Host "##vso[task.logissue type=warning]No Connection References that are connected in the solution '$solutionName'"
        Write-Output "No Connection References that are connected in the solution '$solutionName'"
        exit 0
    }

    $existingconnectionreferences = (ConvertTo-Json ($connectionsrefs | Select-Object -Property connectionreferenceid, connectionid)) -replace "`n|`r",""
    Write-Host "##vso[task.setvariable variable=CONNECTION_REFS]$existingconnectionreferences"
    Write-Host "Connection References:$existingconnectionreferences"

    Write-Host "Fetching flows..."
    $fetchFlows = @"
<fetch>
    <entity name='workflow'>
        <attribute name='category'/>
        <attribute name='name'/>
        <attribute name='statecode'/>
        <attribute name='workflowid'/>
        <filter>
            <condition attribute='category' operator='eq' value='5'/>
        </filter>
        <link-entity name='solutioncomponent' from='objectid' to='workflowid'>
            <link-entity name='solution' from='solutionid' to='solutionid'>
                <filter>
                    <condition attribute='uniquename' operator='eq' value='$solutionName'/>
                </filter>
            </link-entity>
        </link-entity>
    </entity>
</fetch>
"@
    $flowsUri = "$($environmentUrl)/api/data/v9.1/workflows?fetchXml=" + [System.Web.HttpUtility]::UrlEncode($fetchFlows)
    
    $flowsResponse = Invoke-RestMethod -Method Get -Uri $flowsUri -Headers @{
        "Authorization" = "Bearer $accessToken"
        "Content-Type" = "application/json"
    }

    $flows = $flowsResponse.value

    if ($flows.Count -eq 0) {
        Write-Host "##vso[task.logissue type=error] No Flows found in '$solutionName'."
        Write-Output "No Flows found in '$solutionName'"
        exit 0
    }

    foreach ($flow in $flows) {
        Write-Host "Checking Flow: '$($flow.name)' with statecode $($flow.statecode)"

        if ($flow.statecode -eq 0) { # 0 usually means Draft in CRM
            Write-Host "Flow to activate: $($flow.name)"

            $updatePayload = @{
                "statecode" = 1 # 1 Usually means Activated
                "statuscode" = 2 # 2 Usually means Active
            }

             Write-Host "Flow ID: '$($flow.workflowid)'"

            $activateUri = "$($environmentUrl)/api/data/v9.1/workflows($($flow.workflowid))"

            try {
                $activateResponse = Invoke-RestMethod -Method Patch -Uri $activateUri -Headers @{
                    "Authorization" = "Bearer $accessToken"
                    "Content-Type" = "application/json"
                } -Body ($updatePayload | ConvertTo-Json)

                Write-Host "Successful activated Flow: $($flow.name)"
            } catch {
                Write-Host "##vso[task.logissue type=error] An error occurred while activating the flow '$($flow.name)': $_"
                $exitCode = 1
            }
        } else {
            if($flow.statecode -eq 1) { # 1 usually means Activated in CRM
                Write-Host "- Flow '$($flow.name)' is already active."
            }
            else{
                Write-Host "##vso[task.logissue type=warning] Flow '$($flow.name)' is not in Draft state. Skipping activation."
            }
        }
    }
} catch {
    Write-Host "##vso[task.logissue type=error] An error occurred: $_"
    $exitCode = 1
}

exit $exitCode
