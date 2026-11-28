#!/bin/bash

# Update and install dependencies
apt-get update
apt install openjdk-8-jre-headless
apt install net-tools

# Download and extract Nexus
cd /opt
wget https://download.sonatype.com/nexus/3/latest-unix.tar.gz
tar -zxvf latest-unix.tar.gz

# Create nexus user and set permissions
adduser nexus
chown -R nexus:nexus nexus-3.65.0-02
chown -R nexus:nexus sonatype-work

# Configure Nexus to run as nexus user
vim nexus-3.65.0-02/bin/nexus.rc
run_as_user="nexus"

# Start Nexus
su - nexus
/opt/nexus-3.65.0-02/bin/nexus start

# Verify
ps aux | grep nexus
netstat -lnpt