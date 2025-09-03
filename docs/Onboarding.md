# Onboarding

Onboarding of new team members should include the following.

## SHS-Account

- AD005 SHS account

## Software

- Visual Studio 2022 or Visual Studio Code
- [.NET Core 6+ SDK](https://www.microsoft.com/net/download/core)

### Extensions (Visual Studio)

- [Visual Studio Extension: Code Maid](https://marketplace.visualstudio.com/items?itemName=SteveCadwallader.CodeMaid)

- [Visual Studio Extension: Prettier](https://marketplace.visualstudio.com/items?itemName=MadsKristensen.JavaScriptPrettier)

### Extensions (Visual Studio Code)

- [Visual Studio Code Extension: Prettier](https://marketplace.visualstudio.com/items?itemName=esbenp.prettier-vscode)

## Passwords and Secrets

**Never commit password, secret, credentials or connection strings to the repository!**
All secrets should be in Azure Key Vault so it is mostly enough to have access to the dev environment in Azure.

## Create your environments

See [How to Setup your environments in power apps?](./infrastructure/Setup.md)
