pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
        timeout(time: 15, unit: 'MINUTES')
        skipDefaultCheckout()
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Environment') {
            steps {
                sh '''
                    set -eu
                    echo "=== ENVIRONMENT ==="
                    hostname
                    whoami
                    java -version
                    ansible --version | head -1
                '''
            }
        }

        stage('Validate Ansible') {
            steps {
                sh '''
                    set -eu
                    ansible-playbook \
                      -i 'localhost,' \
                      /opt/jenkins-apache-lab/deploy.yml \
                      --syntax-check
                '''
            }
        }

        stage('Deploy Apache') {
            steps {
                sh '''
                    set -eu
                    sudo -n /usr/local/sbin/jenkins-apache-deploy
                '''
            }
        }

        stage('HTTP Tests') {
            steps {
                sh '''
                    set -eu
                    mkdir -p reports
                    bash -o pipefail -c 'bash scripts/test-http.sh | tee reports/http-tests.txt'
                '''
            }
        }

        stage('Analyze Apache Logs') {
            steps {
                sh '''
                    set -eu
                    mkdir -p reports
                    bash -o pipefail -c 'sudo -n /usr/local/sbin/jenkins-apache-log-report | tee reports/apache-log-analysis.txt'
                '''
            }
        }

        stage('Verify Apache') {
            steps {
                sh '''
                    set -eu
                    systemctl is-active --quiet apache2
                    echo "Apache service is active"
                '''
            }
        }
    }

    post {
        always {
            archiveArtifacts artifacts: 'reports/*.txt',
                             allowEmptyArchive: true
            echo 'Build finished.'
        }

        success {
            echo 'Apache CI/CD Pipeline completed successfully.'
        }

        failure {
            echo 'Pipeline failed. Check Console Output and Artifacts.'
        }
    }
}
