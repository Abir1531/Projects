THE EYE WITHIN WORDS — RESPONSIVE CAMERA-TRACKING EDITION
=========================================================

This version preserves the original generative-typography eye and adds a
stronger, faster iris-follow response using the Mac's built-in camera.

WHAT CHANGED
------------
- The user's natural face position is calibrated on first detection.
- Head movement is measured relative to that starting position.
- A sensitivity curve amplifies small movements into visible iris travel.
- The iris can travel up to 55% of its radius horizontally and 32% vertically,
  while remaining constrained to a useful eye range.
- Camera smoothing and iris response are faster to reduce lag.
- The cinematic viewport no longer follows the iris strongly, so it does not
  visually cancel the iris movement.
- The camera preview marks the detected face and the neutral calibration point.

INSTALL / RUN ON MAC
-------------------
1. Extract this folder.
2. If this is a fresh folder/environment, double-click repair_camera.command
   once and wait for: SUCCESS: OpenCV 4.11 face detector is ready.
3. Double-click run_mac.command.
4. Allow camera access when macOS asks.
5. Sit in your normal position when your face is first detected. That position
   becomes the neutral tracking point.

CONTROLS
--------
SPACE : Trigger a blink
B     : Toggle automatic blinking
Z     : Toggle cinematic automatic zoom
C     : Change colour palette
R     : Regenerate quote arrangement
H     : Show / hide help
T     : Recenter head tracking at your current position
[     : Reduce tracking sensitivity by 0.5x
]     : Increase tracking sensitivity by 0.5x
ESC   : Quit

SENSITIVITY
-----------
Default sensitivity is 6.0x. Use ] to make the eye chase more aggressively,
or [ to calm it down. The range is 2.0x to 10.0x. If the eye jitters, reduce
sensitivity slightly or improve lighting so the face detector is steadier.
Press T while your face is visible to set your current head position as neutral.

MANUAL RUN
----------
    python3 -m venv .venv
    source .venv/bin/activate
    python -m pip install --upgrade pip
    python -m pip install -r requirements.txt
    python eye.py

To run in a window instead:
    python eye.py --windowed

TROUBLESHOOTING
---------------
- OpenCV missing CascadeClassifier: run repair_camera.command.
- Camera not opening: enable Terminal under System Settings > Privacy & Security
  > Camera, then quit and reopen Terminal.
- No face detected: face the camera, improve front lighting, and move back a bit.
- Disable camera: python eye.py --no-camera
- Tracking is based on face position, not eye-gaze or precise 3D head pose.

PRIVACY
-------
Frames are processed locally on your computer. This application does not upload,
record, or save camera frames.
