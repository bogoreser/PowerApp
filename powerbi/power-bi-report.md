# Power BI report

We provided a baseline Power BI report to show the customer that reports using the new solution will improve their workflow.

Since the files reside on a SharePoint that the Power BI Report has access to, changes to the Excel file will always be up-to-date.
Whenever an update to the quote occurs, the latest changes will be reflected in the report.

There is no need to manually copy the report information into a centralized Excel file, because all the relevant information exists inside the quote.

> Caution: Following things are missing in the POV version of the report and the App:
>
> * A filter to ignore files that are not yet ready for reporting or a filter to not display archived files that are no longer relevant for the report.
> * An app for the FI to enter the data into the fields that used to be in the centralized reporting Excel file.

## Setup of the example report

During the POV phase of the Application, the Power BI report will only be provided as a parameterized Power BI template.
The template file and associated files resided [here](./Report.pbit).

To set up the report:

1. Upload the Folder [DummyData](./DummyData) (that resides with the Power BI Template) into any subfolder you like on the same SharePoint where the Projects are stored.
1. Open the Power BI template
1. Fill in the Parameters:
    > Warning: When entering the parameters, replace every `%20` in the Folder Path with a space.  
    > When entering paths, always end with `/`
    * `SharePointSiteURL` - The URL of the SharePoint. E.g.: `https://siemens.sharepoint.com/teams/SHSProjectquoteNextGen-Dev/`
    * `SharePointSiteProjectPath` - The path where the `Projects`-Folder reside. E.g.: `Shared Documents/Dev/Projectquote/TEST/Storage/Projects/`
    * `Parameter1` - Leave it as it is, i.e. `Sample File`
    * `SampleFileFolder` - The sub-path where the template file resides. E.g.: `Shared Documents/Dev/Projectquote/TEST/Storage/Template/`
    * `SampleFileName` - The name of the template file. I.e. `quote.xlsx`
    * `DummyFileFolder` - The sub-path where you uploaded the `DummyData` folder in Step 1. E.g. `Shared Documents/Dev/Projectquote/TEST/DummyData/`
1. You will be asked how to connect to the SharePoint.
    * Login as a user that has a role with file access to the Quotes in the SharePoint (i.e. FI user).
    * Select the desired authentication method. E.g.: `Microsoft account`
    * Apply these settings to the SharePoint URL. E.g.: `https://siemens.sharepoint.com/teams/SHSProjectquoteNextGen-Dev/`
    * Click `Connect`

## Troubleshooting

If you get an error like this:  
![Import Error](./.attachments/ImportError.png)  
You most likely mistyped or entered a wrong folder/URL.

1. Close the dialog
1. Check the parameters by clicking on "Home > Queries > Transform data > Edit parameters"
    * Sometimes you can't select `Sample File` for Parameter1 anymore. In that case, select any other file for Parameter1 (e.g. `Dim_Calendar`)
    * fix any errors you find
1. Close the dialog
1. Click "Home > Queries > Refresh"
    > Caution: You may NOT click this refresh button:  
    > ![Wrong refresh button](./.attachments/WrongRefresh.png)  
    > Choose this one:  
    > ![Correct refresh button](./.attachments/CorrectRefresh.png)
1. If you had problems selecting `Sample File` for Parameter1
    1. Open "Home > Queries > Transform data > Edit parameters" again
    1. Make sure that you can now select the `Sample File` (or that it was automatically assigned).
        * Caution: Make sure it's `Sample File` and not `Transform Sample File`.
    1. Close the parameters and refresh again.
1. Now you errors should be gone.

If you get an error like this:  
![Missing files error](./.attachments/MissingQuotesError.png)  
You either entered the wrong folder for the quote projects, or you never created a quote project using the App and you need to create one first.

> Information: Old project quotes do not work, because they are lacking the report table.  
> If you want to migrate your old projects, add the "Deal_Analysis-PM40-PM70.xlsx" into your project folder and add the required table with the same columns as described in [Excel and Power BI changes](../docs/required-changes/excel-and-powerbi-changes.md#reporting-table).
