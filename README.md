# Flask backend

Runs on port 5000 on an AWS EC2 instance, managed by pm2.

## Deployment
On an Ubuntu EC2 instance (ports 22, 3000, 5000 and 8080 open), `setup.sh` from the flask-backend
repository installs Python, Node.js, Git and pm2 and starts both apps. `jenkins.sh` installs Jenkins.

## CI/CD pipeline
The `Jenkinsfile` has four stages: pull code, install dependencies (`pip install -r requirements.txt`), test, restart with pm2.

1. In Jenkins create a Pipeline job: *Pipeline script from SCM*, Git, this repository, branch `*/main`.
2. Tick *GitHub hook trigger for GITScm polling*.
3. In GitHub add a webhook to `http://<server-ip>:8080/github-webhook/` (content type `application/json`).
4. Every push now builds and redeploys the app.
