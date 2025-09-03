# Editing collections without data sources

Sometimes you have to work with data, that is not from a data source (e.g. data from a Power Automate flow).

At the current date (2025-01-21) you can not combine Collections with From-Controls.
Therefore you need alternatives.

Here are ways to set this up

## Gallery with edit fields on the same page

Use a collection (in this example, it is called `colProjectData`).
The assumption is, that the data has an Id field (in this case, it is called `ItemInternalId" and we use GUIDs).

Create a new Screen.
Set up the following context variables in the `OnVisible` of the screen:

```powerfx
Clear(colProjectData);
UpdateContext({
    varGalleryDisplayMode: DisplayMode.Edit,
    varShowConfirmDialog: false,
    IsModified: false,
    IsInsert: false,
    IsEditing: false,
    EditItem: Blank()
});

// execute a load function
// e.g. ClearCollect(colProjectData, GetProjectData.Run())
```

Create an Add Button

```powerfx
OnSelect = UpdateContext({
    varGalleryDisplayMode: DisplayMode.Disabled,
    IsInsert: true,
    IsEditing: true,
    EditItem: Patch(Defaults(colProjectData), {ItemInternalId: Text(GUID())})
})

Icon = "Add"
```

Create a Delete Button

```powerfx
OnSelect = Remove(colProjectData, EditItem);
UpdateContext({
    varGalleryDisplayMode: DisplayMode.Edit,
    EditItem: Blank(),
    IsModified: true,
    IsInsert: false,
    IsEditing: false
});

Icon = "Delete"
```

Set the following properties at the Gallery (we called the gallery `galProjectData` in this example):

```powerfx
DisplayMode = varGalleryDisplayMode

Items = colProjectData

OnSelect = UpdateContext({
    IsInsert: false,
    EditItem: ThisItem
})
```

Create (text-)edit component for each property (in this example we will show how it works if the property is called "QTY").

For old text input components:

```powerfx
Default = EditItem.'QTY'

Placeholder = "QTY e.g. 5"

OnChange = UpdateContext({
    EditItem: Patch(EditItem, {'QTY': Self.Text})
});
```

For modern text input components:

```powerfx
Value = EditItem.'QTY'

Placeholder = "QTY: e.g. 5"

OnChange = UpdateContext({
    EditItem: Patch(EditItem, {'QTY': Self.Value})
});

DisplayMode = If(IsEditing, DisplayMode.Edit, DisplayMode.View)
```

Add a cancel button to abort the editing process:

```powerfx
OnSelect = UpdateContext({
    varGalleryDisplayMode: DisplayMode.Edit,
    EditItem: LookUp(colProjectData, ItemInternalId = galProjectData.Selected.ItemInternalId),
    IsInsert: false,
    IsEditing: false
})

Icon = "Dismiss"

Text = "Cancel"

Visible = IsEditing
```

Add a submit button to accept the editing process

```powerfx
OnSelect = 
If(!IsEditing,
    UpdateContext({
        varGalleryDisplayMode: DisplayMode.Disabled,
        IsEditing: true
    }),

    If(IsInsert, Collect(colProjectData, EditItem), Patch(colProjectData, galProjectData.Selected, EditItem));
    UpdateContext({
        IsModified: true,
        IsInsert: false,
        IsEditing: false,
        varGalleryDisplayMode: DisplayMode.Edit
    });
    // you can also trigger a save action here as well
);

Icon = If(!IsEditing, "Edit", "Checkmark")

Text = If(!IsEditing, "Edit", "Submit")
```

Add a save button, to send the collection back to your data store / save (if you don't do this at `OnSelect` of submit button already).

```powerfx
OnSelect =
SaveWorkflow.Run(JSON(colQuote), ...);
UpdateContext({
    IsModified: false
});

DisplayMode = If(IsModified, DisplayMode.Edit, DisplayMode.Disabled)
```

## Optional confirm dialog

If you are not directly saving the data, you should add a confirm dialog when exiting this screen.

Create a new container and style it the way you like.

Add one button to dismiss the confirm dialog:

```powerfx
UpdateContext({varShowConfirmDialog: false});
```

Add one button to close the screen without saving:

```powerfx
// Don't forget to add the code that needs to be executed before closing
Back();
```

On the regular exit button, call the dialog if unsaved changes are made, otherwise close like regular:

```powerfx
If(IsModified,
    UpdateContext({varShowConfirmDialog: true}), 

    // Don't forget to add the code that needs to be executed before closing
    Back();
);
```

Here is an example style for the dialog:

```powerfx
- contExitDialog:
    Control: GroupContainer
    Variant: manualLayoutContainer
    Properties:
      Fill: =RGBA(0, 0, 0, 0.33)
      Height: =Parent.Height
      Visible: =varShowConfirmDialog
      Width: =Parent.Width
    Children:
    - contExitStyling:
        Control: GroupContainer
        Variant: manualLayoutContainer
        Properties:
          Fill: =Color.White
          Height: =Parent.Height * 3 / 4
          Width: =Parent.Width * 3 / 4
          X: =Parent.Width * 1 / 8
          Y: =Parent.Height * 1 / 8
        Children:
        - lblDialogCloseWarning:
            Control: Text
            Properties:
              Align: ='TextCanvas.Align'.Center
              AutoHeight: =true
              Text: ="Do you want to close this quote without saving?"
              VerticalAlign: =VerticalAlign.Middle
              Height: =39
              Width: =Parent.Width
              Y: =Parent.Height / 8
        - btnDialogDiscardChanges:
            Control: Button
            Properties:
              OnSelect: |-
                =// code when closing the screen
                If(varLockSuccess, ReleaseLock.Run(QuoteName, User().Email));
                UpdateContext({varLockSuccess: false});
                Back();
              Appearance: ='ButtonCanvas.Appearance'.Secondary
              Text: ="Discard changes"
              Width: =Parent.Width * 3 / 4
              X: =Parent.Width / 8
              Y: =Parent.Height * 7 / 8
        - btnDialogAbort:
            Control: Button
            Properties:
              OnSelect: |-
                =UpdateContext({varShowConfirmDialog: false});
              Text: ="Abort"
              Width: =Parent.Width * 3 / 4
              X: =Parent.Width / 8
              Y: =Parent.Height * 6 / 8
```