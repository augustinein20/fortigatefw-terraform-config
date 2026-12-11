pipeline {

    agent any

    triggers {

        pollSCM('H/2 * * * *')

    }

    environment {

        TF_IN_AUTOMATION = 'true'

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

                    sh 'terraform init'

                }

            }

        }

        stage('Terraform Validate') {

            steps {

                dir('environments/us/us-fw-1') {

                    sh 'terraform validate'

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
                        -var-file=terraform.tfvars \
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
}