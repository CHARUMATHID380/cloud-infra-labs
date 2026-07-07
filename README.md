# Cloud Labs

Hands-on labs covering core Azure, AWS, Linux, Git, and workflow-automation
skills — provisioning infrastructure, hosting a static site, and building a
simple AI agent.

Each folder is self-contained: a short write-up plus runnable
scripts/templates, not just screenshots.

| Folder | What it covers |
|---|---|
| [`azure-vm/`](./azure-vm) | Provisioning an Azure VM via Bicep + Azure CLI |
| [`aws-static-site/`](./aws-static-site) | Hosting a static website on S3 (CLI + CloudFormation) |
| [`aws-iam/`](./aws-iam) | IAM users, groups, and least-privilege policies |
| [`linux-commands/`](./linux-commands) | Core Linux file/directory commands cheatsheet |
| [`git-commands/`](./git-commands) | Core Git workflow cheatsheet |
| [`ai-agent-n8n/`](./ai-agent-n8n) | Building a conversational AI agent in n8n (Gemini + memory) |

## Why these labs

Cloud platforms are usually taught by clicking through a console. The goal
here was to redo each task as code — Bicep/CloudFormation templates and CLI
scripts — so the steps are reviewable and repeatable instead of a one-time
click-through.

## Prerequisites

- [Azure CLI](https://learn.microsoft.com/cli/azure/install-azure-cli) + an Azure subscription
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) + an AWS account
- Git
- An [n8n](https://n8n.io) account (cloud or self-hosted) and a Google AI Studio API key for the agent lab
