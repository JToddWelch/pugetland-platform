# Case study: group-based Azure Reader access

Date: December 5, 2026  
Engineer: Jeremy Todd Welch  
Environment: Pugetland, a fictional company engineering simulation

## Outcome

A dedicated lab user could view the Pugetland Static Web App configuration but received AuthorizationFailed when attempting to add a resource tag. This validates an allowed read and a denied tag write for the tested identity and resource. It is not an exhaustive security assessment.

## Business requirement

Allow a finance reviewer to inspect Azure resource configuration without granting permission to modify infrastructure. Keep the assignment scoped to the Pugetland resource group rather than the entire subscription.

## Access model

| Component | Configuration |
|---|---|
| Test user | Finance Reader, existing cloud-native lab account |
| Security group | sg-pugetland-readers |
| Membership | Assigned; test user added as a member |
| Azure role | Reader |
| Assignment scope | rg-pugetland-prod |
| Tested resource | swa-pugetland-prod |
| Group owner | Administrative account, as confirmed by the operator |

The group membership and Reader assignment were reported completed by the operator. Before membership was added, the operator reported no assigned Entra roles, no groups and no Azure role assignments on the inspected user pages. These were portal checks, not an independent enumeration of all effective permissions.

Group ownership manages membership; Azure RBAC separately authorizes resource access. The Reader assignment concerns Azure resource management. It does not establish application sign-in authorization or access to project records.

## Validation procedure and results

1. Use the administrator session to create the security group and assign Reader at resource-group scope.
2. Add Finance Reader to the group.
3. Open a separate private browser session and sign in as Finance Reader. Complete authentication privately.
4. Open rg-pugetland-prod and the swa-pugetland-prod Overview.
5. Confirm the test identity in the account menu before attributing results.
6. Open Tags and attempt to save rbac-test=reader-check.

| Test | Expected | Observed | Evidence |
|---|---|---|---|
| View web app Overview | Allowed | Overview loaded under Finance Reader | Screenshot reviewed in the working session |
| Save a new resource tag | Denied | Portal reported AuthorizationFailed | Screenshot reviewed in the working session |
| Persisted state after denial | Test tag absent | Not independently reloaded and verified | Follow-up check pending |
| View unrelated resource groups | Outside this assignment's scope | Not tested | No claim made |
| Delete resources or obtain deployment credentials | Not required for this exercise | Not tested | No claim made |

The failed Tags page showed the proposed tag as an unsaved edit. Refresh and discard edits, then confirm the tag is absent. Do not confuse a value remaining in the form with a persisted resource change.

An earlier screenshot showed the administrator account rather than Finance Reader. It was excluded from the test evidence. The subsequent private-session screenshot showed Finance Reader and the loaded Overview.

## Evidence handling

Screenshots were inspected in the working conversation; no image files are attached to this repository in this change. This record summarizes those observations and operator confirmations. It does not claim an independent live Azure audit.

Before adding public screenshots, crop or redact account identifiers, tenant and subscription identifiers, object IDs, unrelated browser tabs and personal information. Preserve the resource name, test role/identity label and AuthorizationFailed message needed to explain the result. Never publish credentials.

## Related access cleanup

The subscription IAM screenshots initially showed four distinct az-login service principals with inherited Contributor access, two Owner assignments for the administrator and a root User Access Administrator assignment.

| Change | Basis | Verification and limits |
|---|---|---|
| Remove four subscription Contributor assignments | Old az-login registrations; owner reported similar expired-credential configurations | Later subscription IAM screenshot showed the four entries absent |
| Retain app registrations | Preserve identity records | Operator explicitly confirmed no app registrations were deleted |
| Remove elevated root access | Access management for Azure resources showed Yes | Later IAM screenshot showed root User Access Administrator absent and both Owner assignments retained |
| Retain Owner assignments | Preserve established administrative access | Direct subscription and inherited management-group Owner remained visible |

For the first az-login identity, inspected evidence showed creation in 2018, zero certificates, one client secret, zero federated credentials and no owners. The operator reported its secret expired September 11, 2018, and no sign-in results in the selected window. Configuration of the remaining three identities was reported similar by the operator, not independently inspected in full.

No sign-in results do not prove an identity is unused. An expired-secret indicator alone does not prove every authentication method is unavailable. Removal of these assignments does not establish that the identities have no other permissions elsewhere. No app registrations or Azure resources were deleted as part of the recorded cleanup.

## Cost controls

| Scope | Monthly budget | Actual-cost thresholds | Evidence |
|---|---:|---|---|
| Pugetland resource group | USD 10 | 80%, 100% | Existing budget screenshot |
| Subscription, no resource-group filter | USD 100 | 10%, 50%, 80%, 100% | Setup screenshots and operator completion confirmation |

Spending target remains USD 0. Budgets notify rather than cap charges. Project budget expiration shown: April 1, 2027. Subscription budget expiration was configured as November 30, 2028; final saved detail page was not independently inspected.

## Reversal and maintenance

To withdraw this user's Reader access through this group, remove its membership and allow propagation before retesting. Other assignments, if present later, could still provide access. To retire the group's Azure access entirely, remove its Reader assignment at rg-pugetland-prod; evaluate dependencies before deleting the group.

If a removed service principal assignment is needed again, an authorized administrator can reassess and restore the required role at an appropriate scope using the retained principal. This is not a recommendation to restore subscription-wide Contributor by default.

## Follow-up

- Confirm the failed test tag is absent after a fresh read.
- Capture the group-to-Reader assignment and membership as redacted evidence.
- Test access to an unrelated resource group without granting additional permissions.
- Check that existing deployments still succeed after cleanup.
- Automate role inventory and validation before expanding the environment.

## Skills demonstrated

Group-based access design, resource-group scoping, separation of administrative and test sessions, positive and negative authorization tests, inherited-permission review and evidence-based change documentation.
