

pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
        buildDiscarder(logRotator(numToKeepStr: '10'))
    }

    environment {
        TF_IN_AUTOMATION = 'true'
        TF_INPUT = 'false'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Tool Versions') {
            steps {
                sh '''
                    git --version
                    terraform version
                    python3 --version
                '''
            }
        }

        stage('Terraform Format') {
            steps {
                sh '''
                    set -eu
                    terraform -chdir=non-modular fmt -check -recursive
                    terraform -chdir=modular fmt -check -recursive
                '''
            }
        }

        stage('Terraform Init and Validate') {
            steps {
                sh '''
                    set -eu

                    for directory in non-modular modular; do
                        echo "Validating ${directory}"

                        terraform -chdir="${directory}" init \
                            -backend=false \
                            -input=false

                        terraform -chdir="${directory}" validate
                    done
                '''
            }
        }

        stage('Terraform Security Scan') {
            steps {
                sh '''
                    set -eu
                    python3 -m pip install --user checkov

                    checkov -d non-modular --framework terraform --soft-fail
                    checkov -d modular --framework terraform --soft-fail
                '''
            }
        }
    }

    post {
        success {
            echo 'SUCCESS: Terraform validation and security scans completed.'
        }

        failure {
            echo 'FAILURE: Review the Jenkins console log.'
        }

        always {
            echo 'Terraform CI pipeline completed.'
        }
    }
}
