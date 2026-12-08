#!/usr/bin/env bash

set -o pipefail

PASS=0
FAIL=0

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[0;33m'
NC='\033[0m'

check() {
    local description="$1"
    shift

    if "$@" >/dev/null 2>&1; then
        printf "${GREEN}[PASS]${NC} %s\n" "$description"
        PASS=$((PASS + 1))
    else
        printf "${RED}[FAIL]${NC} %s\n" "$description"
        FAIL=$((FAIL + 1))
    fi
}

echo "=================================================="
echo " Amazon EKS - Pre-Class Environment Validation"
echo "=================================================="
echo

echo "Operating System:"
uname -sr
echo "Architecture: $(uname -m)"
echo

echo "----- Required Tools -----"

check "Git" git --version
check "AWS CLI" aws --version
check "Docker CLI" docker --version
check "Docker Buildx" docker buildx version
check "kubectl" kubectl version --client
check "eksctl" eksctl version
check "Helm" helm version --short
check "GitHub CLI" gh --version
check "jq" jq --version
check "Make" make --version
check "tree" tree --version
check "envsubst" envsubst --version

echo
echo "----- Docker Validation -----"

check "Docker daemon connectivity" docker info
check "Docker container listing" docker ps

echo
echo "----- AWS Validation -----"

export AWS_PROFILE="${AWS_PROFILE:-classroom}"
export AWS_REGION="${AWS_REGION:-us-west-2}"
export AWS_DEFAULT_REGION="$AWS_REGION"
export AWS_PAGER=""

echo "AWS Profile: $AWS_PROFILE"
echo "AWS Region:  $AWS_REGION"

check "AWS authentication" aws sts get-caller-identity
check "Amazon EKS API connectivity" aws eks list-clusters
check "Amazon ECR API connectivity" aws ecr describe-repositories

echo
echo "----- Git Validation -----"

check "Inside a Git repository" git rev-parse --is-inside-work-tree
check "Git remote origin configured" git remote get-url origin

echo
echo "----- Optional Authentication -----"

if gh auth status >/dev/null 2>&1; then
    printf "${GREEN}[INFO]${NC} GitHub authenticated\n"
else
    printf "${YELLOW}[INFO]${NC} GitHub authentication not configured\n"
    echo "       Authentication is optional for public repositories."
fi

if command -v claude >/dev/null 2>&1; then
    printf "${GREEN}[INFO]${NC} Claude Code installed\n"
else
    printf "${YELLOW}[INFO]${NC} Claude Code not installed (optional)\n"
fi

echo
echo "=================================================="
echo " Validation Summary"
echo "=================================================="

printf "${GREEN}Passed: %s${NC}\n" "$PASS"
printf "${RED}Failed: %s${NC}\n" "$FAIL"

echo

if [ "$FAIL" -eq 0 ]; then
    printf "${GREEN}ENVIRONMENT READY${NC}\n"
    echo "Manually verify your AWS account ID and run hello-world."
    exit 0
else
    printf "${RED}ENVIRONMENT REQUIRES ATTENTION${NC}\n"
    echo "Review the failed checks before attending class."
    exit 1
fi
