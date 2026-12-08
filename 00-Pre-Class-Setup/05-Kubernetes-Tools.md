# Step 05 - Kubernetes Tools

## Objective

Install the command-line tools required to provision,
manage, and operate Amazon EKS clusters.

## Tools

| Tool | Purpose |
|------|---------|
| kubectl | Interact with the Kubernetes API |
| eksctl | Provision and manage Amazon EKS infrastructure |
| Helm | Package and deploy Kubernetes applications |
| jq | Process JSON output |
| envsubst | Substitute environment variables in templates |
| Make | Automate repetitive development tasks |
| tree | Display project directory structure |

The following installation commands target x86_64 Linux.

## 1. Install kubectl

The training targets Kubernetes 1.35.

```bash
cd /tmp

KUBECTL_VERSION=$(curl -fsSL \
  https://dl.k8s.io/release/stable-1.35.txt)

curl -fsSLO \
  "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/amd64/kubectl"

curl -fsSLO \
  "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/amd64/kubectl.sha256"
```

Verify the downloaded binary:

```bash
echo "$(cat kubectl.sha256)  kubectl" | sha256sum --check
```

Expected output:

kubectl: OK

Only proceed if checksum validation succeeds.

Install:

```bash
sudo install -m 0755 kubectl /usr/local/bin/kubectl

rm kubectl kubectl.sha256
```

Verify:

```bash
kubectl version --client
```

Instructor's tested version: v1.35.11

The kubectl client should be within one minor version
of the Kubernetes API server.

Official documentation:

https://kubernetes.io/docs/tasks/tools/install-kubectl-linux/

## 2. Install eksctl

Download the current eksctl release:

```bash
cd /tmp

curl -fsSL \
  "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_Linux_amd64.tar.gz" \
  -o eksctl_Linux_amd64.tar.gz
```

Download the release checksums:

```bash
curl -fsSL \
  "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_checksums.txt" \
  -o eksctl_checksums.txt
```

Verify the archive:

```bash
grep ' eksctl_Linux_amd64.tar.gz$' eksctl_checksums.txt \
  | sha256sum --check
```

Only proceed if checksum validation succeeds.

Extract and install:

```bash
tar xzf eksctl_Linux_amd64.tar.gz

sudo install -m 0755 eksctl /usr/local/bin/eksctl

rm eksctl eksctl_Linux_amd64.tar.gz eksctl_checksums.txt
```

Verify:

```bash
eksctl version
```

Instructor's tested version: 0.233.0

Official documentation:

https://eksctl.io/installation/

## 3. Install Helm 3

The training uses Helm 3.

Download the official installation script:

```bash
cd /tmp

curl -fsSL \
  https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 \
  -o get-helm-3
```

Review the script before executing it:

```bash
less get-helm-3
```

Press q to exit less.

Install Helm:

```bash
bash get-helm-3

rm get-helm-3
```

Verify:

```bash
helm version --short
```

Instructor's tested version: v3.22.2

Official documentation:

https://helm.sh/docs/intro/install/

## 4. Install supporting utilities

```bash
sudo apt update

sudo apt install -y \
  gh \
  jq \
  tree \
  gettext-base \
  make \
  curl \
  wget \
  unzip \
  ca-certificates
```

Verify:

```bash
gh --version
jq --version
tree --version
make --version
envsubst --version
```

## 5. Verify installed Kubernetes tools

```bash
kubectl version --client
eksctl version
helm version --short
```

No Kubernetes cluster is required for these commands.

## 6. Verify supported EKS Kubernetes versions

With a valid AWS CLI session:

```bash
aws eks describe-cluster-versions \
  --query 'clusterVersions[?status==`STANDARD_SUPPORT`].[clusterVersion,status]' \
  --output table
```

Verify that the Kubernetes version selected for the class
is available in your AWS region.

## Important

Do not create an EKS cluster yet.

Cluster provisioning will be demonstrated during class.

## Next Step

[Step 06 - Environment Validation](06-Environment-Validation.md)
