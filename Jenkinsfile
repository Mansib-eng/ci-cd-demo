pipeline {
    agent any

    environment {
        APP_IMAGE      = "ci-cd-demo:latest"
        COMPOSE_FILE   = "docker-compose.yml"
        CONTAINER_NAME = "ci-cd-demo-app"
    }

    stages {
        stage('Checkout') {
            steps {
                // Uses the SCM configured in the Jenkins job (Git repo)
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                sh "docker build -t ${APP_IMAGE} ."
            }
        }

        stage('Run Unit Tests') {
            steps {
                sh "docker run --rm ${APP_IMAGE} pytest -q"
            }
        }

        stage('Package (Tag Image)') {
            steps {
                // For demo we just verify image exists;
                // in a real pipeline you'd push to a registry here.
                sh "docker images ${APP_IMAGE}"
            }
        }

        stage('Deploy with Docker Compose') {
            steps {
                sh "docker-compose -f ${COMPOSE_FILE} up -d --build"
            }
        }

        stage('Health Check') {
            steps {
                sh "chmod +x healthcheck.sh"
                sh "./healthcheck.sh ${CONTAINER_NAME}"
            }
        }
    }

    post {
        always {
            echo '🧹 Cleaning up containers...'
            sh "docker-compose -f ${COMPOSE_FILE} ps || true"
            sh "docker-compose -f ${COMPOSE_FILE} logs || true"
            sh "docker-compose -f ${COMPOSE_FILE} down || true"
        }
        success {
            echo '✅ Pipeline completed successfully: build → test → package → deploy → health OK.'
        }
        failure {
            echo '❌ Pipeline failed. Check logs above.'
        }
    }
}
