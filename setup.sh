#!/bin/bash

# Setup script for Sign Language to Text and Speech application
echo "Setting up Sign Language to Text and Speech application..."

# Remove existing virtual environment
echo "Removing existing virtual environment..."
rm -rf venv

# Create new virtual environment
echo "Creating new virtual environment..."
python3 -m venv venv

# Activate virtual environment
echo "Activating virtual environment..."
source venv/bin/activate

# Upgrade pip
echo "Upgrading pip..."
pip install --upgrade pip

# Install packages with specific compatible versions to avoid conflicts
echo "Installing compatible packages..."
pip install numpy==1.21.6
pip install opencv-python==4.6.0.66
pip install tensorflow==2.10.1
pip install keras==2.10.0
pip install cvzone==1.5.6
pip install pyenchant==3.2.2
pip install pyttsx3==2.90
pip install pillow==9.5.0

echo "Setup complete!"
echo ""
echo "To run the application:"
echo "1. Activate the virtual environment: source venv/bin/activate"
echo "2. Run the application: python final_pred.py"
echo ""
echo "Note: Make sure you have a webcam connected and the cnn8grps_rad1_model.h5 file in the current directory."