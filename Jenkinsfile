pipeline {
    agent any
    environment {
        SERVERS = "172.31.25.56 172.31.30.60 172.31.18.130"
    }
    stages {
        stage('Health Check on 3 EC2s') {
            steps {
                sshagent(['ec2-pem.key']) {
                    sh '''
                    for ip in $SERVERS; do
                        echo "======================================"
                        echo "Checking Server: $ip"
                        ssh -o StrictHostKeyChecking=no ubuntu@$ip 'bash -s' < health_check.sh
                    done
                    '''
                }
            }
        }
    }
}
