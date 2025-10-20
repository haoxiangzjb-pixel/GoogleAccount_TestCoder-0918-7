pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo 'Building...'
                // Add your build commands here
                // For example: sh 'make' or sh 'mvn compile' or sh 'npm run build'
            }
        }
        stage('Test') {
            steps {
                echo 'Testing...'
                // Add your test commands here
                // For example: sh 'make test' or sh 'mvn test' or sh 'npm test'
            }
        }
    }

    post {
        always {
            echo 'Pipeline completed'
        }
    }
}