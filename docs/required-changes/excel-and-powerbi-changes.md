# Excel and Power BI report changes

In this document, we describe what changes need to be made to the Excel file for it to be used with the Power Apps software.
This document contains three sections.
Information that has already been communicated to the customer, a section that still needs to be communicated to the customer, and general information how the Excel file needs to be structured.

## General

### Turn data into valid tables for Power Automate

Every data source where Power Automate read/write data from, needs to be formatted as an Excel table with a heading.

To turn the data into a valid table for Power Automate to use, you need to perform the following steps:

1. All auto filters need to be removed first. Click "Data - Sort & Filter - Filter"  
![Remove Filter in Excel](./.attachments/RemoveFilter.png)
1. Create a table from existing data.
    * If the table is having a header, select the header and the data and insert a table by clicking "Insert - Tables - Table" and check "My table has headers".
    * If the table does not have a header, but you can easily insert one above it, do so. Then select the new header and the data, and check "My table has headers" when inserting a table.
    * If the table does not have a header, and inserting one is not easy because it is in row 1 and used in a calculation, then select only the data and create a table without checking the checkbox. Excel will shift all the cells down one line and create a header for you.
      * This is especially useful when creating tables in the sheet "for drop-downs" e.g. "AY1:AY19" or "BD1:BD43" because this also adjusts named ranges etc.
1. Remove line breaks from table headers
1. Remove spaces at the end of a table header if they are to be read/written by Power Automate.

### Use Excel Checkboxes instead of ActiveX Checkboxes

New Excel versions support Checkboxes without requiring an ActiveX component (and thus an Excel file containing macros).

We suggest replacing them using Excel native checkboxes:  
![Excel Checkboxes](./.attachments/ExcelCheckbox.png)

### Excel with Macros

