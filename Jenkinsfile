pipeline {
  agent any

  stages {
    stage('Checkout') {
      steps {
        checkout scm
      }
    }

    stage('Sanity') {
      steps {
        sh 'echo "Jenkins is running and repo checkout works"'
        sh 'pwd'
        sh 'ls -la'
      }
    }
  }
}
