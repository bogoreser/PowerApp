# Test Role Group Restrictions in SharePoint Document Library

In order to ensure that the required restrictions are correctly implemented in the SharePoint Document Library, which serves as the storage backend for the Quoting app, we have to test in manually. This document describes how this testing is done.

## Preparation

First, the role groups for the restrictions must be known and the permissions on the document library have to be in place. Additionally, we need to know how the restrictions are implemented with the role groups in place.

The role Groups for the DEV Environment are:

- RA005_GrpFun_G_GG10054289
- ACS-Quoting-DEV Owners (Owner of the SharePoint site, admin fallback)

All members in these two groups should be able to have Full Control in the document library, while other users should not have permission to access any part of the storage and should receive an *access denied* error. This applies both when navigating within SharePoint in the browser and when using a direct link to a restricted file or folder within this hierarchy.

The SharePoint storage is located:

[Dev Storage](https://siemens.sharepoint.com/teams/ACS-Quoting-DEV/DEV_STORAGE/)

There are already restrictions implemented and only following groups have access to all documents in this point and down deeper in the hierarchy.

![Current Permissions](../.attachments/DevStoragePermissions.png)

To do some testing, we must manipulate the permissions by changing the membership in one or both groups. The first group is a internal group in SharePoint in the site [ACS-Quoting-DEV](https://siemens.sharepoint.com/teams/ACS-Quoting-DEV). To manipulate the members here, go to [Advanced Permission Settings](https://siemens.sharepoint.com/teams/ACS-Quoting-DEV/_layouts/15/user.aspx) and change the members of the owner group. For the other group, you will need to manipulate the group membership in [Microsoft Entra ID Admin Center for this group](https://entra.microsoft.com/#view/Microsoft_AAD_IAM/GroupDetailsMenuBlade/~/Members/groupId/8a267549-3fd4-4521-9b0a-954e99b87424/menuId/).

> To change the members of these groups you will have to be owner! And if you use your own user, removing it from the owner group in SharePoint also removes your administrative privileges and the ability to bring you back in!

## Testing

To test the access, you need to add or remove the user you are using for testing into one or both of the groups mentioned previously. Only when your test user is member in one of both groups you should be able to access the document library and its contents. Therefore, use any available users in the environment except your own!

### Access Denied

Ensure that your test user is not a member of either group (SharePoint Site Owner or AAD group RA005_GrpFun_G_GG10054289).

When you try to access [Dev Storage](https://siemens.sharepoint.com/teams/ACS-Quoting-DEV/DEV_STORAGE/) you should receive an *access denied message*. Even if you have direct access to a document link, access should still be denied.

![SharePoint Access Denied](../.attachments/SharePointAccessDenied.png)

### Access granted

In this case, your test user must be a member of at least one of these groups, and then you should be able to access the storage and all folders and files within.

![SharePoint Access Granted](../.attachments/SharePointAccessGranted.png)
