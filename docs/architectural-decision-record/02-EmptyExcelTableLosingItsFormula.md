# ADR: Excel Tables losing its formula if last row is deleted

* Status: accepted

Technical story: Screen for editing Quoting-Line-Items in an existing Quote

## Context and Problem Statement

Our Excel files contain formulas that are neither implemented nor sent through our Power App.
The Power Automate modules don't support implementing or writing formulas, so we need another way to preserve the formulas.

Whenever we delete the last row of table, all formula information are lost.
Therefore, we need to avoid deleting the last row.
Otherwise, we can't create new items that have the formula anymore.

There are multiple options.

* Option 1, Either you only clear the last item (instead of deleting it)
* Option 2, you keep an empty item as a backup.

Using the approach of having a backup is preferred because

* If the user intends to override columns that contain formula, we still retain the formula at least in one row to fix the table using a Excel Script (if required).
* It's quick and easy to implement
* If the customer wants a different behavior, we can quickly change it because it just needs adjusting in one spot.

There are two ways of retaining an empty row using Option 2.

* Option 2a, Skip one line while sending the data from the Power Application flow (this is easy to implement because there is a Skip Line option)
* Option 2b, Filter the empty line in the front-end.

## Decision outcome

We decided to use the approach of keeping an empty line instead of implementing a logic to clear the last row (Option 2) and out of that, we decided on Option 2b, because that way don't have to implement another flow.
