#!/usr/bin/env bash
set -euo pipefail

if (( EUID != 0 )); then
    echo "Run this script with sudo on Amazon Linux 2023." >&2
    exit 1
fi

dnf install -y git wget fontconfig java-21-amazon-corretto
wget -qO /etc/yum.repos.d/jenkins.repo \
    https://pkg.jenkins.io/rpm-stable/jenkins.repo
rpm --import https://pkg.jenkins.io/rpm-stable/jenkins.io-2026.key
dnf install -y jenkins

java -version
systemctl enable --now jenkins
systemctl is-active jenkins
