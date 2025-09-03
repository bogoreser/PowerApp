# ADR: Modern vs. Classic Controls

* Status: Accepted

Technical Story: Determine whether to use modern or classic controls for user interfaces.

## Context and Problem Statement

In Power Apps, there is an option to choose between two types of controls: modern controls
and classic controls.

![Comparing Screen](../.attachments/ModernVSClassicConrtols.png)

Both types differ in the following aspects:

### Comparison Between Modern and Classic Controls

* Modern controls look better.
* Each modern control offers additional settings to enhance the user interfaces.
* Modern controls are more complex and time-consuming to test.
  * The estimated additional effort is about 20-30%.
  * The reason for this is that modern controls are not yet fully compatible with Test Studio
  and Test Engine (see link: [limitations of modern controls](https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/controls/modern-controls/limitations-modern-controls)).
* Classic controls are fully integrated with Test Studio and Test Engine, making it simpler
to write tests, thereby saving time and reducing costs for the customer.

## Decision Outcome

We will present our points to the customer during the review on 05.03.2025 and involve them
in the decision-making process. We recommend using classic controls.

## Customer Decision

The customer agrees that we should use classic controls.
