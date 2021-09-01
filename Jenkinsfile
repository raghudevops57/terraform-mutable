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
    stage('Components Apply') {
      parallel {
        stage('Cart Apply') {
          steps {
            dir('cart') {
              sh '''
                  git clone https://DevOps-Batches@dev.azure.com/DevOps-Batches/DevOps57/_git/cart
                  cd cart/terraform-mutable
                  make ${ACTION}
                '''
            }
          }
        }
        stage('Catalogue Apply') {
          steps {
            sh '''
          git clone https://DevOps-Batches@dev.azure.com/DevOps-Batches/DevOps57/_git/catalogue
          cd cart/terraform-mutable
          make ${ACTION}
        '''
          }
        }
        stage('User Apply') {
          steps {
            sh '''
          git clone https://DevOps-Batches@dev.azure.com/DevOps-Batches/DevOps57/_git/user
          cd cart/terraform-mutable
          make ${ACTION}
        '''
          }
        }
        stage('Payment Apply') {
          steps {
            sh '''
          git clone https://DevOps-Batches@dev.azure.com/DevOps-Batches/DevOps57/_git/payment
          cd cart/terraform-mutable
          make ${ACTION}
        '''
          }
        }
        stage('Shipping Apply') {
          steps {
            sh '''
          git clone https://DevOps-Batches@dev.azure.com/DevOps-Batches/DevOps57/_git/shipping
          cd cart/terraform-mutable
          make ${ACTION}
        '''
          }
        }
        stage('Frontend Apply') {
          steps {
            sh '''
          git clone https://DevOps-Batches@dev.azure.com/DevOps-Batches/DevOps57/_git/frontend
          cd cart/terraform-mutable
          make ${ACTION}
        '''
          }
        }

      }
    }

  }

  post {
    always {
      cleanWs()
    }
  }

}

