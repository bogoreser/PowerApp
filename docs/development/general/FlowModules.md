# Flow Modules

Some Modules behave weird, this documentation is on their behavior.

## SharePoint

### SharePoint - General Information

To get the tableId/listId enter `_spPageContextInfo.listId` in the Javascript Console of the Webbrowser when you have opened the SharePoint.

### SharePoint - List folder

The file path requires "/Shared Documents" as a prefix (or "%252fShared%2bDocuments" to be precise).

Folder delimiter wants an "urlencoded query string".
Let me visualize this: "%252ftest%2btext" =urldecode=> "%2ftest+text" =decode url query string=> "/test text"

This is difficult to replicate in Power Automate's scripting engine as there is no function to create a url-query-parameter-key-name. However tests showed that a simple query string also works (i.e. "/" doesn't have to be encoded twice (=%252f) but a simple encoding works as well (="%2F")). This is due to the fact, that a "/" will not be decoded twice.

Thus you can use this function to encode your file-path: `uriComponent(replace(concat('/Shared Documents', parameters('RootFolder (test_RootFolder)')), ' ', '+'))`.

### SharePoint - Create new folder

The file MAY NOT CONTAIN "/Shared Documents/" in its path.
You need to select the List or Library parameter (i.e. "table" id) manually.

This function works with regular folder-path delimiters (unlike [List folder](#sharepoint---list-folder)).

### SharePoint - Copy folder

The file path requires "/Shared Documents" as a prefix.

You can not rename the folder while copying ([Link](https://ideas.powerautomate.com/d365community/idea/f143fa15-3d9a-4163-b2f8-498f481f694b)).

### SharePoint - Get files

The file path requires "/Shared Documents" as a prefix.

You can not rename the file name while copying.
If you need to do this, use the "Create file" module.

### SharePoint - Create file

The file path requires "/Shared Documents" as a prefix.

## Excel

### Bug - Filepath resolve bug

Excel sometimes has bugs with file paths and environment variables.

If you create a file path using `concat` using only "static" information like from environment variables, the Excel module editor fails because it can't find the file and doesn't let you save.
In cases like these, you can avoid this bug by adding a "Compose" module, that returns an empty string and add it to the file path.

e.g.:
`concat(parameters('RootFolder (test_RootFolder)'), '/Template/quote.xlsx')`
=>
`concat(parameters('RootFolder (test_RootFolder)'), '/Template/', outputs('Compose'), 'quote.xlsx')`

Now you can work with dynamic file paths as well.

### Excel online (Business) - List rows present in a table

The file MAY NOT CONTAIN "/Shared Documents" in its path.

This module requires the `driveId` NOT the `listId`.

WARNING! This module is affected by the [Filepath resolve bug](#bug---filepath-resolve-bug).

### Excel online (Business) - Run script from SharePoint Library

The file MAY NOT CONTAIN "/Shared Documents" in its path.
e.g. `concat(parameters('RootFolder (test_RootFolder)'), '/Projects/', triggerBody()['text'], '/quote.xlsx')')`

This module requires the `driveId` NOT the `listId`.
This module requires the SharePoint-File-Id for the script, NOT the filepath (see [How to get the file id](Environment-Variables.md#obtain-the-fileid-of-a-sharepoint-file)).

WARNING! This module is also affected by the [Filepath resolve bug](#bug---filepath-resolve-bug).
