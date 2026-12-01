pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
        timeout(time: 15, unit: 'MINUTES')
    }

    stages {
        stage('Environment') {
            steps {
                sh '''
                    set -eu
                    echo "=== SYSTEM ==="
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

        stage('Verify Apache') {
            steps {
                sh '''
                    set -eu
                    systemctl is-active --quiet apache2
                    curl --fail --silent --show-error \
                      http://127.0.0.1/
                    echo
                    echo "Apache deployment verified"
                '''
            }
        }
    }

    post {
        success {
            echo 'Apache deployment completed successfully.'
        }

        failure {
            echo 'Apache deployment failed. Check Console Output.'
        }

        always {
            echo "Build finished."
        }
    }
}
