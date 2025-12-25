#!/bin/bash

# Setup script for kanata configuration
# This script copies kanata configuration files to ~/.kanata

echo "Setting up kanata configuration..."

# Create ~/.kanata directory if it doesn't exist
mkdir -p ~/.kanata

# Copy kanata configuration files
cp kanata-config/kanata.kbd ~/.kanata/
cp kanata-config/kanata.win.kbd ~/.kanata/

echo "Configuration files copied to ~/.kanata/"
echo "Setup complete!"
