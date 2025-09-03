# ADR: How to connect the Excel file

* Status: accepted

Technical story: Screen for editing Quoting-Line-Items in an existing Quote

## Context and Problem Statement

We have a problem when writing those quote line items.
We can't directly access the Excel sheet by connecting the front-end low-code app to the Excel file, because it contains sensitive data that may not leak.

Therefore, we don't directly access the quoting in our front-end app, instead we use our application flows.
These flows are run by a special user (configured through the run-only user setting in the Power Automate flow) to ensure that only this user requires access to the SharePoint file.

When using Power Automate Flows our application faces the following problem:
There is a limited amount of requests that a user can make.
Therefore, we aim to reduce these calls while simultaneously trying to maintain a good runtime efficiency.

There are multiple options:

* You could create an Excel script that writes all the quote line data in one rush.
* You could use Power Applications update, delete, and add modules.

The advantage of executing a SharePoint Excel script is that it only requires one call per save action.
The disadvantage of it: it takes like 20 seconds to execute it on the big Excel file (We tested why it is so slow, and it even takes 10 seconds to just execute an empty script without any code) then it takes 10 additional seconds to write all the data.

The disadvantage of using the line editing modules is that it only modifies one line so it has to be run in loops and therefore takes a lot of calls if the quote has many lines (you can run multiple loops in parallel though to improve the runtime).
But if you write a lot of data (i.e. above the parallel flow threshold) it can be quite slow.

The advantage is, you can run loops in parallel and if you write only a few lines it is quicker (7 seconds vs 35 seconds on 5 i/o-operations).

## Decision outcome

We implemented a flow using the line edit modules that have one switch case that either adds, deletes, or modifies the row that runs in parallel.
Because saving this way is quicker, and we don't know how often we have to save the quote yet.
It could be the case that we have to save quite often to read the calculated fields by the Excel.
If we have to save often, the waiting times are a concern.
So we decided to use the approach of using the Power Applications update, delete, and add modules.

If we need to lower the module execution count, the Excel script can easily be rewritten in a way that it can work as a drop-in replacement.

## Open questions

We need to determine in practice how many write access you need to see if we run into the limitations.
