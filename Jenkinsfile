pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                writeFile file: 'message.txt', text: 'Hello, Jenkins!'
            }
        }
        stage('Test') {
            steps {
                sh 'test "$(cat message.txt)" = "Hello, Jenkins!"'
            }
        }
        stage('Archive') {
            steps {
                archiveArtifacts artifacts: 'message.txt'
            }
        }
    }
}
