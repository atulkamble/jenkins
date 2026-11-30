# Introduction to Jenkins, Installing Jenkins and Lab Setup & Jenkins Dashboard Overview

## What is Jenkins?

Jenkins is an open-source automation server that runs software build, test, and delivery tasks.

## Features and advantages of Jenkins in CI/CD pipelines.

- **Automated builds and tests** give developers feedback when code changes.
- **Plugins** connect Jenkins to Git, GitHub, credentials, and build tools.
- **Pipeline as code** stores repeatable workflows in a Jenkinsfile that teams can review in Git.
- **Build history** records each run with its result, logs, and archived artifacts.

## Overview of continuous integration and continuous delivery concepts.

- **Continuous integration (CI)** means merging small changes frequently and verifying them with automated builds and tests.
- **Continuous delivery (CD)** keeps verified changes ready to release. A production release can require approval.

## Jenkins installation

On an Ubuntu 24.04 VM, run these commands with a user that has sudo access.

~~~bash
sudo apt-get update
sudo apt-get install -y git wget fontconfig openjdk-21-jre
sudo install -d -m 0755 /etc/apt/keyrings
sudo wget -qO /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo 'deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/' \
  | sudo tee /etc/apt/sources.list.d/jenkins.list >/dev/null
sudo apt-get update
sudo apt-get install -y jenkins
sudo systemctl enable --now jenkins
sudo systemctl is-active jenkins
~~~

You can run the same steps with [install-jenkins-ubuntu.sh](install-jenkins-ubuntu.sh) using `sudo bash install-jenkins-ubuntu.sh`. The service check should print `active`. If startup fails, run `sudo journalctl -u jenkins -n 50 --no-pager`.

[Official Jenkins Linux installation guide](https://www.jenkins.io/doc/book/installing/linux/)

## Setting up the lab environment for practical sessions.

Use a dedicated Ubuntu 24.04 VM with at least 4 GB RAM and 20 GB of free disk space. Allow outbound access to Ubuntu package repositories, Jenkins package and plugin servers, and GitHub.

For a remote VM, allow SSH from your IP and forward the Jenkins port. Run this on your computer with your SSH username and VM address. Keep the session open.

~~~bash
ssh -L 8080:127.0.0.1:8080 ubuntu@YOUR_VM_IP
~~~

1. Open [http://localhost:8080](http://localhost:8080).
2. On the VM, run `sudo cat /var/lib/jenkins/secrets/initialAdminPassword`. Paste the value into **Unlock Jenkins**.
3. Select **Install suggested plugins**, create your admin user, and finish setup.
4. Use the built-in node for these trusted lab jobs. If a build stays queued because there are no executors, open **Manage Jenkins → Nodes → Built-In Node → Configure** and set **Number of executors** to `1` on this dedicated lab VM.

## Navigating the Jenkins UI.

| Where to look | What it shows |
| --- | --- |
| **New Item** | Create a job, such as a Freestyle project or Pipeline. |
| **Build Queue** | Jobs waiting for an executor to become available. |
| **Build Executor Status** | Executors running builds on Jenkins nodes. |
| **Job page → Build History → build number** | An individual build, its result, Console Output, and any archived artifacts. |
| **Manage Jenkins** | System settings, plugins, credentials, and nodes. |

## Understanding jobs, builds, and pipelines.

A **job** is a saved automation task. A **build** is one execution of a job, such as `#1`. A **pipeline** is a job whose workflow is defined as a series of stages and steps. A **workspace** is the directory where Jenkins checks out files and runs the build.

Next → [Create a Freestyle job](../module-02-jobs-builds/README.md)
