# Table content protection

## Sharing

To avoid leaking sensitive data, a workflow should only return the data that the user should be able to see.
Therefore, flows should only be shared with the user group that is allowed to see them.

## The Least data principle

Some tables are accessed by multiple user groups but not every user group requires every data.
In cases like these, create a flows for every user group and only return the necessary data.

## Sensitive data property

Power Automate modules have a "sensitive data" property.
This avoids logging the input/output:
![Secret input / Secret output](../.attachments/SecureInputOutput.png)

Set these properties for every flow that works with sensitive data.

## Use allow lists for general purpose flows

Sometimes flows can be used in a general purpose situation (e.g. a flow returns a table without sensible data).
These general purpose flows need to be limited to certain tables avoid data leakage.
This is done by using an allow/deny list.
There is an environment variable called `TableRules` that has rules like this:

```json
[
    {
        "table": "ExampleTable1",
        "allowInGenericFlow": true,
        "filter": {
            "bid": {
                "active": true,
                "deny": [
                    "FI only column",
                    "TSS and FI column"
                ]
            },
            "tss": {
                "active": true,
                "deny": [
                    "FI only column"
                ]
            }
        }
    },
    {
        "table": "PriceBookTable",
        "allowInGenericFlow": false
    }
]
```

If a table exists in this list, it checks the flag `allowInGenericFlow`.
If it is `false`, the generic table flows must exit early and may not return data.
For those tables, create a new specialized flow (see [Sharing](#sharing)).

If it is `true`, it checks the filters.
Depending on the permissions (those are validated by the backend), one of those filters apply.
