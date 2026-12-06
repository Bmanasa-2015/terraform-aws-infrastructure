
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
                bat '''
                    git --version
                    terraform version
                    py -3 --version
                '''
            }
        }

        stage('Terraform Format') {
            steps {
                bat '''
                    terraform -chdir=non-modular fmt -check -recursive
                    terraform -chdir=modular fmt -check -recursive
                '''
            }
        }

        stage('Terraform Init and Validate') {
            steps {
                bat '''
                    terraform -chdir=non-modular init -backend=false -input=false
                    terraform -chdir=non-modular validate

                    terraform -chdir=modular init -backend=false -input=false
                    terraform -chdir=modular validate
                '''
            }
        }

        stage('Terraform Security Scan') {
            steps {
                bat '''
                    if not exist ".venv-checkov\\Scripts\\python.exe" (
                        py -3 -m venv .venv-checkov
                    )

                    .venv-checkov\\Scripts\\python.exe -m pip install --upgrade pip
                    .venv-checkov\\Scripts\\python.exe -m pip install checkov

                    .venv-checkov\\Scripts\\checkov.exe -d non-modular --framework terraform --soft-fail
                    .venv-checkov\\Scripts\\checkov.exe -d modular --framework terraform --soft-fail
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
