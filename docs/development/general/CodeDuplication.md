# Code Duplication

Avoid code duplication as much as possible.

If you are allowed to use preview features, use [User defined functions, user defined types, and enhanced component properties](https://www.microsoft.com/en-us/power-platform/blog/power-apps/user-defined-functions-user-defined-types-and-enhanced-component-properties-move-forward/).

Otherwise, use one of those approaches:

1. Use component libraries for components that you can reuse
1. Whenever you're able to run things asynchronously, you can store the common code into a button that will be launched where you need it.
    - This approach is limited to actions that exist on the same screen.
    - Read the guidelines on [Shared Action Buttons](#shared-action-buttons)
1. Insert code into a screen that executes it in their `OnVisible` that then navigates back to your screen.  
    E.g. You need a dialog that is displayed before doing an action.  
    Instead of creating a dialog on every screen where you need it, you can create it in one screen and navigate there (and later return to the screen that you need).  
    Use Screen-Variables that you pass in the `Navigate(..., ..., {locVariable1: ..., locScreenToReturnTo: 'Create Item Screen'});` function to evaluate the data.

## Shared Action Buttons

Create a global variable that toggles the "developer mode".
Set this value in the App.OnStart Property `Set(gblEnableDeveloperMode, false);`.

For each screen, create a vertical Container that contains every button that stores the shared action code.
Name the container: `conSharedAction<ScreenNameAbbreviation>`.
Set the Visible property of the container to `Visible: =gblEnableDeveloperMode` (that way you see the action while editing).

Name these buttons with the following naming pattern: `SharedAction[...]` (if required, you can add the screen name abbreviation e.g. instead of `SharedActionMoveToTop` you could call it `SharedActionMoveToTopCI` (for "Create Item Screen")).
If those actions require parameters, use Screen Variables and prefix them with their action name BUT DO NOT ADD THE Screen name. E.g.: `SharedActionMoveToTopParameter1` (this allows simple reuse if you need to copy this container to another screen).

To run the action, set the parameters and then execute the button with `Select(...)`, and keep the `UpdateContext` always next to the button select.

```powerfx
UpdateContext({
    SharedActionMoveToTopItemGuid: locSelectedItemGUID,
});
Select(SharedActionMoveToTop);
```

## Use of pipeline in handling code duplication

It is an error-prone task to always keep code in sync that is used multiple times.
Thus we desire to create/use a tool that will run in the pipeline to assist us in avoiding code duplication.

It is recommended to use this approach even if we do not have the tool to reduce code duplication yet, because that way we keep track of code that is duplicated, and we can search for those locations/snippets during code review.

### Central place for source code

We create a special file (or folder) that contains the shared code that will be pasted into the code of the application to avoid manual code duplication.

```yaml
- name: SaveData
  parameters:
  - varData
  code: |-
    UpdateContext({locSaving: true});
    With({ varRespond: FlowSaveData.Run(JSON(varData)).success },
        If(
            varRespond,
            Notify("Save was successful", NotificationType.Success, 3000);
            Clear(varData)
            ,
            Notify("Save failed. Please try again.", NotificationType.Error, 3000)
        )
    );
    UpdateContext({locSaving: false});
```

### Function Commenting Pattern

Then inside the Power Apps, we insert the following pattern:

```powerfx
UpdateContext({foo: "bar"}); // you can do things before the shared code

//#BeginSharedCode:SaveData
//JSON(colData)
//#Code
//#EndSharedCode

Reset(galData); // you can do things after the shared code
```

This will result in this pattern:

```powerfx
UpdateContext({foo: "bar"}); // you can do things before the shared code

//#BeginSharedCode:SaveData
//JSON(colData)
//#Code
With(
    {
        varData: JSON(colData)
    },
    UpdateContext({locSaving: true});
    With({ varRespond: FlowSaveData.Run(JSON(varData)).success },
        If(
            varRespond,
            Notify("Save was successful", NotificationType.Success, 3000);
            Clear(varData)
            ,
            Notify("Save failed. Please try again.", NotificationType.Error, 3000)
        )
    );
    UpdateContext({locSaving: false});
);
//#EndSharedCode

Reset(galData); // you can do things after the shared code
```

This approach has two advantages:

1. If the pattern remains inside the source code, the tool will always be able to keep the code up to date.
1. Wrapping things inside a `With` has the advantage that you can return results from those calculations e.g.:

    ```powerfx
    With(
        {
            saveResult:
    //#BeginSharedCode
    //SaveData
    //JSON(colData)
    //#Code
    //#EndSharedCode
        },
        If(saveResult, ...);
    );
    ```

## Notes

The tool does not exist yet, we will still use the [commenting-pattern](#function-commenting-pattern) to keep track of code duplication.

### Notes for implementing the tool

The Program contains checksums.
These do not need to be updated.
They only cause a warning in the pipeline and can be ignored.

Since the hashes are incremental hashes, multiple warning can occur if a file is changed:  
![Multiple warnings when changing a single file](../../.attachments/WarningWhenChangingFile.png)

If you want to update the `checksum.json` file, it is a Base64 encoded SHA256 hash that is prefixed with the text "C8_".
That prefix exists because Microsoft added its own algorithm by normalizing some files (e.g. JSON-files) before calculating the hash.
Thus they added the versioning.

See the [implementation](https://github.com/microsoft/PowerApps-Tooling/blob/master/src/PAModel/Checksum/ChecksumMaker.cs) of the Hash-Algorithm for more information (especially the functions `ChecksumToString`, `ChecksumJsonFile` and `GetChecksum()`).
