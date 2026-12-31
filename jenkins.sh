#!/usr/bin/env bash
# Part 2: install Jenkins
set -e
sudo apt-get update
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y fontconfig openjdk-21-jre
sudo mkdir -p /etc/apt/keyrings
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" | sudo tee /etc/apt/sources.list.d/jenkins.list >/dev/null
sudo apt-get update
sudo apt-get install -y jenkins
# let the jenkins user run the deploy commands as ubuntu
echo 'jenkins ALL=(ubuntu) NOPASSWD: ALL' | sudo tee /etc/sudoers.d/jenkins >/dev/null
sudo chmod 440 /etc/sudoers.d/jenkins
sudo systemctl enable --now jenkins
echo
echo "Jenkins first password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
