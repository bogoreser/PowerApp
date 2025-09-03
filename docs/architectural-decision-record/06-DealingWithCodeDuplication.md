# ADR: Dealing with Code Duplication

* Status: Accepted

Task 385: Add Coding Guideline for Duplication

## Context and Problem Statement

Power Apps has no built-in features to avoid code duplication apart from features that are in Preview or Experimental (see [User defined functions, user defined types, and enhanced component properties](https://www.microsoft.com/en-us/power-platform/blog/power-apps/user-defined-functions-user-defined-types-and-enhanced-component-properties-move-forward/)).
At the same time the customer does not allow the use of Preview/Experimental Features in their Apps.

## Decision Outcome

Sometimes code duplication can be avoided, sometimes it is not possible.
For situations where it is not possible, we need a guideline to ensure standards and readability.

This guideline is defined [here](../development/general/CodeDuplication.md).
