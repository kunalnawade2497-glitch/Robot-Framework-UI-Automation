
pipeline {
    agent any

    stages {

        stage('Verify Repository Checkout') {
            steps {
                bat 'echo GitHub repository connected successfully'
                bat 'dir'
            }
        }

        stage('Check Python') {
            steps {
                bat 'C:\\Python314\\python.exe --version'
            }
        }

    }
}
