# Vertical Tables Problem

In Power Apps you usually edit Tables.
Tables can grow indefinitely.

However, sometimes you need to update/write multiple key-value entries.

To handle this, a flow was written, that can update entries using key-value pairs.
The structure is as following:

```json
{
    "table": "MenuTable",
    "keyColumn": "Property",
    "valueColumn": "Value"
    "data": [
        {
            "key": "Project Name:",
            "value": "Project 2"
        },
        {
            "key": "Customer Name:",
            "value": "Max Mustermann"
        },
        {
            "key": "Project ID / Share ID",
            "value": "123"
        }
    ]
}
```

This flow only updates the specified values.
Thus is it wise to only send the data that was changed.
E.g. using filters like this:

```powerfx
UpdateVerticalTable.Run(JSON(
    {
        table: "MenuTable",
        keyColumn: "Property",
        valueColumn: "Value",
        data: ForAll(Filter(colProjectDetail, modified = true), {key: key, value: value})
    }
    , JSONFormat.FlattenValueTables),
    QuoteName
);
```

To keep track of the data that is needed to be sent, store the data like this in a collection and keep the properties in values:

```powerfx
ClearCollect(colProjectDetail, ForAll(Table(ParseJSON(GetGenericTable.Run(QuoteName, "MenuTable").response)), {
    key: Text(Value.'Property'),
    value: Text(Value.'Value'),
    modified: false
}));
UpdateContext({
    varDetailProjectName: LookUp(colProjectDetail, key = "Project Name:"),
    varDetailCustomerName: LookUp(colProjectDetail, key = "Customer Name:"),
    varDetailProjectId: LookUp(colProjectDetail, key = "Project ID / Share ID"),
    varDetailCountry: LookUp(colProjectDetail, key = "Country (ISO-Code):"),
    varDetailProjectInfo: LookUp(colProjectDetail, key = "Gen. Project Info:"),
    varDetailMaintenanceDuration: LookUp(colProjectDetail, key = "duration of Maintenance (years)")
});
```

Finally, you then update the variables like in [Working without premium modules](../general/WorkingWithoutPremiumModules.md).
