# Step 02 - Git and GitHub

## Objective

Install Git, configure your identity, and clone the
Amazon EKS training repository.

## 1. Install Git

```bash
sudo apt update
sudo apt install -y git
```

Verify:

```bash
git --version
```

## 2. Configure your Git identity

Replace the example values with your own name and email.

```bash
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"
git config --global init.defaultBranch main
```

Verify:

```bash
git config --global user.name
git config --global user.email
```

Use your own identity, not the instructor's identity.

## 3. Install GitHub CLI

GitHub CLI is recommended for students who will perform
GitHub authentication, repository management, or CI/CD exercises.

```bash
sudo apt install -y gh
```

Verify:

```bash
gh --version
```

## 4. Authenticate with GitHub

Authentication is optional when cloning a public repository.

For authenticated GitHub operations:

```bash
gh auth login
```

Select:

| Question | Answer |
|----------|--------|
| Account | GitHub.com |
| Git protocol | HTTPS |
| Authenticate Git | Yes |
| Authentication method | Login with a web browser |

## Troubleshooting: Browser does not open

WSL may display the following error:

Failed opening a web browser

This does not mean authentication has failed.

Open the following address manually in your Windows browser:

https://github.com/login/device

Enter the temporary device code displayed in your terminal
and complete authentication.

Never share your authentication codes or tokens.

## 5. Configure Git credential integration

```bash
gh auth setup-git
gh auth status
```

Verify the authenticated GitHub username:

```bash
gh api user --jq .login
```

If GitHub CLI warns that credentials are stored in plain text,
a secure credential store is not available.

Use an approved secure credential helper when possible.
Never copy GitHub credential files into the training repository.

## 6. Clone the training repository

Choose a project location.

### Option A - Native WSL filesystem

```bash
mkdir -p ~/Projects
cd ~/Projects

git clone https://github.com/mansouriamn/EKS2-Demos.git

cd EKS2-Demos
```

### Option B - Existing Windows project folder

Replace YOUR_USERNAME with your Windows username.

```bash
cd /mnt/c/Users/YOUR_USERNAME/Documents/Projects
git clone https://github.com/mansouriamn/EKS2-Demos.git
cd EKS2-Demos
```

### Option C - Clone into an existing empty directory

If you already created an empty EKS2-Demos folder:

```bash
cd /path/to/EKS2-Demos

git clone https://github.com/mansouriamn/EKS2-Demos.git .
```

The dot instructs Git to clone into the current directory.

Do not use this command if the directory contains existing files.

Choose only one of the three cloning options.

## 7. Verify the repository

```bash
pwd
git status
git remote -v
git branch -a
ls -la
```

Expected remote repository:

https://github.com/mansouriamn/EKS2-Demos.git

## 8. Open the project

```bash
code .
```

## 9. Download future classroom updates

Before each class, check that your working tree is clean.

```bash
git status
git pull --ff-only
```

Do not discard local changes without reviewing them.

## Student Contribution Policy

Students can clone and read the public repository.

Students who want to push their own changes should create
a fork under their personal GitHub account.

Do not attempt to push changes directly to the instructor's
repository unless contributor access has been granted.

## Next Step

[Step 03 - AWS CLI and SSO](03-AWS-CLI-and-SSO.md)