We realized that there is a workaround to use Excel files containing macros with Power Apps and Power Automate.
Some limitations still exist. See [Changes for Excel with Macros](#changes-for-excel-with-macros).

## History of communicated changes

n/a

## Pending changes

### Changes for Excel with Macros

If the customer decides to use Excel files containing macros with Power Apps and Power Automate, there are still some changes that need to be made.

If the Excel file with macros is used, the following changes are required for the POV:

1. The price book should not be cleared after every save action.
1. The worksheets, where we need to write data, needs to be unprotected, such as the "Project" and "Menu"-Sheets.
1. The options need to use the non-macro way of toggling the values.
    * In the POV we only need a toggle for the global option-enable (see "OptionToggle" in [Turn the following ranges to tables](#turn-the-following-ranges-to-tables))
    * If there is still a need to toggle individual options, the Visual Basic Checkboxes need to be replaced using Excel Checkboxes or true/false dropdowns. We suggest Excel Checkboxes. (Though this will not be implemented in the POV)

### Remove line breaks/multi line-titles in Table-Headers

This information is relevant for every new Excel table:
An Excel table header may only consist of one line.
Every Excel table header that has multiple lines, needs to be trimmed to one line.  
e.g. `Preisbuch!M1` ![Converting a Multi-line column header to a single line header](./.attachments/MultiLineHeader.png)

> Warning: If that header is referenced (e.g. through the `MATCH`/`VERGLEICH`-Function), the lookup name needs to have the trimmed name as well.  
e.g. `Project!B24`: ![alt text](./.attachments/MultiRowColumnAppearingAsSingleLine.png)
>
> Warning: Sometimes multi-line items visually appear to be in one line but actually contain line breaks (the cell `Project!B24` would be an example for that).

Some examples are:

* individual CRP (prio 1)
* group CRP (prio 2)
* Codes - manual
* Material Pricing group
* choose CM / discount

> Warning: This is not an exhaustive list.

### Turn the following ranges to tables

1. Worksheet "Menu"  
Range B1-D16  
new table called "MenuTable"  
Column headers: "Property", "Value", "Abbrev."
    * Add a row with the Property "Currency"
        * Make the Cell of `Project!FL15` reference, this newly created field.
1. Worksheet "for drop-downs"  
Range B1-H252  
new table called "MetaCountry"  
Column headers "Country", "Country Code", "Spalte1", "CLUSTER", "ZONE", "REGION", "thirCluster D-party-pricing"
1. Worksheet "for drop-downs"  
Range K1:L16  
new table called "MetaRegionSpecificCodeGroup"  
Column headers: "product", "included in pricing"
    * Careful, the header "product" may not end with spaces (" ") as it is currently the case.
1. Worksheet "for drop-downs"  
Range Z1:Z12  
new table called "CodeManualDropDown"  
Column headers: "Code-Manual-DropDown"
1. Worksheet "for drop-downs"  
Range AY1:AY20  
new table called "PortfolioElementsDropDown"  
Column headers: "Portfolio-Elements"
1. Worksheet "for drop-downs"  
Range BD1:BD44  
new table called "PortfolioElementsProjectDropDown"  
Column headers: "Portfolio-Elements-Project"
1. Worksheet "for drop-downs"  
Range DU1:DW2  
new table called "ItemGroups"  
Column headers: "GUID", "ItemGroup", "Order"
1. Worksheet "for drop-downs"  
Range EA1:EB6
new table called "PortfolioElementsSuffixTable"  
Column headers: "Portfolio-Elements-Suffix", "Suffix-For-Third-Party"
    * In this table, all suffixes that the portfolio elements are allowed to have are included. If the user wants to add or update new or existing suffixes, this can only be through this table. If the value in "Suffix-For-Third-Party" is 1, the suffix will be used for the portfolio elements "Third Party Product" and "Third Party RIS" as well as to regular portfolio elements. If it is 0, it will be only used for regular portfolio elements. If further exceptions for these elements need to be defined, they can be managed through this column.  
    Currently, the table has the following suffixes: "EQ SW", "EQ HW", "EQ PS", "EQ general", and "CS":

      | Portfolio-Elements-Suffix | Suffix-For-Third-Party |
      |---------------------------|------------------------|
      | EQ SW                     | 1                      |
      | EQ HW                     | 1                      |
      | EQ PS                     | 1                      |
      | EQ general                | 1                      |
      | CS                        | 0                      |

1. Worksheet "Project"  
Range C20:C21  
new table called "MetaRegionSpecificMaterialPricingGroup"  
Column headers: "e-health Material-gruppe"
1. Worksheet "Project"  
Range FH17:FI24  
new table called "OptionsTable"  
Column headers: "GUID", "Options"  
    * Add a unique number for lines FH18:FH24 (e.g. 1, 2, ..., 7)
1. Worksheet "Project"  
Range FC17:FD24  
new table called "PortfolioElementTable"  
Column headers: "Portfolio Element Nr.", "Portfolio Element Name"
1. Worksheet "Project"  
Range FI14:FJ15  
new table called "OptionToggle"  
Column headers: "Property", "State"
1. Worksheet "Project"  
Range B26:GT27  
new table called "Projekttabelle"  
Column headers: "Material Pricing group", "Article-no_incl Region", ... , "Manufactoring Costs Level Group (w.o. other BL)"
    * Reduce the line count to 1, Power Automate will insert new rows when more data is added.
    * Rename an unused column header (e.g. FT26) to "GUID"
    * Rename an unused column header (e.g. FV26) to "ItemGroup"
    * Rename an unused column header (e.g. FX26) to "IsItemGroup"
    * Rename an unused column header (e.g. GE26) to "ItemGroupOrder" enter the formula: `=LET(calculation, XLOOKUP([@ItemGroup], ItemGroups[GUID], ItemGroups[Order]), IF(ISERROR(calculation), "", calculation))`
    * Rename an unused column header (e.g. GJ26) to "CPQNr"
    * Rename an unused column header (e.g. GK26) to "CPQRev"
    * Rename an unused column header (e.g. FA26) to "Order"
      * Since we introduced a column that may be used for sorting, when opening the Excel file, all formulas inside the Project-Table may not regular references and need to be converted to structured references e.g. `Article-no_incl Region` in C27 uses `Project!FE27` this needs to change to `=[@[Art.-No.]]`. Otherwise, formulas might be wrong after sorting.
    * Adjust the formula from FI
      * From: `=IF(ISERROR(VLOOKUP($C27,PB_item_pricing,FI$3,FALSE)),"-",VLOOKUP($C27,PB_item_pricing,FI$3,FALSE))`
      * To: `=IF([@IsItemGroup], LET(calc, XLOOKUP([@ItemGroup], ItemGroups[GUID], ItemGroups[ItemGroup]), IF(ISERROR(calc), "", calc)), LET(calc, VLOOKUP([@[Article-no_incl Region]],PB_item_pricing,FI$3,FALSE), IF(ISERROR(calc), "-", calc)))`
1. Worksheet "Preisbuch"  
Range A1:M1431  
new table called "PriceBookTable"  
Column headers: "Article No.", "Part Description", "Base Price €", "Price Code", "Manufactoring Costs Level Group", "Manufactoring Costs Level HQ", "Business Line", "Material Pricing group (Name)", "Current Base Price Currency", "Product Code", "pre combined CODE", "combined CODE", "Material Pricing group"
    * We were told, that the actual price book ranges might vary. Adjust the rows/columns accordingly. We selected all the columns before the first black bars and all the rows including the regional individual pricing entries.
    * Warning: You need to remove the line breaks in the price book columns AND in each field referencing it by name (e.g. Project!B24, Project!FI2, Project!BH24, Project!FB2).
1. Worksheet "Preisbuch"  
Range W4:AY257  
new table called "PriceBookCountryDiscounts"  
Column headers: "SAP Materialgruppe:", "Materialgroup in SAP:", "Country Code", "Column2", "Column3", "IH", ..., "J7"
1. Worksheet "Summary"
Range Q1-R4
new table called "SummaryPropertyTable",
Column headers: "Summary Property" and "GUID"
     * Note: Set the values in the "GUID" column so that the first row is "1", the second row is "2", the third row is "3".
     * Note: The values for the dropdowns are hardcoded in Power Apps and can only be modified in Development Mode.
1. Worksheet "Summary"
Range Q9-V46 (You can remove the empty column.)
new table called "Summary",
Column headers: "Summary Categories", "Attribute", "Country", "3rd party local", "HQ" and "World"
1. Worksheet "Menu"
Range B24-C31
new table called "TimestampTable",
Column headers: "Tables", "Timestamp"
     * Column "Tables" Values: "Projekttabelle", "OptionsTable", "PortfolioElementTable", "OptionToggle", "ItemGroups", "SummaryPropertyTable", MenuTable

### Reporting Table

For the Power BI Report to work, we need the same data basis.
(We added an example Power BI report that resides in the folder `/powerbi`.)

Since the legacy way of reporting the data is to copy either the table "with option" or the table "without option" into another file, the legacy report works on a consistent data structure.
For the new report to work, we need one table that contains the report of either the table "with option" or the table "without option" depending on whether the option flag is toggled on/off.
There are multiple ways to implement this, the suggestion we give is the easiest to construct, but there are multiple ways.

1. Create a new table with the width/height of the table "with options" (so that all data can fit).
    * Select the Summary with options (PG13:QE250) and copy it.
    * Paste it at QK13
    * Click on "Insert - Tables - Table", select "My table has headers".
    * Select "Table Design - Properties" and call the table "ReportingPM4070" (because that is the name that we reference in our provided Power BI report).
1. Enter a formula that references the cells of the active table
    * Go to cell QK15 and enter: `=IF(dropdown_option_recheck=0,OC15,PG15)`
    * Apply the formula all the way down to QK250 by dragging the cell all the way down  
    ![Apply the cell formula to the whole column](./.attachments/ReportDragFormulaToBottom.png)
    * Select the whole column (QK15:QK250) again if it was deselected  
    * Apply the formula to all columns by dragging the cell all the way to column  
    ![Apply the formula to the whole table](./.attachments/ReportDragFormulaToEndOfTable.png)
    * Validate that the cell RI250 has the formula: `=IF(dropdown_option_recheck=0,PA250,QE250)`
1. Apply the same formatting as in the regular table (e.g. percentage etc.)
    * Select the column QQ and click "Home - Number" and select `Long Date`.
    * Select the columns RB:RH and click "Home - Number - Number Format" in the Custom formatting apply `€ #,##0.00`
    * Select the column RI and click "Home - Number - Percentage" with 0 decimal places.
    * If you can't find the location to apply Number Format in Excel, it is here:  
    ![Apply the formatting](./.attachments/ApplyFormating.png)
1. Rename the columns to match the names in "Deal_Analysis-PM40-PM70"
    * Rename "Spalte1 (Project ID)" to "Opp-ID"
1. Add the following columns.
    * PRF
      * Format: Short Date
    * KPPY
    * years
    * \# of departments
    * Standard Pricing PQ
      * Format: Custom: `_-* #,##0 €_-;-* #,##0 €_-;_-* "-"?? €_-;_-@_-`
    * Standard Pricing Tool
      * Format: Custom: `_-* #,##0 €_-;-* #,##0 €_-;_-* "-"?? €_-;_-@_-`
    * Reason for deviation
    * Expected Order Date M/Y
      * Format: Custom: `MMM JJ`
      * This field needs to be renamed in the Power BI report because it initially contained a new line symbol (see [Rename column that used to have line breaks in Power BI report](#rename-column-that-used-to-have-line-breaks-in-power-bi-report))
    * Expected Revenue Date M/Y
      * Format: Custom: `MMM JJ`
      * This field needs to be renamed in the Power BI report because it initially contained a new line symbol (see [Rename column that used to have line breaks in Power BI report](#rename-column-that-used-to-have-line-breaks-in-power-bi-report))
    * deal status
    * deal type
    * sales category
    * comment

### Rename columns that used to have line breaks in Power BI reports

Since the previous reporting table used columns with line breaks in them, we need to rename them back for the old reports to work.
Use a function like this to rename those columns back: `= Table.RenameColumns(#"Changed Type",{{"Expected Order Date M/Y", "Expected Order Date" & Character.FromNumber(10) & "M/Y"}, {"Expected Revenue Date M/Y", "Expected Revenue Date"& Character.FromNumber(10) &"M/Y"}})`

### GWL, Sales Margin and Service margin

[Product Backlog Item 644: Projekt Detail Ansicht](https://dev.azure.com/SHS-DI-DS-Quoting/Projectquote%20Next%20Gen/_workitems/edit/644)
To manage the GWL, Sales Margin and Service margin we need to adjust the menu tab in the excel to persist the values there. Also, we need to link the cells form the country tab `N7`, `S6` and `U14` to the menu tab to `Menu!C17` until `Menu!C19`
specially

| Name in column      | country tab cell | Formula                             |
| ------------------- | ---------------- | ----------------------------------- |
| Service Margin in % | N7               | =IF(Menu!C17 <> 0, Menu!C17/100, 0) |
| Warranty (GWL)      | U14              | =IF(Menu!C18 <> 0, Menu!C18/100, 0) |
| Sales Margin (VSP)  | S6               | =IF(Menu!C19 <> 0, Menu!C19/100, 0) |

## Known Future changes

* Insert fields for state of quote e.g. PM40/PM70.
