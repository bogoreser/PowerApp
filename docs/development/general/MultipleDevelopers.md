# Multiple developers

When working with multiple developers in a Power Apps project, you tend to get merge conflicts if you work in the same app.
To avoid this problem there are multiple solutions.

## Copy the canvas app you're working on and copy the changes when changes are done

1. Create a new branch

1. Clone the current state into your development environment

1. Make a copy of the canvas app you're working on.

    Use the "Save as..." function after you have opened the canvas app and save it with a different name. This canvas app is now outside the solution. This avoids accidental deletion if you need to deploy new changes to your environment.

    Now make your changes on the copy.

1. If you're only working on a canvas app, clone the current state into your development environment again if the main branch was updated.

1. Commit your changes

> Important: Don't delete your copied canvas app until the branch is merged. Otherwise, you could lose your changes if the branch is living on for a long time.

## Working with Flows

If you're working on an existing flow, create a backup whenever you update your solution.
If you're creating a new flow, you don't need to back up because, unlike canvas apps, flows are not deleted if a new version of the solution is deployed.

## Alternative solutions

### Have an environment with co-authoring enables

Drawback: When committing, your tend to have unfinished content of the other developer in the commit.
