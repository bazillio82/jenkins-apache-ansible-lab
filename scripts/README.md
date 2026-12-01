# Jenkins HTTP Testing and Log Analysis

## HTTP Tests

The test-http.sh script verifies:

- HTTP 200 for the Apache homepage.
- HTTP 404 for a nonexistent resource.
- HTTP 500 for the controlled test endpoint.

The script runs without root privileges.

## Apache Log Analysis

Apache access logs are analyzed through the protected script:

/usr/local/sbin/jenkins-apache-log-report

Jenkins invokes this script using a restricted sudo rule.

The script reports HTTP 4xx and 5xx errors.

## Jenkins Artifacts

The pipeline archives:

- reports/http-tests.txt
- reports/apache-log-analysis.txt

These reports provide evidence of automated validation.
