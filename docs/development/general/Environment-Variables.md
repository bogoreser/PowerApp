# Environment Variables

The environment variables that you need for a common project with SharePoint are:

- SharePoint Environment variable
- driveId
- listId
- fileId

## Set SharePoint Environment variable

The SharePoint environment variable is very easy to set, since it is supported by the type `Data source`. Just select the correct SharePoint and you are done.

## Obtain the siteId and listId of SharePoint

You can open a SharePoint with a web browser, open the developer console and print those values:

- `_spPageContextInfo.siteId`
- `_spPageContextInfo.listId`

## Obtain the driveId of a SharePoint List

To get the driveId for the SharePoint list, open the [GraphExplorer](https://developer.microsoft.com/en-us/graph/graph-explorer) from Microsoft.

Use the following URL and make sure to replace the variables:

`GET` `https://graph.microsoft.com/v1.0/sites/{siteId}/lists/{listId}?$expand=drive`

You need to give GraphExplorer the required permission, click on your profile picture and add the following consents:

- `Sites.Read.All`

## Obtain the fileId of a SharePoint file

To get the fileId of a SharePoint file, open the [GraphExplorer](https://developer.microsoft.com/en-us/graph/graph-explorer) from Microsoft.

Use the following URL and make sure to replace the variables (the file path is without "/Shared Documents"):

`GET` `https://graph.microsoft.com/v1.0/sites/{siteId}/drive/root:/{filepath}`

You need to give GraphExplorer the required permission, click on your profile picture and add the following consents:

- `Sites.Read.All`

## Obtain the ID of a SharePoint list

Open the SharePoint site where you created the list and add this suffix to the URL:  (`/_layouts/15/viewlsts.aspx?view=14`) e.g. `https://siemens.sharepoint.com/teams/SHSProjectquoteNextGen-Dev/_layouts/15/viewlsts.aspx?view=14`.

Then select the list from which you want the ID and open the settings.
Then copy the ID after the `List` query parameter inside the URL:
`https://siemens.sharepoint.com/teams/SHSProjectquoteNextGen-Dev/_layouts/15/listedit.aspx?List=<ListId>`
e.g. `https://siemens.sharepoint.com/teams/SHSProjectquoteNextGen-Dev/_layouts/15/listedit.aspx?List=ad68c7b7-231e-4e21-b2a8-fc55e110d2fc`

## Use an environment variable

To use an environment variable, include both the display name and the unique name in the parameters.

E.g.:

`concat(parameters('EnvBasePath (testpubt_EnvBasePath)'), triggerBody()['text_2'])`

![Environment variable settings](../.attachments/EnvironmentVariableSettings.png)

## Obtain the Application ID

To get the App ID (for running Tests automatically), navigate to the Apps in the Power Platform solution.
Then click on share and copy the share link.

It should look similar to this: `https://apps.powerapps.com/play/e/<EnvironmentId>/a/<AppId>?tenantId=<TenantId>&hint=<...>&sourcetime=<...>`.

The GUID after the `/a/` segment is the AppId that you are looking for.

## Obtain Connection Ids

In Power Apps navigate to the environment that needs adjusting and open the "Connections" (you might need to click on "More"):

![Connections](../.attachments/ConnectionsNavigationItem.png)

Then extract the ID from the URL. The schema is one of the following:

`https://make.powerapps.com/environments/<EnvironmentId>/connections/shared_excelonlinebusiness/<ConnectionId>/details?[...]`

And the ID should look something like this:

- `0167444d37794b4f9a720d092280be2e`
- `shared-excelonlinebu-6ae55d53-baa0-4c25-9b27-02a75a3b9c95`
