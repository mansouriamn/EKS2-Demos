# Step 01 - Install WSL and Visual Studio Code

## Objective

Create a Linux development environment on Windows using
Windows Subsystem for Linux (WSL 2).

## 1. Install WSL

Open Windows PowerShell as Administrator.

```powershell
wsl --install
```

Restart Windows if prompted.

To view available Linux distributions:

```powershell
wsl --list --online
```

To install Ubuntu explicitly:

```powershell
wsl --install -d Ubuntu
```

Skip this command if Ubuntu was already installed.

## 2. Verify WSL

From PowerShell:

```powershell
wsl --version
wsl --list --verbose
```

Verify that Ubuntu is using WSL version 2.

## 3. Start Ubuntu

```powershell
wsl -d Ubuntu
```

If your distribution has a different name, use the name
displayed by wsl --list --verbose.

Create your Linux username and password when prompted.

## 4. Update Ubuntu

All remaining commands in this guide should be executed
inside the Ubuntu terminal.

```bash
sudo apt update
sudo apt upgrade -y
```

Install foundational utilities:

```bash
sudo apt install -y \
  git \
  curl \
  unzip \
  wget \
  jq \
  ca-certificates \
  gettext-base \
  tree \
  make
```

## 5. Verify the operating system

```bash
cat /etc/os-release
uname -m
uname -r
pwd
whoami
```

The instructor's environment uses x86_64 architecture.

ARM64 users must download ARM64 versions of the tools
instead of AMD64 versions.

## 6. Install Visual Studio Code

Download and install Visual Studio Code on Windows:

https://code.visualstudio.com/

Install the Microsoft WSL extension:

https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-wsl

## 7. Understand Windows and Linux paths

Windows drives are accessible inside WSL through /mnt.

Example Windows path:

C:\Users\YOUR_USERNAME\Documents\Projects

Equivalent WSL path:

/mnt/c/Users/YOUR_USERNAME/Documents/Projects

To find your Windows username:

```bash
ls /mnt/c/Users
```

You may store your training files on Windows or inside WSL.

For native Linux storage:

```bash
mkdir -p ~/Projects
cd ~/Projects
```

Native WSL storage generally provides better performance
for Linux development tools.

## 8. Open VS Code from WSL

```bash
code .
```

The first execution may install the VS Code Server component.

If code is unavailable, install VS Code on Windows and
verify that its command-line launcher is available.

## 9. Verify your environment

```bash
pwd
git --version
curl --version
jq --version
```

## Troubleshooting

If a WSL restart is required, execute the following
from Windows PowerShell:

```powershell
wsl --shutdown
```

This stops all running WSL distributions and their processes.

Reopen Ubuntu or your VS Code WSL terminal afterward.

## Next Step

[Step 02 - Git and GitHub](02-Git-and-GitHub.md)
