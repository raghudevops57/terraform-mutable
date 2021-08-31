pipeline {
  agent any
  parameters {
    choice(name: 'ACTION', choices: ['dev-apply', 'prod-apply'], description: 'Choose Environment')
  }
  stages {
    stage('VPC Apply') {
      steps {
        sh '''
          cd vpc
          make ${ACTION}
        '''
      }
    }
    stage('DB Apply') {
      steps {
        sh '''
          cd databases
          make ${ACTION}
        '''
      }
    }
    stage('ALB Apply') {
      steps {
        sh '''
          cd alb
          make ${ACTION}
        '''
      }
    }
    stage('Cart Apply') {
      steps {
        sh '''
          git clone https://DevOps-Batches@dev.azure.com/DevOps-Batches/DevOps57/_git/cart
          cd cart/terraform-mutable
          make ${ACTION}
        '''
      }
    }
  }

  post {
    always {
      cleanWs()
    }
  }

}

