# IAM — Users, Groups, and Policies

Identity and Access Management (IAM) controls *who* can do *what* in an
AWS account.

- **Users** — individual identities (people or services).
- **Groups** — collections of users that share permissions.
- **Roles** — temporary permissions assumed by services or trusted
  principals (no long-lived credentials).
- **Policies** — JSON documents that define allowed/denied actions.

Best practice: never use the root account day-to-day. Create IAM users
(or better, roles with federated/SSO access), assign least-privilege
policies, and enable MFA.

## Create a group with a scoped policy

Rather than attaching broad managed policies like `AmazonEC2FullAccess`,
`ec2-readonly-policy.json` in this folder shows a **least-privilege**
example: read-only EC2 access instead of full access.

```bash
# Create the group
aws iam create-group --group-name developers

# Attach a least-privilege policy (see ec2-readonly-policy.json)
aws iam put-group-policy \
  --group-name developers \
  --policy-name EC2ReadOnly \
  --policy-document file://ec2-readonly-policy.json
```

## Create a user and add to the group

```bash
aws iam create-user --user-name jdoe

aws iam add-user-to-group --user-name jdoe --group-name developers

# Optional: allow console access
aws iam create-login-profile --user-name jdoe --password-reset-required --password '<temp-password>'
```

## Cleanup (order matters)

```bash
aws iam remove-user-from-group --user-name jdoe --group-name developers
aws iam delete-login-profile --user-name jdoe
aws iam delete-user --user-name jdoe

aws iam delete-group-policy --group-name developers --policy-name EC2ReadOnly
aws iam delete-group --group-name developers
```

## Notes

- Prefer roles over long-lived access keys wherever possible (e.g. EC2
  instance profiles, GitHub OIDC for CI/CD) — nothing to leak or rotate.
- Enable MFA on every human user, especially anything with console access.
- Scope policies to specific actions/resources instead of `*:*` or
  full-service managed policies once you're past the learning stage.
