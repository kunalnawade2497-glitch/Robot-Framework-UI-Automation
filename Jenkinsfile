
pipeline {
    agent any

    stages {

        // Stage 1: Verify Python installation
        stage('Check Python') {
            steps {
                bat 'C:\\Python314\\python.exe --version'
            }
        }

        // Stage 2: Remove previous test results
        stage('Prepare Test Results') {
            steps {
                bat '''
                    if exist results rmdir /s /q results
                    if exist .pabotsuitenames del /q .pabotsuitenames
                '''
            }
        }

        // Stage 3: Execute all Robot Framework test suites
        stage('Run All Test Cases') {
            steps {
                bat '''
                    C:\\Python314\\python.exe -m pabot.pabot --processes 3 --command C:\\Python314\\python.exe -m robot --end-command --variable HEADLESS:True --outputdir results tests/ui/
                '''
            }
        }
    }

    // Publish results after execution
    post {
        always {
            script {
                if (fileExists('results/output.xml')) {

                    robot(
                        outputPath: 'results',
                        outputFileName: 'output.xml',
                        reportFileName: 'report.html',
                        logFileName: 'log.html'
                    )

                } else {
                    echo 'Robot Framework output.xml was not generated.'
                }
            }
        }
    }
}
