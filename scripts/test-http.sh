#!/usr/bin/env bash
set -euo pipefail

BASE_URL="http://127.0.0.1"

echo "========================================"
echo " APACHE HTTP TESTS"
echo "========================================"

check_http() {
    local path="$1"
    local expected="$2"
    local actual

    actual=$(curl --silent --show-error \
        --output /dev/null \
        --write-out '%{http_code}' \
        "${BASE_URL}${path}")

    echo "${path}: expected=${expected}, actual=${actual}"

    if [[ "$actual" != "$expected" ]]; then
        echo "FAIL: unexpected HTTP status"
        return 1
    fi
}

check_http "/" "200"
check_http "/jenkins-lab-not-found" "404"
check_http "/__jenkins_lab_500" "500"

echo
echo "ALL HTTP TESTS PASSED"
