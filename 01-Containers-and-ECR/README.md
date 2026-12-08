# Module 01 - Container Development and Amazon ECR

## Objectives

- Understand Dockerfiles, images, and containers
- Build a containerized Python application
- Run and test containers locally
- Configure runtime environment variables
- Create an Amazon ECR repository
- Introduce infrastructure as code using CloudFormation
- Tag, push, and pull container images
- Understand container security and image versioning

## Prerequisites

Complete Module 00 before beginning this demonstration.

[Pre-Class Environment Setup](../00-Pre-Class-Setup/README.md)

Execute all commands from the repository root unless
otherwise instructed.

## 1. Review the application

```bash
cat application/app.py
cat application/requirements.txt
cat application/Dockerfile
cat application/.dockerignore
```

## 2. Build the container image

```bash
docker build -t orders-api:v1 ./application
```

## 3. Inspect the image

```bash
docker images
docker image inspect orders-api:v1
docker history orders-api:v1
```

## 4. Run the application

```bash
docker run -d \
  --name orders-api \
  -p 127.0.0.1:8080:8080 \
  orders-api:v1
```

## 5. Verify the application

```bash
docker ps
docker logs orders-api

curl -s http://localhost:8080/ | jq
curl -s http://localhost:8080/health | jq
curl -s http://localhost:8080/ready | jq
curl -s http://localhost:8080/orders | jq
```

## 6. Inspect the running container

```bash
docker inspect orders-api
docker stats --no-stream orders-api
docker exec orders-api id
docker exec orders-api printenv
docker exec -it orders-api /bin/sh
```

Inside the container:

```bash
whoami
pwd
ls -la
exit
```

## 7. Demonstrate runtime configuration

```bash
docker stop orders-api
docker rm orders-api

docker run -d \
  --name orders-api \
  -p 127.0.0.1:8080:8080 \
  -e APP_ENV=development \
  orders-api:v1

curl -s http://localhost:8080/ | jq
```

Clean up:

```bash
docker stop orders-api
docker rm orders-api
```

## 8. Authenticate with AWS

```bash
aws sso login --profile classroom

export AWS_PROFILE=classroom
export AWS_REGION=us-west-2
export AWS_DEFAULT_REGION=us-west-2

export ECR_REPO=orders-api
export IMAGE_TAG=v1

export AWS_ACCOUNT_ID=$(aws sts get-caller-identity \
  --query Account --output text)

export ECR_REGISTRY="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"

export ECR_URI="${ECR_REGISTRY}/${ECR_REPO}"
```

Verify your assigned AWS account:

```bash
aws sts get-caller-identity
echo "$ECR_URI"
```

## 9. Check existing repositories

```bash
aws ecr describe-repositories \
  --repository-names "$ECR_REPO"
```

If the repository already exists, do not create it again.

## 10. Create the ECR repository

Choose only one of the following approaches.

### Option A - AWS CLI

```bash
aws ecr create-repository \
  --repository-name "$ECR_REPO" \
  --image-tag-mutability IMMUTABLE \
  --image-scanning-configuration scanOnPush=true \
  --encryption-configuration encryptionType=AES256
```

### Option B - CloudFormation

Review the infrastructure template:

```bash
cat 01-Containers-and-ECR/cloudformation/ecr.yaml
```

Validate:

```bash
aws cloudformation validate-template \
  --template-body \
  file://01-Containers-and-ECR/cloudformation/ecr.yaml
```

Deploy:

```bash
aws cloudformation deploy \
  --template-file 01-Containers-and-ECR/cloudformation/ecr.yaml \
  --stack-name classroom-ecr \
  --parameter-overrides RepositoryName="$ECR_REPO"
```

Verify:

```bash
aws cloudformation describe-stacks \
  --stack-name classroom-ecr \
  --query 'Stacks[0].Outputs' \
  --output table
```

## 11. Authenticate Docker with ECR

```bash
aws ecr get-login-password \
  --region "$AWS_REGION" \
  | docker login \
      --username AWS \
      --password-stdin "$ECR_REGISTRY"
```

## 12. Tag and push the image

```bash
docker tag orders-api:v1 "${ECR_URI}:v1"

docker push "${ECR_URI}:v1"
```

Image tags are immutable. If v1 already exists, inspect
the existing image before publishing a new version.

## 13. Verify the image

```bash
aws ecr list-images \
  --repository-name "$ECR_REPO"

aws ecr describe-images \
  --repository-name "$ECR_REPO" \
  --output table
```

Inspect security scan findings when available:

```bash
aws ecr describe-image-scan-findings \
  --repository-name "$ECR_REPO" \
  --image-id imageTag=v1
```

## 14. Pull and test the ECR image

```bash
docker image rm "${ECR_URI}:v1"
docker image rm orders-api:v1

docker pull "${ECR_URI}:v1"

docker run -d \
  --name orders-api-ecr \
  -p 127.0.0.1:8080:8080 \
  "${ECR_URI}:v1"

curl -s http://localhost:8080/ | jq
```

## 15. Stop the local container

```bash
docker stop orders-api-ecr
docker rm orders-api-ecr
```

Do not delete the ECR repository or image.

They will be used in subsequent Kubernetes demonstrations.

## Completion Checklist

- [ ] Application source code reviewed
- [ ] Dockerfile reviewed
- [ ] Container image built successfully
- [ ] Application endpoints tested
- [ ] Non-root container execution verified
- [ ] Runtime configuration demonstrated
- [ ] ECR repository created
- [ ] Docker authenticated with ECR
- [ ] Image pushed successfully
- [ ] Image pulled successfully
- [ ] Downloaded image tested successfully

## Next Module

Amazon EKS Fundamentals and Cluster Provisioning.
