# How the Excel Works

## Region-Specific Article Numbers

In the worksheet `Project`, the Article number can be entered with and without a regional code by the user.
We assume that the CPQ returns the Article Numbers without the Regional Code Prefix. 

Through the use of lookups into the Worksheet `Preisbuch`, the region-specific prices are used.

However, there are some prerequisites for this to apply:

- The Excel checks if the Article has in its column `Code Combined`, a value that is marked as being relevant for regional prices. These values are those that are marked with "yes" in `for drop-downs!K:L`.
    > By default, it is only the product code "SW".
- Then it checks if the `Material Pricing Group` is relevant for regional pricing. For that, it compares it with the value in `Project!B20`.
    > By default it is only the Material pricing group "IL".

If the Article has both a relevant `Combined Code` and a relevant `Material Pricing Group`, it checks if a region-specific price exists.

To know which cluster is relevant, the "for drop downs" worksheet checks columns B:E to see which cluster is relevant for the country.
> You can find the currently selected country by looking into the "Menu" worksheet at "Country (ISO-Code):".

We implemented a flow, called "PriceBook_GetPriceBook" that already checks and replaces the article numbers before sending it to the client.
That way, the front-end client does not know that there are different prices and codes.

## Discount

A Quote-Line-Item can only have a discount if the article has a `Price Type` of "BP" (i.e. Base Price).
The Item counts as "BP" if `Projekttabelle[@Product-Code]` is "DL local" or `PriceBookTable[@Price Code]` is "BP".
The `Projekttabelle[@Product-Code]` is either the `Projekttabelle[@codes - manual]`, if it exists in the `for drop-downs!Z:Z`, or a lookup into the `PriceBookTable[@Product Code]`.
> Hint, since the Code manual contains the same values as the lookup, we can always use the `Projekttabelle[@codes - manual]`.

The Discount is also dependent on the discount type that is applied to the Quote-Line-Item.
There is a column called `choose CM / discount` at the Excel-Column `Project!GI`, it can either have the value "Discount", "Country Margin" or be empty (both "Country Margin" and an empty value behave the same).

Now values that are required for multiple lookup begin.

First calculate the value called `PQ_product_code_true`.
This is a string concatenation of `PriceBookTable[@Product Code]` and a lookup of `PriceBookTable[@combined CODE]` into `for drop-downs!AB:AC` where you take the second column as result.

Then calculate the value called `PQ_product_code_true correct ServWar margin`.
`PQ_product_code_true correct ServWar margin` is either `PQ_product_code_true correct ServWar margin` or "ServWar" if `Projekttabelle[@Codes-manual]` is "ServWar".
Keep these values in mind for later use.

Now both discounts create a table in the `Country`-Sheet.
This table contains all `PQ_product_code_true correct ServWar margin` values matched with `for drop-downs:AJ:AP` and the GWL & Discount columns (those values are explained later).
WARNING, The `material group` column is only looking between rows `17-130` (i.e. values in the area "DISCOUNTABLE ITEMS"). This might be due to the fact that this area only has Material group entries (and thus could be intentional).
TODO: Maybe Recommend the customer to apply this tag to every row, so that a flow could filter on this.
BUG: The Excel formula in `Country!D` does not use the named region. This might be an oversight.
QUESTION: What is this good for? My Gut feeling says maybe this has additional information if entries are truly discount-able.

> SEVERE-BUG: The Table is build using `PQ_product_code_true correct ServWar margin` but both later lookups (i.e. for "Discount" and Country Margin", it searches for the values of `PQ_product_code_true correct`, i.e. the wrong index)

### Diverging Discount paths

Now the paths diverge between both discount options:

#### Discount path - "Discount"

If the discount type is of "Discount", then reevaluate the `Projekttabelle[@Price Code]` by checking if `Projekttabelle[@Product-Code]` occurs in the area of for `drop-downs!AK:AP` and has a "discount" value, then NO discount is calculated otherwise keep the value of `Projekttabelle[@Price Code]`.
TODO: Ask customer if this is a bug that no discount is applied if it occurs in the discount area.

If the Price Code remains "BP" then calculate `Projekttabelle[@individual discount]` by taking
- `Projekttabelle[@BP total   (Base price)]` = `FS27`
- `Projekttabelle[@individual CRP (prio 1)]` = `FU27`
- `Projekttabelle[@needed Sales Margin]` = `GH27` -> entry from finance
- `Projekttabelle[@GWL %]` = `GC27` -> `[@GWL]` -> That is a lookup from `PQ_product_code_true` into the GWL Column of the table in Country.

Then calculate `=1-(1/FS27/(FU27*(1-GH27-GC27)))`

That GWL Column of the Country Table is calculated in the following way:
If the (`[@Component Type Descriptions]`) is of type
- "finance-cost" then it's always 0.
- "ServWar" then it's always 0. WARNING, This lookup will not work, because of the previously mentioned SEVERE-BUG.
- "-" then it's "".
- Otherwise, use the GWL that is manually entered by the user in the GWL section. If the user left it blank, then apply the default GWL value called "Overall GWL".
TODO That column heading must be replaced with a static column value and the default value needs to be placed somewhere else in the file.

#### Discount path - "Country Margin"

If the discount type is of "Country Margin" or empty, then search for the `[@discount]` column in the country table.

That `[@discount]` Column of the Country Table is calculated in the following way:

Search in the country table for the `Component Types` and use the resulting `@[Material group]` to search in the `Project:HT:HW` if the default country discount was overwritten.
You can find the default country discount for the Material group by looking into `PriceBookCountryDiscounts[@<Material group>]`.
