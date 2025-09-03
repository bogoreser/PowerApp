# Backend Security Child flow

To avoid multiple child flows that all behave the same and all validate different Entra Id groups implemented a flow called "ValidateUserTrigger".
This flow requires

- the E-Mail Address of the caller (see [Backend Security](../general/BackendSecurity.md) for a secure and reliable way to obtain this value)
- An array containing the Groups that are allowed to call this action (e.g. `["FI", "TSS"]`).

If the user is part of any of the specified groups, the flow returns `true`, otherwise `false`.

Now you can either use this value to skip actions or call "Terminate" if you want the flow to fail.
