# Pugetland engineering platform

An independent engineering portfolio by Jeremy Todd Welch. Pugetland is a fictional Pacific Northwest land-use consulting company used to practice systems administration, Azure engineering and architecture. It is not an employer or paying client. All project data is synthetic.

## Demonstrated work

- Separate company website deployed to an existing Azure Static Web App using GitHub Actions.
- Dedicated security group with Reader assigned at the Pugetland resource-group scope, as confirmed by the operator.
- Finance Reader successfully viewed web app configuration; a tag write returned AuthorizationFailed.
- Four legacy subscription Contributor assignments removed; app registrations retained.
- Elevated root access removed while established Owner access remained.

Read the [Reader access validation case study](docs/case-studies/reader-access-validation.md) for evidence, verification limits and remaining checks.

## Project documentation

- [Business and engineering requirements](docs/requirements.md)
- [Initial deployment runbook](docs/deployment.md) — original setup guidance; its pre-deployment observations are historical.
- [Deployment workflow](.github/workflows/deploy-pugetland.yml)
- [Company homepage source](site/index.html)

## Status and cost

The static homepage and the specific Reader tests above have been demonstrated. Project intake, infrastructure as code, server administration, monitoring and recovery exercises remain planned.

Azure spending target: USD 0/month. Maximum monthly spending target: USD 100 across the subscription. A USD 10 project budget and USD 100 subscription budget provide alerts, not automatic spending limits.

## Local preview

Open site/index.html in a browser; no build dependencies are required.

Do not commit passwords, deployment tokens, client secrets or unredacted account screenshots.
