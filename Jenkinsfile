
pipeline {
    agent any

    stages {

        stage('Check Python') {
            steps {
                bat 'C:\\Python314\\python.exe --version'
            }
        }

        stage('Prepare Test Results') {
            steps {
                bat '''
                    if exist results rmdir /s /q results
                    if exist .pabotsuitenames del /q .pabotsuitenames
                '''
            }
        }

        stage('Run All Test Cases') {
            steps {
                bat '''
                    C:\\Python314\\python.exe -m pabot.pabot --processes 3 --command C:\\Python314\\python.exe -m robot --end-command --variable HEADLESS:True --outputdir results tests/ui/
                '''
            }
        }

    }

    post {
        always {
            publishHTML(target: [
                allowMissing: true,
                alwaysLinkToLastBuild: true,
                keepAll: true,
                reportDir: 'results',
                reportFiles: 'report.html,log.html',
                reportName: 'Robot Framework Report',
                reportTitles: 'Summary,Execution Log'
            ])
        }
    }
}
