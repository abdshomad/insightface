#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="/home/aiserver/LABS/FACE-RECOGNITION/insightface"
SERVER_DIR="${REPO_ROOT}/server"
VENV_DIR="${SERVER_DIR}/.venv"

if [[ -f "${REPO_ROOT}/.env" ]]; then
  set -a
  # shellcheck disable=SC1091
  source "${REPO_ROOT}/.env"
  set +a
elif [[ -f "${SERVER_DIR}/.env" ]]; then
  set -a
  # shellcheck disable=SC1091
  source "${SERVER_DIR}/.env"
  set +a
fi

HOST="${HOST:-0.0.0.0}"
PORT="${PORT:-4061}"

mkdir -p "${INSIGHTFACE_DATA_DIR:-${SERVER_DIR}/.data}"
mkdir -p "${INSIGHTFACE_MODELS_DIR:-${SERVER_DIR}/.models}"

export PYTHONPATH="${SERVER_DIR}/backend:${REPO_ROOT}/python-package${PYTHONPATH:+:${PYTHONPATH}}"
export PYTHONDONTWRITEBYTECODE=1
export PYTHONUNBUFFERED=1

SITE_PACKAGES="${VENV_DIR}/lib/python3.11/site-packages"
CUDA_LIBS="${SITE_PACKAGES}/nvidia/cudnn/lib:${SITE_PACKAGES}/nvidia/cublas/lib:${SITE_PACKAGES}/nvidia/cuda_nvrtc/lib:/usr/local/cuda-12.6/lib64"
export LD_LIBRARY_PATH="${CUDA_LIBS}${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}"

cd "${SERVER_DIR}"
exec "${VENV_DIR}/bin/python" -m uvicorn insightface_server.app:app \
  --host "${HOST}" \
  --port "${PORT}" \
  --no-access-log
