# Step 04 - Docker Engine and Buildx

## Objective

Install and validate Docker for building, running,
tagging, and publishing container images.

## Installation Options

There are two supported approaches:

1. Native Docker Engine inside WSL Ubuntu.
2. Docker Desktop on Windows with WSL integration.

The instructor uses native Docker Engine inside WSL.

Choose one approach. Do not install both engines unnecessarily.

## Option A - Native Docker Engine

### 1. Update Ubuntu packages

```bash
sudo apt update
```

### 2. Install Docker Engine

```bash
sudo apt install -y docker.io
```

### 3. Enable and start Docker

```bash
sudo systemctl enable --now docker
```

Verify service status:

```bash
sudo systemctl status docker --no-pager
```

Expected result:

Active: active (running)

### 4. Configure Docker group membership

```bash
sudo usermod -aG docker "$USER"
```

Activate the new group membership:

```bash
newgrp docker
```

Membership in the Docker group effectively provides
root-level privileges on the Linux environment.

### 5. Troubleshooting: newgrp command not found

Some Ubuntu installations do not include newgrp by default.

If the command is unavailable, install:

```bash
sudo apt install -y util-linux-extra
```

Then execute:

```bash
newgrp docker
```

This issue was encountered and resolved successfully
in the instructor's Ubuntu 26.04 environment.

Alternatively, restart WSL from Windows PowerShell:

```powershell
wsl --shutdown
```

Then reopen Ubuntu.

### 6. Verify group membership

```bash
groups
```

The output should include docker.

### 7. Verify Docker

```bash
docker --version
docker info
docker ps
```

Both Docker Client and Server information should be available.

### 8. Run the first container

```bash
docker run --rm hello-world
```

Expected output:

Hello from Docker!

This verifies:

- Docker client connectivity
- Docker daemon operation
- Docker Hub connectivity
- Container image downloading
- Container creation and execution

### 9. Install Docker Buildx

```bash
sudo apt install -y docker-buildx
```

Verify:

```bash
docker buildx version
```

If your Ubuntu release does not provide docker-buildx,
use the installation method documented for your Docker distribution.

## Option B - Docker Desktop

If Docker Desktop is already installed on Windows:

1. Start Docker Desktop.
2. Open Settings.
3. Navigate to Resources.
4. Select WSL Integration.
5. Enable integration for your Ubuntu distribution.
6. Apply changes and restart Docker Desktop.

From WSL, verify:

```bash
docker --version
docker info
docker buildx version
docker run --rm hello-world
```

Skip native Docker Engine installation if this works.

## Authenticate Docker with Amazon ECR

This step requires a working AWS CLI session and ECR permissions.

```bash
export AWS_PROFILE=classroom
export AWS_REGION=us-west-2
export AWS_DEFAULT_REGION=us-west-2

export AWS_ACCOUNT_ID=$(aws sts get-caller-identity \
  --query Account --output text)

export ECR_REGISTRY="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"
```

Verify the account ID before continuing.

```bash
aws sts get-caller-identity
echo "$ECR_REGISTRY"
```

Authenticate:

```bash
aws ecr get-login-password --region "$AWS_REGION" \
  | docker login \
      --username AWS \
      --password-stdin "$ECR_REGISTRY"
```

Expected output:

Login Succeeded

ECR authentication tokens are valid for 12 hours.

This command does not create an ECR repository.

Docker may warn that credentials are stored unencrypted
when no credential helper is configured.

Never commit ~/.docker/config.json or other credential files.

## Common Troubleshooting

### Cannot connect to the Docker daemon

For native Docker Engine:

```bash
sudo systemctl start docker
sudo systemctl status docker --no-pager
```

If systemctl is unavailable, verify that systemd is enabled
in your WSL distribution.

### Permission denied on Docker socket

```bash
sudo usermod -aG docker "$USER"
newgrp docker
```

Do not make the Docker socket world-writable.

### Inspect downloaded images

```bash
docker images
```

### Inspect running containers

```bash
docker ps
```

### Inspect all containers

```bash
docker ps -a
```

## Instructor's Tested Versions

Docker Engine: 29.1.3

Docker Buildx: 0.30.1

## Next Step

[Step 05 - Kubernetes Tools](05-Kubernetes-Tools.md)
