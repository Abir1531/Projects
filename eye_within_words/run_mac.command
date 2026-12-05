#!/bin/bash
set -e
cd "$(dirname "$0")"

PYTHON_BIN="${PYTHON_BIN:-python3}"

if [ ! -d ".venv" ]; then
    "$PYTHON_BIN" -m venv .venv
fi
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt

# Verify the exact API required by this project. If another OpenCV wheel is
# present, remove all variants and reinstall the pinned compatible release.
if ! python - <<'PY_CAMERA_CHECK' >/dev/null 2>&1
import cv2
assert cv2.__version__.startswith("4.11.")
assert hasattr(cv2, "CascadeClassifier")
assert hasattr(cv2, "VideoCapture")
assert hasattr(cv2, "data")
PY_CAMERA_CHECK
then
    echo "OpenCV version/API mismatch. Repairing OpenCV 4.11..."
    python -m pip uninstall -y cv2 opencv-python opencv-python-headless opencv-contrib-python opencv-contrib-python-headless || true
    python -m pip install --no-cache-dir "numpy==1.26.4" "opencv-python==4.11.0.86"
fi

python - <<'PY_CAMERA_CHECK'
import os
import cv2
print("OpenCV version:", cv2.__version__)
print("OpenCV module:", cv2.__file__)
assert cv2.__version__.startswith("4.11."), "Wrong OpenCV version"
assert hasattr(cv2, "CascadeClassifier"), "CascadeClassifier is missing"
cascade_path = os.path.join(cv2.data.haarcascades, "haarcascade_frontalface_default.xml")
assert os.path.isfile(cascade_path), "Haar cascade XML is missing"
assert not cv2.CascadeClassifier(cascade_path).empty(), "Haar cascade failed to load"
print("OpenCV face detector: READY")
PY_CAMERA_CHECK

python eye.py
