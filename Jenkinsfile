pipeline{
 
agent any

environment {
  REG_USER = "rajatkhatri1538"
  TAG = "${sh(script: 'git rev-parse --short=8 HEAD', returnStdout: true).trim()}"
}


stages {
  stage('checkout') {
    steps {
     git branch: 'main', credentialsId: 'Rajat-github-key', url: 'https://github.com/rajatkhatri001/Nexora.git'
    }
  }

  stage('build') {
    steps {
      withCredentials([string(credentialsId: 'Docker_hub_passwords', variable: 'REG_PASSWORD')]) {
    sh '''cd frontend
    echo ${REG_PASSWORD}  | docker login -u ${REG_USER}   --password-stdin 
    docker build -t ${REG_USER}/nexora_frontend:${TAG} .
    docker push ${REG_USER}/nexora_frontend:${TAG} '''
}
    }
  }

  stage('deploy') {
    steps {
    sh ''' cd /home/server/crm
    git pull origin main
    export FRONTEND_IMAGE=REG_USER/nexora_nexora_frontend
    export  TAG:${TAG}
    docker compose pull 
    docker compose up -d '''
    }
  }

}




}
