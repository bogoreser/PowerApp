# Manual Deployment in the SHS Environment

In order to deploy in the SHS environment, it must first be ensured that the user has the necessary permissions.
When a user has been added to the SHS tenant, they do not have all the required permissions out of the box.
The user can apply for these permissions themselves.

To do this, the prerequisite is that the user can access

- [GAMA Portal](https://gama.healthcare.siemens.com/webCenterGAMA/auth/pages/dashboard/dashboard.jsf)
    > **Hint**: Make sure ZScaler is on when you try to enter the GAMA Portal.
- the target environment in the SHS where the deployment will take place.
   > **Note**: You must also be a member of the "ProjectNextGenDeveloper" group, as this group has the necessary "Solution publishing" permissions to import into the environment. Andreas Drahiem (andreas.draheim@siemens.com) or Ayman Machi (ayman.machi@siemens.com) can add you to this group.

You can access both with your SHS email address.

## Get License and access to Power Automate Flows

To view, create, or modify Power Automate flows, licenses must first be requested. External users do not have
licenses in the SHS. This can be requested through GAMA Portal. The following steps should help in requesting licenses in GAMA:

1. Go to [GAMA Portal](https://gama.healthcare.siemens.com/webCenterGAMA/auth/pages/dashboard/dashboard.jsf).
2. Select `Manage Privileges`.
3. Search for `Microsoft Office 365 Power Apps and Flow License` and add it.
4. Search for `Microsoft Power Apps - Automate Gateway Access` and add it.
5. Continue completing request by selecting `Next`.
   - You can leave the default options.
6. Before you confirm the request, you will be asked to input the reason for request. Please, fill this field out with `Required for developing "Quote Projectquote Next Gen` and click on `Save`.

> **Note**: The `Microsoft Office 365 Power Apps and Flow License` license will be instantly approved, the `Microsoft Power Apps - Automate Gateway Access` will be approved by the SHS Power Apps Admin. The synchronization may take a few hours.

## Manual Deployment Process

### Export Solution

1. In Power Apps go to the source environment from which you want to deploy the solution.
2. Select the solution, right-click, and choose `Export Solution`. Alternatively, you can use the `Export Solution` option in the top menu.
3. An off-canvas window will open where you should click on `Publish`.
4. After all changes are published, click on `Next`.
5. Choose the current version and select "Export as `Unmanaged`"
6. Finally, click on the `Export` button.
7. Once the export is completed, you can download the .zip file from Power Apps.

### Archive Releases

After the successful export from the source environment, the .zip file should be archived. This zip file serves as a checkpoint that can be rolled back to at any time. A folder named [SHS Test Deployment History](https://siemens.sharepoint.com/teams/SHSProjectquoteNextGen-Dev/Shared%20Documents/Forms/AllItems.aspx?FolderCTID=0x012000C46E93D229FB4C4BAAD79E52F3BA522C&id=%2Fteams%2FSHSProjectquoteNextGen%2DDev%2FShared%20Documents%2FDev%2FProjectquote%2FSHS%20Test%20Deployment%20History) has been created in the dev SharePoint for this purpose.

> **Note**: The naming schema ProjectQuotNxtGen-[Date of the Deployment].zip should be applied here.

### Import Solution

1. In Power Apps open your target environment (i.e. SHS Environment), navigate to the "Solutions"-Section and select `Import Solution`.
2. An off-canvas window will open where you upload the .zip file you just downloaded and then click on `Next`.
3. Information regarding your solution will be displayed. Cou can simply click on `Next`.
4. You will be shown the required connection references. These services use your credentials to sign into apps and create
   connections. A green check means you're ready to proceed. If all references have a green checkmark, you can click on `Next`.
5. Then, all the required environment variables that need to be entered, will be displayed. You can find the values for the SHS-Environment in the following files:

   | Environment Names          | File Names                                                                           |
   |----------------------------|--------------------------------------------------------------------------------------|
   | SHS_DEV_DI_DS_Quoting_Test | [environment.test.json](../../engineering/deployment-settings/environment.test.json) |

   > Note: If you update a solution, the previous values might be filled out, but due to a bug, the import button is disabled. In that case reenter all the required fields which should enable the import button again..

6. Once you have filled in all the required fields, click on `Import`, and the solution will be imported.

### After Deployment

1. **Check Flows**
   - Check if any flows are turned off.
     - Open the solution.
     - Click on the objects "Cloud flows".
     - In the "Status" column, you can see whether it is turned on or off.
   - If the flows are off, turn them back on.

2. **Flow Verification in the App**
   - Access the app and refresh every flow to validate that their connection is still valid.
     - Open the Apps.
     - Click on the three dots on the left side bar.
     - Select "Power Automate".
     - Click the refresh button for each flow.
       - If an error occurs while refreshing, remove the flow and add it back again.

3. **Sharing the App**
   - Verify if the app has been shared with these groups:
     - **BID**: `SH102_MADiS_160989_G`
     - **TSS**: `SH102_MADiS_160990_G`
     - **FI**: `SH102_MADiS_160991_G`
   - If not, share the app with them

4. **Share Flows with Developer Group**
   - Ensure that every flow is shared with the group "SH102_MADiS_161890_G", where all developers are included.
   - This allows all developers to see which flows are available.
