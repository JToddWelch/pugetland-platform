# Pugetland requirements

Status: proposed design, not a claim of implemented capabilities.

## Business
Fictional Pacific Northwest land-use consulting firm; working assumption of 25 staff, office and remote users, and external consultants. Synthetic data only.

## Budget
Target $0/month; user maximum $100/month for the Azure subscription, including existing resources. Alerts do not cap spending. Estimate paid resources before deployment and document deletion, retained storage and logging costs.

## Acceptance criteria
| Capability | Required evidence |
|---|---|
| Identity and access | Role matrix plus allowed and denied access tests |
| Repeatable Azure deployment | Bicep, documented parameters and successful deployment record |
| Sample project intake service | Synthetic record creation and authorized retrieval |
| Monitoring | Controlled failure produces an observed alert |
| Recovery | Restore synthetic records; measure recovery time and validate contents |
| Systems administration | Justified Windows or Linux workload, configuration automation and maintenance runbook |
| Architecture | Diagram and decisions explaining alternatives, cost and tradeoffs |

Proposed recovery exercise targets: four-hour recovery time and at most 24 hours of data loss. These are targets to design and test, not achieved guarantees.

## Sequence
1. Review and merge repository foundation.
2. Establish subscription budget alerts.
3. Connect the existing Free Pugetland web app to this repository.
4. Verify the deployed content and document rollback.
5. Design the first application service and access model.
6. Implement, observe, test failures and recover.

Do not add paid features or complex infrastructure merely for appearance.
