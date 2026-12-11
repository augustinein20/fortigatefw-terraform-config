pipeline {

    agent any

    options {
        buildDiscarder(logRotator(numToKeepStr: '20'))
        disableConcurrentBuilds()
    }

    triggers {
        pollSCM('H/2 * * * *')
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

        stage('Terraform Init') {

            steps {

                dir('environments/us/us-fw-1') {

                    sh '''
                    terraform init
                    '''

                }

            }

        }

        stage('Terraform Validate') {

            steps {

                dir('environments/us/us-fw-1') {

                    sh '''
                    terraform validate
                    '''

                }

            }

        }

        stage('Terraform Plan') {

            steps {

                dir('environments/us/us-fw-1') {

                    withCredentials([

                        usernamePassword(

                            credentialsId: 'fortigate-us-fw-1-creds',

                            usernameVariable: 'FORTIGATE_USERNAME',

                            passwordVariable: 'FORTIGATE_PASSWORD'

                        )

                    ]) {

                        sh '''
                        terraform plan \
                        -var="fortigate_username=$FORTIGATE_USERNAME" \
                        -var="fortigate_password=$FORTIGATE_PASSWORD" \
                        -out=tfplan
                        '''

                    }

                }

            }

        }

        stage('Terraform Apply') {

            steps {

                dir('environments/us/us-fw-1') {

                    withCredentials([

                        usernamePassword(

                            credentialsId: 'fortigate-us-fw-1-creds',

                            usernameVariable: 'FORTIGATE_USERNAME',

                            passwordVariable: 'FORTIGATE_PASSWORD'

                        )

                    ]) {

                        sh '''
                        terraform apply \
                        -auto-approve \
                        tfplan
                        '''

                    }

                }

            }

        }

    }

    post {

        success {

            echo 'FortiGate deployment completed successfully.'

        }

        failure {

            echo 'FortiGate deployment failed.'

        }

    }

}