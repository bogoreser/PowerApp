# ADR: Permission Storage

* Status: accepted

Product Backlog Item 481: Implementierung der Zugriffsberechtigung auf eine Quote

## Context and Problem Statement

We require permission management for BID users.
BID users are not always permitted to access all quotes, instead, only a limited selection of quotes is visible to them.

We need to find a data format to store this permission information in a way that's usable in Power Platform and manageable for the administrator.

We also want to avoid Premium Connectors because of costs and lastly, we must avoid Dataverse, because internal policies forbid the usage of it.

### SharePoint Lists

The permission could be stored in a SharePoint list, and reference data could be in (multiple) table(s).

Advantages:

* SharePoint not only allows referencing users but also Entra groups.
* SharePoint allows multiple entries in one column (useful for permissions) which are then wrapped as lists when accessed in Power Automate.
* Allows rules for data validation

Disadvantages:

* The Column "Title" is always required as a column in SharePoint Lists.
* Reference Data (Region, Zone, Country) needs to be stored in a relational database structure, otherwise input in SharePoint is difficult.
  ![Wrong configured reference results in duplicate entries in autocomplete](../.attachments/WronglyConfiguredReferceData.png)
* Joining the reference data into one table is not simple (but possible).

### Excel file

Advantages:

* Already contains zone and region information in the 'for-dropdown' worksheet (could also be moved to another sheet).

Disadvantages:

* Has no autocomplete for emails.
* Has no native support for Entra Id groups.
* Storing files in the SharePoint requires file-system access for the user configuring the list (and thus a higher risk of data leak if the permission is wrongly configured).

### Entra Groups

Advantages:

* Existing groups could potentially be reused.

Disadvantages:

* If groups are created for each region/zone, each group must be registered in the Power Platform.
* It requires significant upfront effort to create all the groups, regions, and countries.
  * Also requires creating new groups when new regions/zones/countries are added.
* Some Entra Id connections need admin permissions to be used in the Power Automate flow.

## Decision outcome

We are using SharePoint Lists because it supports Entra groups and has good support in Power Automate for multi value entries.
