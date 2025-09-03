# Power Automate

## Parameters

Whenever you use a flow trigger parameter, you need to name them by their types.
If there is e.g. only one text parameter, you can call it in the workflow by referencing:

```text
triggerBody()['text'])
```

If there are multiple instances, you call it by including the `number - 1` e.g.:

```text
triggerBody()['text'])
triggerBody()['text_1'])
triggerBody()['text_2'])
```

## Environment variables

See the [detailed documentation](Environment-Variables.md).

## Known Problems

SharePoint does not allow you to rename a folder.
Therefore if you want to rename or copy a folder with a new name, you need to combine a

[Get files (properties only)](FlowModules.md#sharepoint---get-files) module with a Apply to each (=for each loop) that contains a [Copy file](FlowModules.md#sharepoint---copy-files) module.

The Loop should use the `value` output of the Get files module, and inside the loop use `File to Copy: Identifier`.

## Long running flows

In case you have a long-running flow, you can always cache the data (e.g. use create file), then respond to the Power App early (by using the "Respond to power app or flow" module) and execute the long-running task after the Flow-Return Action.

![Save to SharePoint action followed by Respond to power app followed by long-running action](../../.attachments/long-running-task.png)
