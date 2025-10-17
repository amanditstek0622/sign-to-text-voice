#!/bin/bash

# Final working setup script for Sign Language to Text and Speech application
echo "=== Sign Language Application Setup ==="
echo "This script will create a working Python environment for your application."
echo ""

# Check if Python 3.11 is available (more compatible than 3.12)
if command -v python3.11 &> /dev/null; then
    PYTHON_CMD="python3.11"
    echo "Using Python 3.11 (recommended)"
elif command -v python3.10 &> /dev/null; then
    PYTHON_CMD="python3.10"
    echo "Using Python 3.10"
else
    PYTHON_CMD="python3"
    echo "Using system Python 3 (may have compatibility issues)"
fi

# Remove existing virtual environment
echo "Cleaning up existing virtual environment..."
rm -rf venv

# Create new virtual environment
echo "Creating new virtual environment with $PYTHON_CMD..."
$PYTHON_CMD -m venv venv

# Activate virtual environment
echo "Activating virtual environment..."
source venv/bin/activate

# Upgrade pip
echo "Upgrading pip..."
pip install --upgrade pip

# Install packages in specific order to avoid conflicts
echo "Installing NumPy first to control version..."
pip install "numpy<2.0" --no-cache-dir

echo "Installing OpenCV with NumPy 1.x compatibility..."
pip install "opencv-python>=4.6.0,<4.9.0" --no-cache-dir

echo "Installing other packages..."
pip install cvzone pyenchant pyttsx3 pillow --no-cache-dir

echo "Installing TensorFlow..."
pip install tensorflow --no-cache-dir

echo ""
echo "=== Setup Complete! ==="
echo ""
echo "To use the application:"
echo "1. Activate the virtual environment:"
echo "   source venv/bin/activate"
echo ""
echo "2. Run the application:"
echo "   python final_pred.py"
echo ""
echo "Note: Make sure you have:"
echo "- A webcam connected"
echo "- The model file 'cnn8grps_rad1_model.h5' in the current directory"
echo "- The 'white.jpg' file in the current directory"
echo ""

# Test the installation
echo "Testing imports..."
source venv/bin/activate
python -c "
try:
    import numpy as np
    print('✓ NumPy version:', np.__version__)
    import cv2
    print('✓ OpenCV imported successfully')
    import tensorflow as tf
    print('✓ TensorFlow version:', tf.__version__)
    from tensorflow.keras.models import load_model
    print('✓ Keras imported successfully')
    from cvzone.HandTrackingModule import HandDetector
    print('✓ CVZone imported successfully')
    print('\\n✅ All imports successful! Your environment is ready.')
except Exception as e:
    print('❌ Import error:', e)
    print('\\nTry running the setup again or check the error messages above.')
"