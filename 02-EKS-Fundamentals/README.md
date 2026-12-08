# Module 02 - Amazon EKS Fundamentals

## Objectives

- Understand the Amazon EKS control plane and data plane
- Review EKS cluster configuration
- Provision an EKS cluster using eksctl
- Understand the CloudFormation resources created by eksctl
- Configure Kubernetes authentication
- Verify cluster and worker node health

## Prerequisites

Complete Module 01 - Containers and ECR.

## 1. Authenticate with AWS

```bash
aws sso login --profile classroom

export AWS_PROFILE=classroom
export AWS_REGION=us-west-2
export AWS_DEFAULT_REGION=us-west-2
export CLUSTER_NAME=eks-class

aws sts get-caller-identity
```

Verify that you are using your designated training account.

## 2. Review the cluster configuration

```bash
cat 02-EKS-Fundamentals/cluster.yaml
```

## 3. Verify supported EKS versions

```bash
aws eks describe-cluster-versions \
  --query 'clusterVersions[?status==`STANDARD_SUPPORT`].[clusterVersion,status]' \
  --output table
```

## 4. Check existing clusters

```bash
aws eks list-clusters
```

Do not create a duplicate cluster.

## 5. Validate the configuration

```bash
eksctl create cluster \
  -f 02-EKS-Fundamentals/cluster.yaml \
  --dry-run
```

## 6. Create the cluster

WARNING: This step creates billable AWS infrastructure.

Only execute when instructed.

```bash
eksctl create cluster \
  -f 02-EKS-Fundamentals/cluster.yaml
```

## 7. Inspect CloudFormation stacks

```bash
eksctl utils describe-stacks \
  --cluster "$CLUSTER_NAME" \
  --region "$AWS_REGION"
```

## 8. Configure kubectl

```bash
aws eks update-kubeconfig \
  --name "$CLUSTER_NAME" \
  --region "$AWS_REGION" \
  --profile "$AWS_PROFILE" \
  --alias classroom
```

## 9. Verify Kubernetes access

```bash
kubectl config current-context
kubectl cluster-info
kubectl get nodes -o wide
kubectl get namespaces
kubectl get pods -A
kubectl get svc -A
```

## 10. Verify EKS add-ons

```bash
aws eks list-addons \
  --cluster-name "$CLUSTER_NAME"
```

## 11. Verify managed node groups

```bash
eksctl get nodegroup \
  --cluster "$CLUSTER_NAME"
```

## 12. Verify resource metrics

```bash
kubectl top nodes
kubectl top pods -A
```

Metrics may take several minutes to become available.

## Completion Criteria

- [ ] Cluster configuration validated
- [ ] EKS cluster status is ACTIVE
- [ ] Worker nodes are Ready
- [ ] Kubernetes authentication works
- [ ] System pods are healthy
- [ ] Required add-ons are operational
- [ ] Metrics Server is operational

## Cleanup

Only delete the cluster when instructed.

```bash
eksctl delete cluster \
  -f 02-EKS-Fundamentals/cluster.yaml \
  --wait
```

The ECR repository is independent of the EKS cluster
and must be managed separately.
