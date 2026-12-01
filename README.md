# Jenkins CI/CD Pipeline: Apache Deployment with Ansible

## Project Overview

This project demonstrates an automated CI/CD pipeline using Jenkins,
GitHub, Ansible, and Apache2 on Ubuntu Linux.

The pipeline installs and configures Apache2, performs automated HTTP
tests, analyzes Apache access logs, and archives test reports.

The project was implemented as part of the DevOps II training course.

## Environment

| Component | Technology |
|-----------|------------|
| Operating System | Ubuntu 26.04.1 LTS |
| CI/CD | Jenkins 2.580.3 |
| Java | OpenJDK 21 |
| Automation | Ansible Core 2.20.1 |
| Web Server | Apache 2.4.66 |
| Version Control | Git and GitHub |
| Pipeline Definition | Declarative Jenkinsfile |
| Deployment Target | Local Linux VM |
| Virtualization | Proxmox |

## Architecture

GitHub Repository
    |
    v
Jenkins Pipeline
    |
    v
Ansible Deployment
    |
    v
Apache2 Web Server
    |
    v
HTTP Tests (200 / 404 / 500)
    |
    v
Apache Log Analysis
    |
    v
Jenkins Build Artifacts

## Pipeline Stages

### 1. Checkout

Jenkins retrieves the Jenkinsfile and project files from GitHub.

### 2. Environment

The pipeline checks the hostname, execution user, Java version,
and Ansible version.

### 3. Validate Ansible

The Ansible playbook is checked using --syntax-check before deployment.

### 4. Deploy Apache

Jenkins executes a restricted root-owned deployment wrapper.

The Ansible playbook:

- Installs Apache2.
- Enables the Apache rewrite module.
- Deploys the HTTP test configuration.
- Validates Apache configuration.
- Enables and starts the Apache service.

### 5. HTTP Tests

The pipeline automatically verifies:

| Endpoint | Expected Status |
|----------|-----------------|
| / | HTTP 200 |
| /jenkins-lab-not-found | HTTP 404 |
| /__jenkins_lab_500 | HTTP 500 |

The HTTP 404 and HTTP 500 responses are intentionally generated
for testing and log analysis.

### 6. Analyze Apache Logs

A restricted log analysis script reads the Apache access log.

It detects:

- HTTP 4xx client errors.
- HTTP 5xx server errors.
- Recent requests that generated these errors.

### 7. Verify Apache

The pipeline verifies that the Apache service is active.

## Security Improvements

Jenkins runs as an unprivileged Linux user.

It does not have unrestricted sudo access.

Only two root-owned scripts are permitted through sudoers:

- jenkins-apache-deploy
- jenkins-apache-log-report

The deployment playbook and Apache configuration are stored

## CI/CD Improvements

The improved Jenkinsfile includes:

- Pipeline as Code stored in GitHub.
- Automated source checkout.
- Environment and Ansible syntax validation.
- Automated Apache deployment.
- HTTP 200, 404, and 500 testing.
- Apache access log analysis.
- Fail-fast error handling.
- Pipeline timeout protection.
- Prevention of concurrent builds.
- Timestamped console output.
- Automatic artifact archiving.
- Post-build success and failure messages.

## Test Results

### Jenkins Pipeline

Build #5: SUCCESS

All seven pipeline stages completed successfully.

### HTTP Tests

- HTTP 200: PASS
- HTTP 404: PASS
- HTTP 500: PASS

### Apache Log Analysis

Results observed during Build #5:

- HTTP 4xx: 7
- HTTP 5xx: 4

### Ansible Idempotency

A repeated deployment produced:

- ok=6
- changed=0
- unreachable=0
- failed=0

This confirms that Ansible does not make unnecessary changes
when Apache is already in the desired state.

## Jenkins Artifacts

The pipeline archives two reports:

- reports/http-tests.txt
- reports/apache-log-analysis.txt

Both reports are available from the Jenkins build page.

## Jenkinsfile Improvement Explanation

A basic Jenkinsfile could simply execute a command to install Apache2.

The improved solution separates the deployment into multiple
stages and introduces validation, automated testing,
and error handling.

Ansible provides idempotent configuration management.

Restricted sudo permissions reduce the security risks
associated with privileged deployment operations.

HTTP health checks verify the actual behavior of Apache.

Log analysis demonstrates how HTTP 4xx and 5xx errors
can be detected automatically.

Artifact archiving preserves test results for later inspection.

This makes the deployment more reliable, repeatable,
observable, and easier to troubleshoot.

## Evidence

Six screenshots were captured during the practical implementation
and are submitted separately through the course LMS.

1. Jenkins Build #2 SUCCESS.
2. HTTP 200, 404, and 500 responses.
3. Automated Apache log analysis.
4. Jenkins build artifacts.
5. Successful Pipeline Overview.
6. Ansible idempotency verification.

## Conclusion

This project demonstrates a working Jenkins CI/CD pipeline
that deploys Apache2 using Ansible, validates HTTP responses,
analyzes Apache access logs, and archives execution reports.

It also demonstrates important DevOps principles:
automation, version control, idempotency, least privilege,
testing, and observability.
