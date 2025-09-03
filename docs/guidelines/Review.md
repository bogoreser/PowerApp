# Review

When doing a review, first publish the branch onto a separate environment.

While publishing, open the pull request and check the source code.

There are some files that are not required to be checked.
e.g. If only IDs are changed, then you can skip the `Connections.json` (this is because IDs are changed by every commit).

You can also skip the `Entropy` folder, because in those files you can't really see anything meaningful.

When validating the source code, Power Apps stores the source code for the canvas app three times

- `Other/Src`
- `Src/EditorState`.
- `Src`

The files in the root directory of `Src` or the `Other/Src` files are of interest.
You only need to check one of them since they are duplicates of each other.

## Canvas app changes

Use the "App checker" (=stethoscope symbol "🩺") to check for errors/problems.

Then ask yourself those additional questions

- Did the developer use ...
  - ... global variables, context/screen variables?
  - ... the agreed naming [conventions](./Conventions.md)?
  - ... the themed components (including background color)?
  - ... containers, especially horizontal and vertical containers (placing components directly into the screen is an anti-pattern)?
    - Did  the developer use the flexible width or flexible height properties (good) or did the developer adjust the width/height manually (bad)?
    - Did the developer use the `Align` and `Justify` options (good) or did the developer force the same effect using the gap property (bad)?
- If components need to fill the whole screen/container, did the developer use `Parent.Width`, `Parent.Height` (good) or did the developer manually set pixels of `Width`/``Height` (bad)?
- Is the order of controls correct (i.e. Popups/Loading-Spinner before other control elements)?

- Whenever a variable was renamed, use the search tool in the Canvas Editor to validate if that old variable name still exists.
- Were variables set/cleared in their proper places? E.g. sections where you `Navigate`, or the `OnShow` or `OnHidden` actions.

- Performance
  - Was `Concurrent` used while loading data?

### Tests

- Were tests added?
  - Do those tests follow the naming [conventions](./Conventions.md)?
- Are the tests successful?
- Power Automate Tests must end up on the start screen

## Flow Review

- Is the flow name following the naming [conventions](./Conventions.md)?
- Is a connection specified for run-only users?
- Are environment variables used for values that might change throughout the project (e.g. Allowlist for Tables)?