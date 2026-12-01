# Ansible Apache Deployment

## Overview

This directory contains the Ansible deployment source files
used in the Jenkins Apache CI/CD laboratory.

## Files

- deploy.yml: installs and configures Apache2.
- jenkins-lab.conf: configures the HTTP 500 test endpoint.

## Deployment Architecture

The repository contains the source copies of the deployment files.

The operational copies are stored in:

/opt/jenkins-apache-lab/

These files are owned by root and cannot be modified by Jenkins.

Jenkins executes the deployment through:

/usr/local/sbin/jenkins-apache-deploy

The wrapper runs the protected Ansible playbook.

## Security

Jenkins does not execute arbitrary Ansible playbooks from GitHub
with root privileges.

The sudoers configuration permits only the approved
root-owned deployment wrapper.

## Updating Deployment Configuration

Changes to the repository do not automatically modify
the protected deployment files.

An administrator must review and install approved changes
into /opt/jenkins-apache-lab/.

This separates source code management from privileged execution.

## Validation

Ansible syntax:

ansible-playbook -i 'localhost,' ansible/deploy.yml --syntax-check

Apache configuration:

apache2ctl configtest

Idempotency verification:

ok=6
changed=0
failed=0
