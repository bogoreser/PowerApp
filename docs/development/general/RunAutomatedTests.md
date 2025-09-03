# How to Run Automated Tests in Power Apps

In Power Apps, you have the ability to create automated canvas app tests. These tests
ensure that PBIs (Product Backlog Items) function as expected. To create tests in Power
Apps using the Test Studio, follow these steps:

1. Start your app in edit mode.
2. Click on the three dots on the left sidebar.
3. Select 'Advanced Tools'.
4. Find the 'Test' field.
5. Click on the link 'Open tests'.

## Test Structure

Power Apps tests are essentially end-to-end tests that trigger flows in the background to
execute real actions, such as creating an actual project. Therefore, it is important to design
the tests in a way that ensures everything is cleaned before/after the test.

## Notes on Writing Tests

When manually running the test in the test suite, the tests are executed sequentially.
This means that each test should start and end at the start screen.
Otherwise, the subsequent test may not start correctly because the starting screen would be different.

For the tests, to be able to run in parallel (in the future), each test case should work on an independent project/quote.

Make sure every test follows this structure (start/end on the same screen and run on a different project) to ensure smooth execution in the test suite and pipeline.

Use the following commands to help in creating, navigating and deleting the projects and replace the placeholder text.

### Recreate Test Project Instance and navigate to it

```powerfx
'DeleteProject(IsOnlyUsedInTest)'.Run("Germany_<EXAMPLE_CUSTOMER_NAME>_<TEST_CASE_NAME>");
'CreateProject(IsOnlyUsedInTest)'.Run("Germany_<EXAMPLE_CUSTOMER_NAME>_<TEST_CASE_NAME>");
Set(
    gblSelectedProjectDetail,
    {
        ProjectFolder: "Germany_<EXAMPLE_CUSTOMER_NAME>_<TEST_CASE_NAME>",
        QuoteFileName: "quote.xlsx",
        ProjectName: "<TEST_CASE_NAME>",
        CustomerName: "<EXAMPLE_CUSTOMER_NAME>"
    }
);
Navigate('Quote Line Edit Loading Screen');
```

### Navigate to project

```powerfx
Set(
    gblSelectedProjectDetail,
    {
        ProjectFolder: "Germany_<EXAMPLE_CUSTOMER_NAME>_<TEST_CASE_NAME>",
        QuoteFileName: "quote.xlsx",
        ProjectName: "<TEST_CASE_NAME>",
        CustomerName: "<EXAMPLE_CUSTOMER_NAME>"
    }
);
Navigate('Quote Line Edit Loading Screen');
```

### Delete Project

```powerfx
'DeleteProject(IsOnlyUsedInTest)'.Run("Germany_<EXAMPLE_CUSTOMER_NAME>_<TEST_CASE_NAME>");
```
