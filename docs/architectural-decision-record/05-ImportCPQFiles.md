# ADR: Import Excel File from CPQ System

* Status: Accepted

Technical Story: Upload Excel File from CPQ to SharePoint.

## Context and Problem Statement

The customer wants to import a CSV file from CPQ directly into SharePoint via Power App. The CSV data should be shown in a
table and be editable for the user. However, we couldn't access CPQ as we lacked the API details necessary to establish a
direct connection between our Power Apps application and the CPQ System. Despite many efforts, it was not feasible to
establish this API connection in the given timeframe in POV.

As an alternative, we thought about implementing a import functionality and letting the user manually upload
the CSV file into the SharePoint via Power Apps. Later, we found the file was actually an Excel file (.xls).

Reading the data from the Excel file was performed using TypeScript and executed through the Excel Online (Business)
connector in Power Automate. ([ReadUploadedExcel.osts](../../engineering/scripts/ExcelScripts/ReadUploadedExcel.osts))

However, there is a limitation with the Excel Online (Business) connector when performing actions within the Excel file.
It supports files in Microsoft Excel Open XML Spreadsheet (*.xlsx) and Microsoft Excel Binary Workbook (*.xlxb) formats. (Here is the [link to the documentation](https://learn.microsoft.com/en-us/connectors/excelonlinebusiness/)).
Consequently, the .xls file needs to be converted to either .xlsx or .xlsb.

After a intensive research indicated that there is no free option available to use a converter from XLS to
XLSX in Power Automate.

## Decision Outcome

We decided to implement the import functionality. Since the actual product will eventually connect to CPQ, we
decided in the POV that the user will manually convert the Excel file into .xlsx and then upload it via Power
Apps to SharePoint.
