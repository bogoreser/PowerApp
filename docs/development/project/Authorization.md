# Authorization in Power Apps Application

## Overview

This document describes the authorization mechanism in our Power Apps application. Authorization is managed by
verifying user membership in specific Microsoft 365 Groups. Depending on the user's group membership, respective
flags are set to control access and permissions within the application.

## Group Identification

To uniquely identify groups, we use Object IDs which differ based on the environment (you can find more information
on the groups [here](../../infrastructure/RoleGroups.md)):

- For the Siemens environment:
  - BID: 2c823e6d-71b8-4e4f-b7fb-5546c652b06b
  - TSS: 1fc27891-5d0b-4d4e-bd26-4adc7d3c04c2
  - FI: 8a267549-3fd4-4521-9b0a-954e99b87424

- For the SHS environment:
  - BID: 6b8f3b6f-7653-488d-abfa-5aaa13eb3484
  - TSS: 0a14129d-d1a6-4beb-a945-7633a845ea05
  - FI: 68065430-b37f-4928-8e06-e5e707c2b7a1

## Flag Setting

When a user is found in the corresponding group, one of three flags is set:

- `IsFI`
- `IsTSS`
- `IsBID`

If the user is in multiple groups, the group with the least privileges has the highest priority.

There is also visual distinction in the header for different permissions. This helps users identify their access level
within the application.

If the user is not found in any of these groups, they are not granted access to the application.

## Sharing the Application

When sharing the application, it is crucial to list the three groups in the respective environment. This step must
be performed manually to ensure security mechanisms are properly in place. To share the application:

1. Navigate to your app within the solution.
2. Click on the three dots menu.
3. Select `Share`.
4. Add the groups.

This ensures that only users in the specified groups can start the application.