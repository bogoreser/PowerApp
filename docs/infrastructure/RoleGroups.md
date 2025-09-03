# Role Management in Quoting App

## Overview

The Quoting App implements role-based access control to manage permissions effectively. This ensures users have appropriate access levels based on their responsibilities.

## Access Levels

Three primary role groups have been established:

- **BID**: Standard users with basic app access and data visibility
- **TSS**: Intermediate access level
- **FI**: Full access to all app features and infrastructure

## Environment Management

### Current Setup

- DEV environment (Siemens tenant)
- TEST environment (SHS tenant)

The current groups in DEV are:

- **BID**: RA005_GrpFun_G_GG10054285
- **TSS**: RA005_GrpFun_G_GG10054286
- **FI**: RA005_GrpFun_G_GG10054289

The groups can be managed via the Entra ID Admin Center and only by named Owners of the AAD groups. These Owners should be informed as soon as they are in this responsibility. The Entra ID Admin Center is available [here](https://entra.microsoft.com/). There you select *All Groups -> All Groups* and then search for *RA005_GrpFun_G_GG1005428*. These are all the groups for DEV. Then you click on a group and as an Owner you can edit the memberships of each group.

![Edit groups in Entra ID Admin Center](../.attachments/EntraIdGroupAdmin.png)

![Manage Group Members](../.attachments/EntraIdAdminCenterManageMembers.png)

> Important hint: The sync within (A)AD can take some time, so not all changes are effective in real-time. It can take up to 30 minutes for your changes to be fully live!

The current groups in TEST are:
MADiS Path: SHS DI D&A => Applications => Power Platform => Project Quote => PreProd [MADiS (Managed Active Directoy System)](https://madis.healthcare.siemens.com/Default.aspx)

- **BID**: => BID --> AD005\SH102_MADiS_160989_G
- **TSS**: => TSS --> AD005\SH102_MADiS_160990_G
- **FI**:  => FI --> AD005\SH102_MADiS_160991_G

In the final implementation there will be another set of groups for the production environment, where only with onboarding and HR related changes the role assignments will be done.

### Group Management

- Non-production environments: Self-service group membership management via MADiS in SHS and MyIT in Siemens
- Production environment: One-time group assignment during onboarding

### Role Implementation

Role differentiation will be implemented through visual indicators (e.g., app background colors) for each access level. Detailed permission sets will be defined in future iterations.

## SharePoint Access Limitation

In the SharePoint, which is the storage layer for all Excel files, there is a rigid access limitation in place. There only FI and administrative roles and users will have direct access on file level. All other roles will have to use the Quoting Power App to edit or view the quotes (or Power BI to see all relevant information).

### DEV Environment (Siemens Tenant)

The Sharepoint storage backend in the DEV Env is located at:

[Dev Storage](https://siemens.sharepoint.com/teams/ACS-Quoting-DEV/DEV_STORAGE/)

The permissions are restricted to the Site Owners of the site in SharePoint and also the FI role group (RA005_GrpFun_G_GG10054289)

### TEST Environment (Healthineers Tenant)

The Sharepoint storage backend in the TEST Env is located at:

[Test Storage](https://healthineers.sharepoint.com/sites/SHS-DA-quotingNextGen/TEST_STORAGE)

The permissions are restricted to the Site Owners of the site in SharePoint and also the SHS FI role group (AD005\SH102_MADiS_160991_G)

For every part will be a more detailed documentation in the ongoing project, which will be linked here as it is created.

*Note: This structure is designed for the PoV (Proof of Value) phase and will evolve based on project requirements.*
