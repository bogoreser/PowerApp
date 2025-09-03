# Limitations in Power Apps

Power Apps is a platform for building applications, but it does come with certain limitations that users should be aware of.

## Performance Limitations

### Rounding Issues

To have better performance some calculations are done in the app instead of saving data and loading them into the excel for every operation.
In some cases, this can lead to rounding issues when summarized data is displayed.
This can be seen e.g. in a quote in the tab customer categories under the column Special TP when a quote line item is edited and rounded wrong.
This behavior disapears whenever the stored value is read from the excel again (e.g. when the quote is opened the next time).

## Issue with printing in Firefox

One notable limitation involves browser compatibility. When using Firefox, it's important to understand the limitations of the browser in connection with Power Apps:

### Print Functionality

Firefox has problems properly scaling the page when printing. If you want to print from Firefox, it is important to adjust the scaling settings during printing. This can look as followed:

![Firefox print set up](../.attachments/FirefoxLimitationPrintSetUp.png)

You can avoid this issues with printing by use a different browser like Google Chrome or Microsoft Edge, as Firefox may not render the print functionality correctly in this context.

### Links

- [System requirements, limits, and configuration values for Power Apps](https://learn.microsoft.com/en-us/power-apps/limits-and-config#supported-browsers-for-power-apps-studio)
