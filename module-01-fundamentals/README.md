# Lab 1. Jenkins Introduction, Installation, and Dashboard

Jenkins is an open-source automation server. It runs jobs that can check out code, build it, run tests, package artifacts, and deploy applications. Its plugin ecosystem connects Git, GitHub, credentials, and other tools. A Jenkinsfile keeps the workflow in version control so the team can review changes and run the same steps on every build.

- **Continuous integration (CI)** means merging small changes frequently and verifying them with automated builds and tests.
- **Continuous delivery (CD)** keeps verified changes ready to release. A production release can require approval.
- **Continuous deployment** automatically releases every change that passes the required checks.

## Set up the lab

Use an Ubuntu 24.04 VM with sudo access, at least 4 GB RAM and 20 GB of free disk space. The VM needs outbound access to the Ubuntu repositories, Jenkins package and plugin servers, and GitHub. Run these commands on the VM.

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

For a remote VM, allow SSH from your IP and forward the Jenkins port. Run this on your computer with your SSH username and VM address. Keep the session open.

~~~bash
ssh -L 8080:127.0.0.1:8080 ubuntu@YOUR_VM_IP
~~~

1. Open [http://localhost:8080](http://localhost:8080).
2. On the VM, run `sudo cat /var/lib/jenkins/secrets/initialAdminPassword`. Paste the value into **Unlock Jenkins**.
3. Select **Install suggested plugins**, create your admin user, and finish setup.
4. Use the built-in node for these trusted lab jobs. If a build stays queued because there are no executors, open **Manage Jenkins → Nodes → Built-In Node → Configure** and set **Number of executors** to `1` on this dedicated lab VM.

## Explore the dashboard

| Where to look | What it shows |
| --- | --- |
| **New Item** | Create a job, such as a Freestyle project or Pipeline. |
| **Build Queue** | Jobs waiting for an executor to become available. |
| **Build Executor Status** | Executors running builds on Jenkins nodes. |
| **Job page → Build History → build number** | An individual build, its result, Console Output, and any archived artifacts. |
| **Manage Jenkins** | System settings, plugins, credentials, and nodes. |

A **job** is a saved automation task. A **build** is one execution of a job, such as `#1`. A **pipeline** is a job whose workflow is defined as a series of stages and steps. A **workspace** is the directory where Jenkins checks out files and runs the build.

Next → [Create a Freestyle job](../module-02-jobs-builds/README.md)

[Official Jenkins Linux installation guide](https://www.jenkins.io/doc/book/installing/linux/)
