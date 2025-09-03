# Setup

If you don't have an Entra Application called "ProjectquoteNextGenACS", yet, create that by following these guides 
([pipeline setup](Pipeline.md#setup), [valid environment](PowerAppsSetup.md#prerequisites)).

## Create your Personal Development Environment

To create an environment in Power Apps, follow these steps:

1. Navigate to the [Power Platform admin center](https://admin.powerplatform.microsoft.com/home).
2. Click on `Manage`.
3. Click on `Environments`.
4. Click on `NEW`.
    - Set the name and region of your environment.
    - Select the type `Developer`.
    - Optionally, provide a purpose for the environment.
    - Click `Next`.
    - Select the Currency.
    - Finally, click the `Save` button.

Note: It may take a few minutes to create the environment.

Once created, you can find the environment under Environments in the Power Platform admin center and in Power Apps.

![Environments](../.attachments/EnviromentsInPowerApps.png)

## Create an Application User for your Environment  

1. In the Power Platform Admin Center, click on the `Environments` tab and select the environment you just created.
2. Select on the `Access` field the `S2S apps` link.
3. Click `New app user` to open an off-canvas menu.
4. In the off-canvas menu, click the `Add an app` button.
5. Search for the entra application that you created in Setup (in our case "ProjectquoteNextGenACS") and add it.
6. Select the business unit named of your organization (in our case "org87776d40d").
7. Create the user app by clicking the `Add` button.
8. After creating the app user, select it again to open the off-canvas menu.
9. Click the edit icon under `Security roles`.
10. Select the `Service Deleter` and `Service Writer` roles.
11. Save your changes.

## Create Application ID/Secret

1. Navigate to [Azure](https://portal.azure.com/#home).
2. Go to `App registrations`.
3. Search for the entra application that you created in Setup (in our case "ProjectquoteNextGenACS") and select it.
4. Ask a developer with the necessary permissions to make you an owner
   of the application in Power Apps.

    ![Environments](../.attachments/AddOwnerToApplication.png)

5. Expand `Manage` and select `Certificates & secrets`.
6. Create a new client secret and store it somewhere secure.

## Set Up the Pipelines

Whenever you set up a new environment, you need to create a new
[Power Platform Service Connection](https://learn.microsoft.com/en-us/power-platform/alm/devops-build-tools)
in Azure DevOps.

1. Navigate to the `Project Settings`
2. Under Pipelines select `Service connections`.
3. Create a new Power Platform Service Connection.
    - You can find the `Server URL` in the
      [Power Platform Admin Center](https://admin.powerplatform.microsoft.com/environments)
      of that environment (just make sure to prefix the URL with `https://YOUR_ENVIROMENT_URL`).
4. Enter the Tenant Id and Application Id/Secret.
5. Enable `Grant access permission to all pipelines`.
6. Create your Service Connection.

7. Create a new file in the directory `engineering\YamlPipelines\environments` following the naming schema
   `environment.<environmentname>.vars.yaml`.
8. Fill in the settings accordingly.

    ```yaml
        variables:
          - name: ServiceConnection
            value: `YOUR_SERVICE_CONNECTION`
          - name: EnvironmentUrl
            value: `YOUR_ENVIRONMENT_URL`
    ```

9. Create a Deployment Settings file, following the naming schema `environment.<environmentname>-<YOUR_NAME>.json`.
10. Copy the content from `TemplateDeploymentSettings.json` and paste it into your new file.
11. Scroll down to the `ConnectionReferences` section. Here, you need to manually fill in the `ConnectionId`:
    - (a) Navigate to [Power Apps](https://make.powerapps.com/).
    - (b) Navigate to the Connections by click on "More ..." in the left side panel.
    - (c) Select the `Connections` option.
    - (d) Click on `New connections`.
    - (e) Search for the connections listed in `TemplateDeploymentSettings.json`
      under `ConnectorId` after `apis/`.

    For Example:

    ```json
    {
        ...
        "ConnectorId":  "/providers/Microsoft.PowerApps/apis/shared_excelonlinebusiness"
        ...
    }
    ```

    -> Search for: `shared_excelonlinebusiness`

    - (f) After adding these connections, click the three dots for each connection and select `Share`.
    - (g) Share your connections with entra application that you created in Setup (in our case "ProjectquoteNextGenACS") and set the permission to `Can use`.
    - (h) Save the permission, then click on the three dots again and select `Details`.
    - (i) The ConnectionID is located in the URL, right before the last subdirectory. Save this ID in your json file.

12. Also fill in the empty variables (i.e. those with value `null` or `""`) use [this guide](../development/general/Environment-Variables.md) in order to enter the correct values.
13. After adding the ConnectionIds, commit your json file to the repository.
14. Insert the `<environmentname>` to the `Environment` values in the [commit](../../engineering/YamlPipelines/commit-pipeline.yml)
    and [publish](../../engineering/YamlPipelines/publish-pipeline.yml) pipeline files.
15. Finally, run the `publish` pipeline.
