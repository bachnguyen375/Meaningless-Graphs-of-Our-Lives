# Meaningless Graphs of Our Lives - Face Graphing Algorithm
### Processing + OpenCV + BoofCV

## Description 

This project captures a face from a webcam, extracts SURF feature points using BoofCV, saves the points to a CSV file, and generates generative-art visualizations based on those features. The system can also reload previously recorded points to create new artwork layers.

---

## Features

# Live Camera + Face Detection
- Displays a mirrored live webcam feed.
- Uses **OpenCV** to detect faces in real time.
- Draws a bounding box around detected faces.

# Face Capture
- Press **SPACE** to capture the face currently detected on-screen.
- The cropped face is stored as a `PImage`.
- Webcam automatically stops after capture.

# SURF Feature Extraction (BoofCV)
- After capturing, BoofCV’s `SimpleDetectDescribePoint` runs on the cropped face.
- Extracts keypoint coordinates and radius values.
- Saves all feature points into `data/recorded_data.csv`.

# Generative Visualization
- Uses custom functions (`func1`, `func2`, `func3`, `func4`, `func5`) to create abstract or algorithmic artwork from the captured feature points.
- Press **n** to load saved data and generate full chart visualizations.

# Saving
- Press **s** to save the current image.
- Press **d** to display image frames from the `/frames` directory.

---

## How to Use

1. Run the sketch
2. Fit the face until the green square shows up
3. Watch until 1st function is satisfactorily drawn
4. Press n to reveal the full image
5. Press s to save

---

## Shortcut Explain

| Key | Action |
|-----|--------|
| **SPACE** | Detect and crop the face; stop webcam |
| **n** | Load CSV and generate visual functions |
| **s** | Save current frame |
| **d** | Display sequences from `/frames` |
| **0** | Stop draw loop |
| **2** | Resume draw loop |
| **Mouse click** | Generate new shape based on clicked coordinates |
(not the most intuitive I know ;-;)

---

## Code Overview

- **`mainfunc()`**: Handle most of the interface logistic and contain facial recognition code
- **`makeData()`**: Extract special facial points and store as int in a recorded_data.csv file 
- **`getData()`**: Export data from csv file into an array
- **`function()`**: Store the 5 functions to draw the art
- **`finalSketch()`**: Save the iteration and display all the iterations at once

---

## Dependencies

### Processing Libraries (Install via PDE)
- **OpenCV for Processing**
- **Video**

## External JARs (Add manually)
- You must add these BoofCV modules:

## Note

- Color is change for better visualization per each graphs
- Reduced to 5 graphs better iterations for clarity (different from first aim in Reflection)# Meaningless-Graphs-of-Our-Lives
