# Module 00 - Pre-Class Environment Setup

## Objective

Prepare a fully functional development environment for Amazon EKS,
Kubernetes, containers, AWS CLI, and DevOps demonstrations.

Complete this module before attending class.

Estimated completion time: 45-90 minutes.

## Prerequisites

- Windows 11 computer with WSL 2 support
- Administrator access to install software
- Internet connectivity
- Visual Studio Code
- An AWS training account or authorized AWS access
- A GitHub account if contributing code or completing GitHub exercises

Linux and macOS users may skip Windows-specific instructions
and install the equivalent tools for their operating system.

## Instructions

Complete the following sections in order.

| Step | Instructions |
|------|--------------|
| 01 | [WSL and Visual Studio Code](01-WSL-and-VSCode.md) |
| 02 | [Git and GitHub](02-Git-and-GitHub.md) |
| 03 | [AWS CLI and SSO](03-AWS-CLI-and-SSO.md) |
| 04 | [Docker Engine and Buildx](04-Docker.md) |
| 05 | [Kubernetes Tools](05-Kubernetes-Tools.md) |
| 06 | [Environment Validation](06-Environment-Validation.md) |

## Instructor's Tested Environment

The following versions were successfully installed in the
instructor's environment on December 7, 2026.

| Component | Tested Version |
|-----------|----------------|
| Ubuntu WSL 2 | 26.04.1 LTS |
| Architecture | x86_64 / AMD64 |
| Git | 2.53.0 |
| AWS CLI | 2.43.4 |
| Docker Engine | 29.1.3 |
| Docker Buildx | 0.30.1 |
| kubectl | 1.35.11 |
| Kustomize | 5.7.1 |
| eksctl | 0.233.0 |
| Helm | 3.22.2 |
| GitHub CLI | 2.46.0 |
| jq | 1.8.1 |
| Make | 4.4.1 |
| tree | 2.3.1 |

Exact patch versions may differ when students install the tools.

The Kubernetes client version must be compatible with the
Kubernetes version used by the instructor.

## Completion Criteria

- [ ] WSL 2 and Ubuntu are operational
- [ ] Visual Studio Code is installed
- [ ] Git is installed
- [ ] Training repository is cloned
- [ ] AWS CLI version 2 is installed
- [ ] AWS authentication is successful
- [ ] Correct AWS account and region are verified
- [ ] Docker daemon is running
- [ ] Docker hello-world container runs successfully
- [ ] Docker Buildx is installed
- [ ] kubectl is installed
- [ ] eksctl is installed
- [ ] Helm is installed
- [ ] Environment validation script completes successfully

## Important

This module does not require creating an EKS cluster,
EC2 instances, ECR repositories, or other billable AWS infrastructure.
