# How to avoid users from executing flows

Sometimes you need to make sure a flow is only executed by special users.

In cases like these, you can implement extra validation by using a hidden http-request header property in the Flow-Trigger body.

Both instant flow triggers (i.e. "Manually trigger a flow" and "Power Apps (V2)") have the property: `triggerOutputs()['headers']['x-ms-user-email']`.
This value contains the E-Mail Address of the executing user.

> This property is not sent by the user, but instead is set by the Power Apps Middleware.
> Therefore this value can not be maliciously modified by an attacker.

This value can be used to look up lists of authorized users.
Both Entra Id Groups and SharePoint Lists can be used to manage the authorized users.

We recommend creating a Child flow to avoid implementing the same validation multiple times (and then passing the header field as an argument to the child-flow).

## Working with Entra Id Groups

To work with Entra Id groups, use the Office 365 "List group members" module and use the advanced option "Top: 999".

Then use a "Filter array" Module with the condition: `equals(item()?['mail'], triggerOutputs()['headers']['x-ms-user-email'])`.

To validate if the user is authorized (i.e. in the group), use this equation: `greaterOrEquals(length(body('Filter_array')), 1)`

> Entra Id Groups are more easily handled, however are limited to a maximum of 999 when working with Power Automate.

## SharePoint Lists

SharePoint Lists Modules have the advantage of having a "Filter Query". Compared to Entra Id Groups, you can skip the Filter array Module.
