# Working without premium modules

Since the customer wants to work without premium modules, we need some workarounds.

## Respond to Power App or flow instead of HTTP - Response

### Parsing Large Json Result

Response has a nice Json-Schema for returning its data types.
The Respond to a Power App or flow can only return strings.
Therefore you need to convert the result within the Power App.

To save collections with type information you need to give type conversion information to each property.
e.g.:
```powerfx
ClearCollect(colProjects, ForAll(Table(ParseJSON(GetQuoteRows.Run(QuoteName).result)),
{
    odataetag: Text(Value.'@odata.etag'),
    ItemInternalId: Text(Value.ItemInternalId)
}))
```

To speed up the process, use this Regular Expression within Visual Studio Code's search & replace to convert each property to a string/text/etc.

Search: `"([A-Za-z0-9\-+()&%_@.,; /\\"]*)": ?".*?"(,)?\n`
Replace: `'$1': Text(Value.'$1')$2\n`

Search: `"([A-Za-z0-9\-+()&%_@.,; /\\"]*)": ?[0-9.e]*?(,)?\n`
Replace: `'$1': Number(Value.'$1')$2\n`

Search: `"([A-Za-z0-9\-+()&%_@.,; /\\"]*)": ?[(true)(false)]*?(,)?\n`
Replace: `'$1': Boolean(Value.'$1')$2\n`

This even works with complex json like this:

```json
{
    "@odata.etag": "",
    "Spalte1": 123,
    "portfolio elements-\nTOP-VIEW\n; no warranty": "",
    "Article-no_incl Region": "",
    "codes / codes manual": "",
    "Software & key": true,
    "for % split": "",
    "SW + Code (Typescript)": ""
}
```

If you just work with string variables, use this regexp to speed things up:

Search: `"([A-Za-z0-9\-+()&%_@.,; /\\"]*)":.*?(,)?\n`
Replace: `'$1': Text(Value.'$1')$2\n`
