# Environment Setup

## Prerequisites

### Create Entra Id Application Registry

Use the guide of [Microsoft](https://learn.microsoft.com/en-us/power-apps/developer/data-platform/walkthrough-register-app-azure-active-directory) or ask the system administrator to set up an app registration.
Also create a client secret and write down the ClientId for the setup of the [Pipeline](Pipeline.md#general).

The Application needs the following permissions:

To be used in the DevOps Pipeline:

- Azure DevOps
  - user_impersonation
- Dynamics CRM
  - user_impersonation
- Microsoft Graph
  - User.Read
- PowerApps Runtime Service
  - user_impersonation

### Add Entra Application to the Environment

Open the [Power Platform Admin Center](https://admin.powerplatform.microsoft.com/environments) and navigate to the settings of the environment.
Open "Users + permissions - Application users"
Add a "New app user", look for your App and insert it into the correct Business unit, lastly add the following security roles:

- Service Deleter
- Service Writer

### Create Connection

If you create a connection, make sure to share it with the Entra Id Application with the permission `Can use` (the Entra Id Application is used to create the application, therefore it needs access to it).

Don't forget to add this to the [Deployment Settings File](Pipeline.md#update-deployment-settings-file).

## Share the Application

After the solution has been deployed, you need to share the application with the users / user groups to work.

Be careful when sharing an application to a group if you yourself are part of that group (see [System Administrator losing sharing access](KnownProblems.md#system-administrator-losing-sharing-access) for more information).
