# Setup SharePoint

To ensure very limited access to the location of the files for the new Quoting Power App, we have assigned a highly restrictive permission structure to the data store, which is a document library in SharePoint.
Likewise, to limit the scope of BID users to countries, zones, and regions, we use lists hosted in SharePoint, for configuration.

The details of how the configuration is done and what it accomplishes will be explained here.

## Create a new SharePoint Site

Depending on the tenant the process is different, but easy in both cases. I will only go through the Siemens process in detail. For SHS we always need a SHS colleague, who will do similar steps in their MyM365 App in Microsoft Teams.

For Siemens create a new Site Collection following this manual: [Siemens Manual New Site Collection](https://manuals.siemens.com/useit/manual/sharepoint/en/how-to-create-a-sharepoint-online-site)

For Siemens Healthineers you can follow this manual: [Siemens Healthineers My365 Teams App: New Site Request](https://healthcare.service-now.com/serviceport?id=kb_article&sys_id=4ae5a6513bd91e947523062a85e45af6)

## Create a new Document Library

Follow [New Document Library](https://manuals.siemens.com/useit/manual/sharepoint/en/how-to-create-a-document-library), this should also work in SHS as it is using SharePoint functionality.

## Change Permissions in new created DocLib

Open SharePoint on your (new) site, open the corresponding "Document Library" and got to "Library Settings":

![Library Settings](../.attachments/LibrarySettings.png)    ![More Library Settings](../.attachments/MoreLibrarySettings.png)   ![Permission Settings](../.attachments/LibraryPersmissions.png)

In the Permission Settings dialog, you first need to stop inheritance in this document library, otherwise any changes will be overwritten by the permissions active in the hierarchy above. And you have to confirm this decision!

![Stop Inheritance](../.attachments/StopInheritPermissions.png) ![Confirm Break Inheritance](../.attachments/ConfirmStopInheritance.png)

Then you have to remove all groups except the site owners. The site owners serve as an administrative fallback, and you should select these users carefully , as they will always have *Full Control* over this document library.

![Only Keep Owner](../.attachments/OnlyKeepOwner.png)   ![Confirm Removal of Groups](../.attachments/ConfirmRemovalofGroups.png)

Next, add the corresponding FI User Groups with *Full Control* permission set.

![Grant Permission](../.attachments/GrantNewPermission.png)

![Select Siemens FI Group](../.attachments/SelectSiemensFiGroup.png)

![Select SHS FI Group](../.attachments/SelectSHS_FiGroup.png)

With these steps only the Site Owners and all FI people can access the document library. Next, you need to add the functional user running the Power Automate Flows to grant them access to the documents in the library. This user should also have Full Control permissions, as they need to be able to make changes to all objects in the document library.

## Manage permissions with Lists on SharePoint

In SharePoint click on "+" (= Create), and create a new "List".  
![Add a new List in SharePoint](../.attachments/AddNewList.png)

When the pop-up "How you like to start?" appears, select "Excel" in the "Import from" section to create the list.  
Then upload the file [Permission Reference Data](../../files/permissions/Permission%20Reference%20Data.xlsx), select the Table "Region", click Next, give it the name "Region Reference Data" and when asked where to "Create in", select your SharePoint.  
Do the same with the same Excel, table with "Zone" and give it the name "Zone Reference Data" and do likewise for "Country" with the name "Country Reference Data".
> **Note**: SharePoint has the option to choose already uploaded files, in that case you don't have to upload the same file multiple times.

If you can't find your lists after import, refer to [Add list to navigation panel](#add-list-to-navigation-panel).

Now we need to repair two columns across two imported tables.
You might have seen a column named "Zone ID2" or "Region2".
This is due to the fact, that SharePoint does not allow to import items as type `Lookup`.

* Open up the list "Zone Reference Data" and create a column called "Region" of Type `Lookup` with "Region Reference Data" as list for the source and select the column "Title".
* Now enter the grid edit mode:
  ![Grid edit mode](../.attachments/EnterGridEdit.png)
* Then recreate the content of "Region2" in "Region" by selecting the reference:
  ![Manually recreating the column content](../.attachments/CloneColumnContent.png)
* After that, remove the "Region2" column by clicking on its header, navigating to Column Settings, and selecting Edit.
Then, at the bottom of the off-canvas pane, click Delete.
* Now do the same for the list "Country Reference Data" and create a column called "Zone ID" of Type `Lookup` with "Zone Reference Data" as list for the source and select the column "Title".

Next, create a new List for permission configuration.
Create a list called "Region-Permissions" and add the following columns:

* User
  * Type: Person
  * ✅ Allow selection of Groups
* Region
  * Type: Lookup
  * Select a list as a source: "Region Reference Data"
  * Select a column from the list above: "Title"
  * Allow multiple selections: Yes
* Zone
  * Type: Lookup
  * Select a list as a source: "Zone Reference Data"
  * Select a column from the list above: "Title"
  * Allow multiple selections: Yes
* Country
  * Type: Lookup
  * Select a list as a source: "Country Reference Data"
  * Select a column from the list above: "Title"
  * Allow multiple selections: Yes

Now you can add users or groups to regions/zones/countries. If your SharePoint is set up to display an optional Title column, you can ignore it, otherwise you have to fill in any value.
Enabling a user to a region, will allow him to see every Project in that region.
You can also fill multiple columns e.g. Zone: ZO_CWE and Country Australia.

TSS and FI Users are automatically enables for every Region, Zone and Country.

### Add list to navigation panel

If you lost the URL you can get it again by opening this subdomain `_layouts/15/viewlsts.aspx` on your SharePoint URL e.g. `https://siemens.sharepoint.com/teams/ACS-Quoting-DEV/_layouts/15/viewlsts.aspx` and search for the items of type `List`.

If you want to add the list in the SharePoint navigation sidebar, you can manually add it.
Select the URL of the list e.g. `https://siemens.sharepoint.com/teams/ACS-Quoting-DEV/Lists/Permission%20Reference%20Data/AllItems.aspx?env=WebViewList&npsAction=createList` and copy the section after the `sharepoint.com` URL and up to (including) the `AllItems.aspx` section e.g. `/teams/ACS-Quoting-DEV/Lists/Permission%20Reference%20Data/AllItems.aspx`.
Now insert that URL as a new sidebar link like shown in the images:  
![Add navigation bar link](../.attachments/AddToSharePointNavBar.png)
