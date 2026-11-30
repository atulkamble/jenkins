pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                sh 'mkdir -p dist && printf "%s\\n" "Hello, Jenkins!" > dist/message.txt'
            }
        }
        stage('Test') {
            steps {
                sh 'test "$(cat dist/message.txt)" = "Hello, Jenkins!"'
            }
        }
        stage('Archive') {
            steps {
                archiveArtifacts artifacts: 'dist/message.txt'
            }
        }
    }
}
