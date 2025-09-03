# ADR: Improve Scroll Performance in Quote Line Edit Screen

* Status: accepted

Product Backlog Item 577: Spike: Untersuchung UI Performance Optimierung einer Quote mit vielen Linie items mit Modern Controls

## Context and Problem Statement

We are facing a performance issue with scrolling through quote line items. After performing a full scroll, Power Apps requires noticeable time to display the next items in the gallery. As the number of line items in Excel grows, this can lead to significant delays.

### Investigation (Spike)

During our investigation, we loaded approximately 289 items. Performance measurement showed that Power Apps needed about **2.6 seconds** to show the next block of quote line items after scrolling.

![Performance Scroll Previously](../.attachments/PerformanceScrollPreviously.png)

Several approaches for performance improvements were evaluated:

1. **Hiding Columns**  
   Hiding up to four columns (Article No, QTY, BP each and BP total) reduced loading times to around **1.3 seconds**.  

   ![Performance Scroll Hiding Columns](../.attachments/PerformanceScrollHidingColumns.png)

   However, it is not clear which columns must be displayed, and reduced visibility could negatively affect usability. For these reasons, this option is not suitable.

2. **Removing Container and adjusting labels via the X-properties**
   By removing the container  `conQuoteLineItemsGalleryValues` and adjusting the labels via the X-properties, we would have a loading time of **2.2 seconds**.

   ![Performance Scroll without a container](../.attachments/PerformanceScrollWithoutContainer.png)

3. **Switching from Classic to Modern Controls**  
   By replacing the classic controls with modern ones and implementing step 2, we achieved loading times of about **1 second**.

   ![Performance Scroll Classic to Modern Controls](../.attachments/PerformanceScrollClassictoModernControls.png)

4. **Optimizing LookUp Calculations**  
   Fields `Description`, `BP each` and `BP total` currently use `LookUp` functions, which causes a lookup in the price book every time a label is rendered. This is costly during scrolling.

   The idea is to perform these lookups once on the quote loading screen and store precalculated results in three new columns within the `colQuoteRows` collection.  

   On the Quote Line Edit screen, we show the precalculated values directly. When quote line items are added or edited, a recalculation is triggered if needed.  

   In addition, all feasible validations should be moved into the loading screen (and recalculated if needed), reducing the complexity of the rendering calls for the labels.

   ![Performance Scroll Validations in Labels](../.attachments/ValidationInLabels.png)

### Result

With the optimizations from steps 2, 3 and a, scroll load time was reduced to **700ms**.

![Performance Scroll Step 2, 3 and 4](../.attachments/PerformanceScrollStep2and3.png)

## Decision Outcome

Proceed with implementation of steps 2, 3 and 4.

## Link

[Product Backlog Item 657: Performance-Optimierung beim Scrollen im Quote Line Edit Screen](https://dev.azure.com/SHS-DI-DS-Quoting/Projectquote%20Next%20Gen/_workitems/edit/657)
