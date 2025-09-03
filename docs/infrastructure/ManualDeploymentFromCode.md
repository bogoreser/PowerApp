# Manual Deployment into a Power Platform Environment

## Make sure you have the latest source code of the project

### Option 1: Use the source repository

#### Checkout your branch

Now check out the local branch that you want to deploy (also make sure to pull all the changes on the remote repository).

> **Warning**: If you are making local changes, make sure to stage/commit your changes. 
Otherwise, you are in danger to lose track of your changes because the [pack](#pack-the-source-code-for-deployment) command will create many untracked/new files.

#### Pack the source code for deployment

Since the source code of the Canvas App is extracted (i.e. not in a "*.msapp"-File), we need to pack it and then zip the whole solution:

```shell
.\engineering\scripts\PackMsApp.cmd .\ProjectquotingNextGen\src\ .\Tools\PASopa\PASopa.exe
```

```shell
pac solution pack --zipfile ProjectquotingNextGen.zip --folder .\ProjectquotingNextGen\src\
```

```shell
.\engineering\scripts\UnpackMsApp.cmd .\ProjectquotingNextGen\src\ .\Tools\PASopa\PASopa.exe
```

### Option 2: Clone the repository form another environment

Log in into the environment from where you want to clone your changes (it's the same steps as in [Logging in into environment](#logging-in-into-environment) but with another environment)

Now clone the solution:

```shell
pac solution clone -p Unmanaged --name ProjectquotingNextGen
```

## Logging in into environment

List the environments you have access to:

```shell
pac auth list
```

If you do not have access, log in:

```shell
pac auth create
```

Then select the organizations and environment that you want to deploy to

```shell
pac org list
```

```shell
pac org select -env "ProjectquoteNextGen-DEV"
```


## Upload the solution to the environment

The following command uploads the solution to the environment that you are logged in to.
Adjust the deployment-settings file accordingly:

```shell
pac solution import --path .\ProjectquotingNextGen.zip --publish-changes --settings-file .\engineering\deployment-settings\environment.dev.json
```
