
pipeline {
    agent any

    // Parameters shown when starting a build
    parameters {
        choice(
            name: 'TEST_ENV',
            choices: ['qa', 'staging'],
            description: 'Select the test environment'
        )

        choice(
            name: 'PABOT_PROCESSES',
            choices: ['4', '3', '2', '1'],
            description: 'Number of parallel Pabot workers'
        )
    }

    stages {

        // Stage 1: Display selected parameters
        stage('Build Configuration') {
            steps {
                echo "Selected Environment: ${params.TEST_ENV}"
                echo "Pabot Processes: ${params.PABOT_PROCESSES}"
            }
        }

        // Stage 2: Verify Python
        stage('Check Python') {
            steps {
                bat 'C:\\Python314\\python.exe --version'
            }
        }

        // Stage 3: Clean previous results
        stage('Prepare Test Results') {
            steps {
                bat '''
                    if exist results rmdir /s /q results
                    if exist .pabotsuitenames del /q .pabotsuitenames
                '''
            }
        }

        // Stage 4: Execute all test suites
        stage('Run All Test Cases') {
            steps {
                bat '''
                    C:\\Python314\\python.exe -m pabot.pabot --processes %PABOT_PROCESSES% --command C:\\Python314\\python.exe -m robot --end-command --variable ENV:%TEST_ENV% --variable HEADLESS:True --outputdir results tests/ui/
                '''
            }
        }
    }

    // Publish Robot Framework results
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
