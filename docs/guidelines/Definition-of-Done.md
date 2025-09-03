# Definition of Done

- Every pull request must be reviewed and the feedback needs to be implemented (see [Review](./Review.md)).
- The continuous integration build and test run is successful.
- The pull request was linked with at least one product backlog item.
- The changes were deployed and successfully manually tested by the reviewer.
- Every change has automated canvas tests, if necessary.  Otherwise the reviewee needs a good explanation for the reviewer.
- There are zero warnings on test project.
- The acceptance criteria were fulfilled.
- Changes are tested on browsers with german as well as english language settings to ensure proper functionality and layout.
- For every flow that is limited to certain users (e.g. FI):
  - Is the Secure input/Secure outputs flag set sensitive data?
  - Is there some validation that the user is logged in (see [Working with Entra Id Groups](../development/general/BackendSecurity.md))?
- Changes to the Excel file are documented
