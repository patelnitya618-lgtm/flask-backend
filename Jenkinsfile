pipeline {
    agent any
    triggers { githubPush() }
    environment { APP_DIR = '/home/ubuntu/flask-backend' }
    stages {
        stage('Pull code') {
            steps { sh 'sudo -u ubuntu -H git -C $APP_DIR pull --ff-only' }
        }
        stage('Install dependencies') {
            steps { sh 'sudo -u ubuntu -H $APP_DIR/venv/bin/pip install -r $APP_DIR/requirements.txt' }
        }
        stage('Test') {
            steps { sh 'sudo -u ubuntu -H sh -c "cd $APP_DIR && venv/bin/python -m unittest -v"' }
        }
        stage('Restart') {
            steps { sh 'sudo -u ubuntu -H pm2 restart flask-backend' }
        }
    }
}
