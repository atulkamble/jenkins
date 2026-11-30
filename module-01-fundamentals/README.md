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

After connecting to your [Amazon Linux 2023 EC2 instance](#setting-up-the-lab-environment-for-practical-sessions), run these commands to install Jenkins LTS with Amazon Corretto 21.

~~~bash
sudo dnf install -y git wget fontconfig java-21-amazon-corretto
sudo wget -qO /etc/yum.repos.d/jenkins.repo \
    https://pkg.jenkins.io/rpm-stable/jenkins.repo
sudo rpm --import https://pkg.jenkins.io/rpm-stable/jenkins.io-2026.key
sudo dnf install -y jenkins

java -version
sudo systemctl enable --now jenkins
sudo systemctl is-active jenkins
~~~

If you cloned the lab repository, you can run the same commands from its root with `sudo bash module-01-fundamentals/install-jenkins-amazon-linux.sh`. [Installer script](install-jenkins-amazon-linux.sh)

Expect Java 21 and a Jenkins service status of `active`. If Jenkins fails to start, run `sudo journalctl -u jenkins -n 50 --no-pager`. [Jenkins on AWS](https://www.jenkins.io/doc/tutorials/tutorial-for-installing-jenkins-on-AWS/)

## Setting up the lab environment for practical sessions.

1. In **EC2 → Instances → Launch instances**, select the **Amazon Linux 2023 AMI** (64-bit x86), a **t3.medium** instance, and a **20 GiB gp3** root volume. Select or create an SSH key pair. Use a subnet with internet access and a public IPv4 address for this SSH exercise.
2. In the instance's security group, add an inbound **SSH (TCP 22)** rule with **My IP** as the source. The SSH tunnel carries Jenkins traffic, so the security group only needs SSH inbound for this setup. The instance needs outbound access to the package repositories, Jenkins update servers, and GitHub.
3. On your computer, run these commands from the directory containing your key. Replace `jenkins.pem` and `EC2_PUBLIC_IP` with your key filename and instance address. Keep the session open while using Jenkins.

   ~~~bash
   chmod 400 jenkins.pem
   ssh -i jenkins.pem -L 8080:127.0.0.1:8080 ec2-user@EC2_PUBLIC_IP
   ~~~

4. Run the [Jenkins installation](#jenkins-installation) commands in the SSH session. Then open [http://localhost:8080](http://localhost:8080) on your computer.
5. On EC2, run `sudo cat /var/lib/jenkins/secrets/initialAdminPassword` and paste the value into **Unlock Jenkins**. Select **Install suggested plugins** and create your admin user.
6. Set the **Jenkins URL** to `http://localhost:8080/` for this tunnel-only lab. If you later set up a GitHub-reachable HTTPS endpoint for the webhook exercise, update the URL in **Manage Jenkins → System → Jenkins Location**.
7. Use the built-in node for these trusted lab jobs. If a build stays queued because there are no executors, open **Manage Jenkins → Nodes → Built-In Node → Configure** and set **Number of executors** to `1` on this dedicated EC2 instance.

[AWS EC2 SSH instructions](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/connect-to-linux-instance.html)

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
