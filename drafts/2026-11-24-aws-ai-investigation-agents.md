<!-- DRAFT HEADER (remove everything above ARTICLE START before pasting)

TITLE: AWS AI Agents That Investigate Incidents for You
DESCRIPTION: How three AWS agents split the work across security cases, GuardDuty findings and operational incidents, and when to pick each.
TAGS: aws, security, guardduty, devops, ai

VERIFIED against official pages:
- Security IR agent: starts automatically for AWS supported cases and runs alongside responders; optional clarifying questions (account IDs, IAM principals, resource identifiers, timeframe); evidence from CloudTrail, IAM, EC2 instance APIs, Cost Explorer; summary with timeline in the Investigation tab.
- GuardDuty Investigation: AI analysis of findings/accounts; last 90 days of related activity, affected resources, knowledge graphs; risk level, confidence, summary, MITRE ATT&CK classification, recommended actions with CLI commands; console and API/CLI.
- DevOps Agent: triggered when an alert comes in; triage and root cause analysis; integrates with CloudWatch, Datadog, Dynatrace, Grafana, New Relic, Splunk, GitHub, GitLab, Slack, ServiceNow, PagerDuty; on-demand natural language queries.

CORRECTED or DROPPED:
- "Cost patterns" corrected to Cost Explorer usage metrics. "EC2" is EC2 instance APIs.
- DROPPED "indicators of compromise" as a Security IR output: the page lists findings, timeline, context and recommendations only.
- DROPPED "uses Amazon Bedrock ... no retention" and "results stay in the case Region": not on the page. Kept what it does say: customer data is not used for model training or shared with third parties.
- GuardDuty: "SDKs" not stated (docs show console and API/CLI). "Incident knowledge graph" reworded to knowledge graphs. Added: feature is Preview, 10 Regions, cross-Region inference may process data outside the origin Region.
- DevOps Agent: DROPPED EventBridge/Lambda, "read-only checks run autonomously" and "mutating changes pause for human approval": not on the product page I fetched. Added: release management (Preview) and integrations.
- Security IR is not available in the installed CLI (no "securityir" service) and list-investigation-records is not in the installed CLI, so no commands for them; disclaimers used instead.
- Commands checked offline with check_command (None = valid): list-detectors, list-investigations (with --query), get-investigation.

VALIDATOR: topic "AWS agentic AI investigation capabilities", DayState.READY.
VALIDATOR_RESULTS: require_cli_example=False PASS (no violations); require_cli_example=True PASS (no violations)
-->

<!-- ARTICLE START -->

# AWS AI Agents That Investigate Incidents for You

AWS now has three agents that take on the slow, repetitive part of an investigation: pulling logs together, correlating signals and writing the first summary. They are aimed at different problems, so here is how I would tell them apart.

## What each agent is for

**AWS Security Incident Response investigative agent.** When a security case is opened with AWS support behind it, the agent starts on its own while the human responders get involved. It may ask a few optional questions, such as which accounts, IAM principals, resources or time window matter. If nobody answers, it begins anyway. It then reads CloudTrail, IAM, EC2 instance information and Cost Explorer data, and posts a summary with a timeline in the case. Self-managed cases do not get it.

**Amazon GuardDuty investigation agent.** This one works on demand. You point it at one GuardDuty finding, an account, or an organization, and it studies the finding, related activity from the last 90 days and the affected resources. The result is a risk level, a confidence level, a summary, MITRE ATT&CK technique mapping and recommended actions that include CLI commands. The feature is in Preview.

**AWS DevOps Agent.** This is for operations rather than security. It starts investigating when an alert arrives, then triages, looks for the root cause and correlates telemetry from AWS, other clouds and on-premises systems. It connects to tools such as CloudWatch, Datadog, Grafana, Splunk, GitHub, GitLab, Slack, ServiceNow and PagerDuty. You can also ask it questions in plain language about resource health or recent deployments.

## Why this matters

Early in an incident, most of the time goes into gathering context. An agent that does the first pass means a human starts from a timeline or a hypothesis instead of a blank screen. The output still needs a person. AWS says plainly that AI-generated recommendations must be checked and that humans stay in charge of security decisions.

## Use cases

- A suspicious IAM role shows up in an account and you need to know what it did. Open a Security Incident Response case and read the Investigation tab.
- A GuardDuty finding looks serious but you cannot tell if it is real. Run an investigation and compare risk level and confidence before you escalate.
- A latency alarm fires at night. DevOps Agent can begin the triage before anyone is online and post its findings where the team already works.

## Which one to use

| Situation | Agent |
| --- | --- |
| Active security concern, you want AWS responders involved | Security Incident Response agent |
| A GuardDuty finding or account needs a second opinion | GuardDuty investigation |
| An application is slow or down | DevOps Agent |

```text
 Security concern  --> Security IR agent --> case timeline
 GuardDuty finding --> Investigation     --> risk + actions
 Operational alarm --> DevOps Agent      --> root cause
```

## Hands-on: look at GuardDuty investigations from the CLI

These commands only read data. They assume GuardDuty is already enabled in your Region and that the Investigation feature is turned on. Enabling it changes your detector, so follow the official guide for that step and for the permissions you need.

First capture your detector ID, then the most recent investigation ID:

```bash
DETECTOR_ID=$(aws guardduty list-detectors --query 'DetectorIds[0]' --output text)
INVESTIGATION_ID=$(aws guardduty list-investigations --detector-id $DETECTOR_ID --max-results 1 --query 'Investigations[0].InvestigationId' --output text)
```

Then read the result:

```bash
aws guardduty get-investigation --detector-id $DETECTOR_ID --investigation-id $INVESTIGATION_ID
```

If no investigation exists yet, the second variable stays empty. Create one from the GuardDuty console under Investigations.

I could not verify CLI commands for the Security Incident Response agent or for DevOps Agent in the AWS CLI version I checked against. For those two, use the console and read the official guides for the setup steps and permissions.

## Cost and permissions

Check the official pages for current pricing, since it may differ by agent and may change. The GuardDuty feature is in Preview, with usage limits and a short list of supported Regions, and its cross-Region inference can process data outside the Region where you start the investigation. Your IAM identity needs the GuardDuty investigation actions (create, get, list). The Security Incident Response agent needs the service enabled through the Organizations management account and uses a service-linked role with read-only access, and its actions show up in CloudTrail. Review all of this before use.

## Official sources

- [AWS Security Incident Response AI investigative agent](https://docs.aws.amazon.com/security-ir/latest/userguide/ai-investigative-agent.html)
- [Amazon GuardDuty Investigation](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty-investigation.html)
- [AWS DevOps Agent](https://aws.amazon.com/devops-agent/)
