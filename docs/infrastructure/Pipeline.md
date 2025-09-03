# Pipeline

## Setup

### General

You need an Entra Id Application for the deployment pipelines to work.
Create one if you don't have one.

Then create a value library called `PipelineSecrets` in DevOps for the secrets of the EntraId Application client secret.
The library needs the following variables:

- EntraClientSecret - The client secret value that you create for that EntraId Application
- AZURE_DEVOPS_PAT - A [Personal Access Token](https://learn.microsoft.com/en-us/azure/devops/organizations/accounts/use-personal-access-tokens-to-authenticate?view=azure-devops&tabs=Windows) with the permission `Code: Read & Write`.

Our pipeline uses the [Power Platform Build Tools](https://marketplace.visualstudio.com/items?itemName=microsoft-IsvExpTools.PowerPlatform-BuildTools).
Download this extension from the marketplace.
This plugin allows us to export and import the solutions from the Power Platform using the Azure DevOps pipelines.

You also need to update the [pipeline.shared.vars.yaml](../../engineering\YamlPipelines\pipeline.shared.vars.yaml).

Finally, you need to create the pipelines out of the [yaml-pipelines](../../engineering/YamlPipelines/).

When you have set up the test pipeline, add the following variables:

- OnlineUsername - The username for the automatic test user
- OnlinePassword - The password for the automatic test user
- LoginMethod - enter `TOTP` if MFA is required
- SecretKey - The secret key is the PIN of the MFA secret

### Set up a (new) environment

Whenever you set up a new environment, you need to create a new [Power Platform Service Connection](https://learn.microsoft.com/en-us/power-platform/alm/devops-build-tools) in Azure DevOps.

Navigate to the Project Settings and create a new Power Platform Service Connection.
You can find the server URL in the [Power Platform Admin Center](https://admin.powerplatform.microsoft.com/environments) of that environment (just make sure to prefix the URL with `https://`).
The Tenant Id and Application Id/Secret are from the Entra Id Application.
Enable "Grant access permission to all pipelines".

Then create a new file in the directory `engineering\YamlPipelines\environments` following the naming schema `environment.<environmentname>.vars.yaml`.
Fill in the settings accordingly (see the example files for reference).
Create a DeploymentSettingsFile, for a description on how to acquire the variables for the `DeploymentSettingsFile` see [Connection references & environment variables](#connection-references--environment-variables).

Add the `<environmentname>` to the `Environment`-Values in the [commit](../../engineering/YamlPipelines/commit-pipeline.yml) and [publish](../../engineering/YamlPipelines/publish-pipeline.yml) pipeline.

Follow the steps as described in [Power Apps Setup](PowerAppsSetup.md).

#### Optional: Add your (new) environment to the Test Pipeline

If you want your environment also in the Test Pipeline, you need to gather your AppIds for every App and create an `AppIds.<environmentname>.json` file in the `engineering\environment-appids` folder.
The `AppIds.[...].json` files follow a specific pattern e.g.:

```json
{
  "test_lowcodetest_2d572_DocumentUri": "b5c61113-c91a-4ade-af51-69ac4650c7db",
  "test_testapp2_b418d_DocumentUri": "ba943fc5-4a2b-4914-9084-43603da90d6f"
}
```

The property name is found in the source code in the `[...].meta.xml` file in Canvas App folder. e.g. `<ProjectName>\<SourceCodeFolderName>\CanvasApps\test_testapp2_b418d.meta.xml`. In it you find a XML-Property called `DocumentUri` e.g. `<DocumentUri>/CanvasApps/test_testapp2_b418d_DocumentUri.msapp</DocumentUri>`. Add that name without the `/CanvasApp/` and without the `.msapp`.
To acquire the AppId value read [this guide](../development/general/Environment-Variables.md#obtain-the-application-id).

Then you need to add the `<environmentname>` to the `Environment`-Values in the [Test pipeline definition](../../engineering/YamlPipelines/run-automated-tests-pipeline.yml).
The Test Pipeline only triggers automatically after each publish for one environment, i.e. the environment set in the `default` value.
Change it if you so desire.

## Connection references & environment variables

A flow requires a "connection" to work.
When a Power app is exported and imported into a different environment, the connection information is "lost".

However, these connections will be repaired if a config file is provided on "how to restore" these connections.
These files reside in `engineering/deployment-settings`.

There are 2 instances when you need to update/add these files:

1. Whenever you create a new environment (that is under the supervision of the CI/CD pipeline), you need to create a new deployment settings file (don't forget to follow [Setup a (new) environment](#set-up-a-new-environment) as well).
1. Whenever you add a new connection reference/environment variable to the project, you need to update all the existing deployment settings files and fill in a connection for the new connection reference. See [Update deployment settings file](#update-deployment-settings-file) to understand how to update these files.

### Create deployment settings file

On initial project setup, you need to create a deployment settings file.

The most recent information on how to acquire the deployment settings is found [here](https://learn.microsoft.com/en-us/power-platform/alm/conn-ref-env-variables-build-tools).

The most easy setup is to install the [Visual Studio Code plugin](https://marketplace.visualstudio.com/items?itemName=microsoft-IsvExpTools.powerplatform-vscode) and use the PowerShell inside Visual Studio Code.

Then navigate to the Solution folder (=`SolutionName`) and execute the following command (replace the variable `SourceDirectoryName`):

```ps
../engineering/scripts/PackMsApp.cmd <SourceDirectoryName> ../Tools/PASopa/PASopa.exe
pac solution create-settings --solution-folder ./. --settings-file ../engineering/deployment-settings/TemplateDeploymentSettings.json
../engineering/scripts/UnpackMsApp.cmd <SourceDirectoryName> ../Tools/PASopa/PASopa.exe
```

Now follow the steps to [Update deployment settings file](#update-deployment-settings-file).

#### (Optional): Manually download the solution

If due to some unknown reasons, you first need to download the solution, use the following commands

- `pac auth create`
- `pac auth list`
- `pac auth select --index <Index>`
- `pac org list`
- `pac org select -env <OrganizationName>`
- `pac env list`
- `pac env select --environment <Environment Name>`
- `pac solution list`
- `pac solution clone --name TestSolutionLowCode`

### Update deployment settings file

The Pipeline automatically removed and adds new Environment-Variables and ConnectionReferences.
You just need to add the ConnectionId when these files changed.

To obtain these values follow [this guide](../development/general/Environment-Variables.md#obtain-connection-ids).
If required, you can create a new connection otherwise open the desired connection (see [Create Connection](PowerAppsSetup.md#create-connection) for more information).

Then paste that value into the ConnectionId-Field of the correct ConnectionReference in the Deployment Settings-File of that environment.
Repeat with the following environments.

> Something to note, even though the environment variable `test_DefaultTable` has a `DefaultValue`, you also need to set the `Value` property.
> Otherwise the deployment fails.

### Example Deployment Settings file

This is how a deployment settings file looks like:

```json
{
  "EnvironmentVariables": [
    {
      "SchemaName": "test_DefaultTable",
      "Value": "table.xlsx",
      "DefaultValue": "table.xlsx",
      "Name": {
        "Default": "DefaultTable",
        "ByLcid": {
          "1033": "DefaultTable"
        }
      },
      "TypeId": 100000000,
      "Description": {
        "Default": "The filename of the table",
        "ByLcid": {
          "1033": "The filename of the table"
        }
      },
      "IsRequired": false
    },
    {
      "SchemaName": "test_BaseDir",
      "Value": "",
      "Name": {
        "Default": "BaseDir",
        "ByLcid": {
          "1033": "BaseDir"
        }
      },
      "TypeId": 100000000,
      "IsRequired": false
    },
    {
      "SchemaName": "test_Sharepoint",
      "Value": "",
      "Name": {
        "Default": "Sharepoint",
        "ByLcid": {
          "1033": "Sharepoint"
        }
      },
      "TypeId": 100000004,
      "IsRequired": false
    }
  ],
  "ConnectionReferences": [
    {
      "LogicalName": "test_shareddataflows_b3417",
      "ConnectionId": "",
      "ConnectorId": "/providers/Microsoft.PowerApps/apis/shared_dataflows"
    },
    {
      "LogicalName": "test_sharedexcelonlinebusiness_ede6f",
      "ConnectionId": "",
      "ConnectorId": "/providers/Microsoft.PowerApps/apis/shared_excelonlinebusiness"
    },
    {
      "LogicalName": "test_sharedsharepointonline_bddd2",
      "ConnectionId": "",
      "ConnectorId": "/providers/Microsoft.PowerApps/apis/shared_sharepointonline"
    }
  ]
}
```
