# Step 06 - Environment Validation

## Objective

Confirm that all required tools and AWS connectivity
are operational before attending class.

## 1. Verify local tools

Execute each command individually.

```bash
git --version
aws --version
docker --version
docker buildx version
kubectl version --client
eksctl version
helm version --short
gh --version
jq --version
```

## 2. Verify Docker Engine

```bash
docker info
docker ps
docker run --rm hello-world
```

## 3. Verify AWS authentication

```bash
aws sso login --profile classroom

export AWS_PROFILE=classroom
export AWS_REGION=us-west-2
export AWS_DEFAULT_REGION=us-west-2
```

```bash
aws sts get-caller-identity
```

Verify the AWS account ID.

## 4. Verify AWS connectivity

```bash
aws eks list-clusters

aws ecr describe-repositories \
  --query 'repositories[*].repositoryName'
```

Empty results are acceptable.

## 5. Verify GitHub repository

From the training repository:

```bash
pwd
git status
git remote -v
```

For authenticated GitHub exercises:

```bash
gh auth status
```

## 6. Execute the automated validation script

From the root of the EKS2-Demos repository:

```bash
bash 00-Pre-Class-Setup/validate-environment.sh
```

The script checks:

- Required command-line tools
- Docker daemon connectivity
- Docker Buildx
- AWS authentication
- AWS EKS API connectivity
- AWS ECR API connectivity
- Git repository configuration

The script does not create AWS infrastructure.

GitHub authentication is optional for public repository access.

## 7. Expected result

All required validation checks should display PASS.

If a required check displays FAIL, return to the
corresponding installation section.

## 8. Final readiness checklist

- [ ] Git is operational
- [ ] Training repository is cloned
- [ ] AWS CLI is operational
- [ ] AWS authentication is successful
- [ ] Correct AWS account is verified
- [ ] Docker Engine is running
- [ ] Docker hello-world executes successfully
- [ ] Docker Buildx is operational
- [ ] kubectl is operational
- [ ] eksctl is operational
- [ ] Helm is operational
- [ ] Environment validation script passes

## Optional: AI-Assisted Development

Claude Code is optional and is not required for the
Amazon EKS classroom exercises.

Official installation instructions:

https://code.claude.com/docs/en/setup

If authorized by your organization, install it using:

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

Configure the PATH if required:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

Verify:

```bash
claude --version
```

Never allow AI development tools to access unauthorized
AWS accounts, credentials, or production resources.

## Congratulations

Your pre-class environment setup is complete.

Do not provision AWS infrastructure until instructed.

[Return to Pre-Class Setup](README.md)
