# Step 03 - AWS CLI and Authentication

## Objective

Install AWS CLI version 2 and establish secure access to
the designated AWS training account.

## 1. Verify whether AWS CLI is already installed

```bash
aws --version
```

If AWS CLI version 2 is already installed, skip installation.

## 2. Install AWS CLI version 2

The following commands are for x86_64 Linux systems.

```bash
cd /tmp

curl -fsSL \
  "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" \
  -o awscliv2.zip

unzip -q awscliv2.zip

sudo ./aws/install
```

For ARM64 Linux, use the ARM64 installer:

https://awscli.amazonaws.com/awscli-exe-linux-aarch64.zip

AWS CLI installation documentation:

https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html

## 3. Verify installation

```bash
aws --version
which aws
```

Expected result: aws-cli/2.x.x

## 4. Configure AWS IAM Identity Center

The instructor recommends temporary credentials through
AWS IAM Identity Center instead of long-lived access keys.

```bash
aws configure sso --profile classroom
```

Enter the information supplied by your instructor or
AWS administrator.

| Setting | Value |
|---------|-------|
| SSO session name | classroom |
| SSO start URL | Provided by administrator |
| SSO region | Provided by administrator |
| Registration scopes | Accept default unless instructed |
| AWS account | Assigned training account |
| Permission set | Assigned training permission set |
| Default region | us-west-2, unless instructed otherwise |
| Output format | json |
| Profile name | classroom |

The SSO region and workload region may be different.

Do not guess your organization's SSO start URL or region.

## 5. Authenticate

```bash
aws sso login --profile classroom
```

Complete authentication in your browser.

If browser authentication does not open correctly inside WSL:

```bash
aws sso login --profile classroom --use-device-code
```

Follow the displayed instructions.

## 6. Verify configured profiles

```bash
aws configure list-profiles
```

Expected output should include:

classroom

## 7. Configure environment variables

```bash
export AWS_PROFILE=classroom
export AWS_REGION=us-west-2
export AWS_DEFAULT_REGION=us-west-2
```

These variables apply to the current shell session.

## 8. Verify AWS identity

```bash
aws sts get-caller-identity
```

Verify that the returned account ID belongs to your
designated AWS training account.

Do not proceed using an unauthorized or production account.

## 9. Retrieve the account ID dynamically

```bash
export AWS_ACCOUNT_ID=$(aws sts get-caller-identity \
  --query Account --output text)

echo "$AWS_ACCOUNT_ID"
```

Verify that a valid 12-digit account ID is returned.

## 10. Configure the ECR registry address

```bash
export ECR_REGISTRY="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"

echo "$ECR_REGISTRY"
```

No ECR repository is created by this command.

## 11. Verify AWS service connectivity

```bash
aws eks list-clusters

aws ecr describe-repositories \
  --query 'repositories[*].repositoryName'
```

An empty list is acceptable.

If you receive AccessDenied, verify your assigned permission set
with the instructor or AWS administrator.

## 12. Troubleshooting expired sessions

If your AWS SSO session expires:

```bash
aws sso login --profile classroom
```

Then verify:

```bash
aws sts get-caller-identity
```

## Security Requirements

- Never use the AWS root user for classroom exercises.
- Never publish AWS credentials or session tokens.
- Never copy the ~/.aws directory into GitHub.
- Use only your designated training account.
- Follow your organization's IAM and security requirements.

## Next Step

[Step 04 - Docker](04-Docker.md)
