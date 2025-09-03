# Change the owner of an application

Install Power Apps Admin Tools: `Install-Module -Name Microsoft.PowerApps.Administration.PowerShell`

Gather the Application-ID, Environment-ID and User-ID

If you still own an app in the environment, you can get that data if you execute: `Get-AdminPowerApp` in the command line, otherwise use the following process to acquire the Ids.

Get the environment ID from the URL (just open `make.powerapps.com` and navigate to the environment).
Here is an example how the URL looks like if you are on the solution screen:
`https://make.powerapps.com/environments/<environmentId>/solutions/<solutionId>/objects/apps`

Get the application id (using the play button):
e.g. `https://apps.powerapps.com/play/e/<environmentId>/a/<applicationId>?tenantId=<tenantId>&hint=736a5822-caaf-4d20-b3e2-c8bb29284b8b&sourcetime=1738315551293&source=portal`

Get the user id:

Option 1: open Entra Id and open the users and navigate to your user

Option 2: Navigate to `https://mysignins.microsoft.com/security-info` and open the network inspector and search for `https://graph.microsoft.com/v1.0/users/` this result contains the user id in the url.
e.g. `/v1.0/users/<userId>/photo/$value`

To change the owner, execute the following command:
`Set-AdminPowerAppOwner -AppName "<applicationId>" -EnvironmentName "<environmentId>" -AppOwner "<userId>"`

Warning, you can't change the owner back to the service principal.
You would get the following error from the tool: `Object id '710cd651-9ff2-416a-952c-5d1c33b3fa45' cannot be the owner of app because their principal type is 'ServicePrincipal', and it must be 'User'.`
