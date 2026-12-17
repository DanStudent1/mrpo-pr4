pipeline {
    agent any
    options { skipDefaultCheckout(true); disableConcurrentBuilds() }
    stages {
        stage('Preparation') {
            steps {
                deleteDir()
                checkout scm
                sh 'git log -1 --oneline && ls -la'
            }
        }
        stage('Build') {
            steps { sh 'mkdir build && cp index.html build/' }
        }
        stage('Test') {
            steps { sh 'sh test.sh build' }
        }
        stage('Package') {
            steps {
                sh 'tar -czf warehousehub.tar.gz -C build index.html'
                archiveArtifacts artifacts: 'warehousehub.tar.gz', fingerprint: true
            }
        }
        stage('Deploy to Staging') {
            steps {
                sh 'sh deploy staging'
                sh 'sh smoke-tests staging'
            }
        }
        stage('Approval') {
            steps {
                timeout(time: 30, unit: 'MINUTES') {
                    input message: 'Publish to simulated production?', ok: 'Deploy'
                }
            }
        }
        stage('Deploy to Production') {
            steps {
                sh 'sh deploy prod'
                sh 'sh smoke-tests prod'
            }
        }
    }
    post {
        success { echo 'WarehouseHub: simulated release complete' }
        failure { echo 'Check the first failed stage in Console Output' }
        aborted { echo 'Release interrupted' }
        cleanup { deleteDir() }
    }
}
