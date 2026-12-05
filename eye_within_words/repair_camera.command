#!/bin/bash
set -e
cd "$(dirname "$0")"

PYTHON_BIN="${PYTHON_BIN:-python3}"

if [ ! -d ".venv" ]; then
    "$PYTHON_BIN" -m venv .venv
fi
source .venv/bin/activate

python -m pip install --upgrade pip

echo "Removing all OpenCV distributions to avoid cv2 package conflicts..."
python -m pip uninstall -y cv2 opencv-python opencv-python-headless opencv-contrib-python opencv-contrib-python-headless || true

# OpenCV 5 moved CascadeClassifier out of the main opencv-python package.
# This application uses the OpenCV 4 API, so pin the compatible 4.11 wheel.
python -m pip install --no-cache-dir "numpy==1.26.4" "opencv-python==4.11.0.86"

python - <<'PY_CAMERA_CHECK'
import os
import cv2

print("OpenCV version:", cv2.__version__)
print("OpenCV module:", cv2.__file__)
assert cv2.__version__.startswith("4.11."), "Expected OpenCV 4.11.x"
assert hasattr(cv2, "CascadeClassifier"), "CascadeClassifier is missing"
assert hasattr(cv2, "VideoCapture"), "VideoCapture is missing"
assert hasattr(cv2, "data"), "OpenCV cascade data is missing"

cascade_path = os.path.join(
    cv2.data.haarcascades,
    "haarcascade_frontalface_default.xml"
)
assert os.path.isfile(cascade_path), f"Haar cascade file missing: {cascade_path}"
classifier = cv2.CascadeClassifier(cascade_path)
assert not classifier.empty(), "Haar cascade could not be loaded"

print("SUCCESS: OpenCV 4.11 face detector is ready.")
PY_CAMERA_CHECK

echo ""
echo "Camera dependency repair completed. Now run run_mac.command."
read -r -p "Press Return to close..." _
