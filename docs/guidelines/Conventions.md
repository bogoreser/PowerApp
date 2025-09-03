# Conventions

We follow the following conventions:

- Naming conventions for: Screens, Variables
  - [Code Readability Guidelines by Microsoft](https://learn.microsoft.com/en-us/power-apps/guidance/coding-guidelines/code-readability)
  - Extension of the controls naming convention
    - Attachments: att
- Naming conventions for: Tests
  - Give each Suite Number and a text of what this suite tests e.g. "1. Test Create Project Screen" (since there is no before all, we need to enforce execution order so that the Setup "0. Delete Project (Is Only Used In Test)" is run before every test).
  - Give each Test-Case a name of what is expected e.g. "Can not save empty required input fields".
- Naming conventions for: Flows & Flow Modules
  - TBD in "Task 180: Create Naming-Schema for flows".