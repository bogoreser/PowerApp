# Known Problems

## Deleting an application user

If you try to delete an application user from the environment, but you receive the error: "Failed to delete app user: Error code: 0x80040227. The object you tried to delete is associated with another object and cannot be deleted. Deleting records from Owner (ObjectTypeCode: 7) for Id(s) : 9a378e87-0ae2-ef11-8eea-7c1e5260bb6b Exception : Cascade Delete failed due to cascade restrict relation", you need to move all the records to another user.

As an administrator, open the Environment Settings - Business Units and select the business unit of that user.
Select the "Users" tab and change the filter to "Disabled Users". Click the three dots and select "Reassign records".
Move all the records to another user (e.g. "Me").

Now you should be able to delete the user.

## System Administrator losing sharing access

There is a bug within Power Platform that if you are the system administrator of an environment you usually have the rights the edit the app.
However, as soon as the app is shared with a group (that you yourself are part in) and its access rights are just "Use", your edit and sharing rights are revoked (lowed from "System Administrator" to "User").
So whenever you share the app to groups, make sure you are still a co-owner, before you add any groups that you are part of.

If you, by accident revoked your rights share the application (because you added yourself as a basic user), you can still change the owner of the app using the command line (see [Change the owner of an application](ChangeApplicationOwner.md)).
