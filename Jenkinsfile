pipeline {
  agent any

  options {
    timestamps()
    disableConcurrentBuilds()
  }

  environment {
    APP_REPO   = 'https://github.com/techbleat/fruits-veg_market.git'
    APP_BRANCH = 'mini-project'
    DEPLOY_DIR = '/opt/seacoin-app'
    PIP        = '/opt/seacoin-app/venv/bin/pip'
    SERVICE    = 'seacoin-api.service'
    PUBLIC_API = 'https://seacoin.duckdns.org/api/products'
  }

  stages {
    stage('Preflight') {
      steps {
        sh '''
          set -e
          echo "Running as: $(whoami)"
          git --version
          rsync --version | head -n 1
          sudo -n systemctl status ${SERVICE} > /dev/null
        '''
      }
    }

    stage('Checkout App Repo') {
      steps {
        sh '''
          set -e
          rm -rf app_src
          git clone --depth 1 --branch "${APP_BRANCH}" "${APP_REPO}" app_src
          cd app_src
          git log -1 --oneline
        '''
      }
    }

    stage('Sync to /opt/seacoin-app') {
      steps {
        sh '''
          set -e
          sudo -n rsync -a --delete app_src/ "${DEPLOY_DIR}/"
          ls -la "${DEPLOY_DIR}" | head
        '''
      }
    }

    stage('Install Python Dependencies') {
      steps {
       sh '''
          set -e

          VENV_DIR="${DEPLOY_DIR}/venv"

            if [ ! -x "${VENV_DIR}/bin/python" ]; then
              echo "Virtualenv not found. Creating it..."
              python3 -m venv "${VENV_DIR}"
            fi

            "${VENV_DIR}/bin/pip" install --upgrade pip setuptools wheel
            "${VENV_DIR}/bin/pip" install -r "${DEPLOY_DIR}/backend-api/requirements.txt"

        '''
      }
    }

    stage('Restart Backend + Reload Nginx') {
      steps {
        sh '''
          set -e
          sudo -n systemctl daemon-reload
          sudo -n /usr/bin/systemctl restart ${SERVICE}
          sudo -n systemctl reload nginx
          sudo -n systemctl status ${SERVICE} | head -n 30
        '''
      }
    }

    stage('Smoke Test') {
      steps {
        sh '''
          set -e
          echo "Testing public API: ${PUBLIC_API}"
          curl -fsS "${PUBLIC_API}" | head -c 200
          echo
          echo "Smoke test passed."
        '''
      }
    }
  }

  post {
    failure {
      sh '''
        echo "---- Service logs (last 80 lines) ----"
        journalctl -u seacoin-api.service -n 80 || true

        echo "---- Nginx error log (last 80 lines) ----"
        sudo -n tail -n 80 /var/log/nginx/error.log || true
      '''
    }
  }
}
