#!/bin/bash

# Setup script for kanata launch daemon (system-level)
# This script must be run with sudo

set -e  # Exit on error

# Check if running with sudo
if [ "$EUID" -ne 0 ]; then
    echo "Error: This script must be run with sudo"
    echo "Usage: sudo ./setup-launch.sh"
    exit 1
fi

echo "Setting up kanata system-level launch daemon..."

# Clean up any existing installation first
echo "Checking for existing installations..."

# Clean up old user-level agent (if it exists)
USER_PLIST=~/.Library/LaunchAgents/com.example.kanata.plist
if [ -f "$USER_PLIST" ]; then
    echo "Found old user-level installation, removing it..."
    launchctl stop com.example.kanata 2>/dev/null || true
    launchctl bootout gui/$(id -u) "$USER_PLIST" 2>/dev/null || true
    rm "$USER_PLIST"
    echo "Old user-level installation removed."
fi

# Clean up existing system-level daemon (if it exists)
SYSTEM_PLIST=/Library/LaunchDaemons/com.example.kanata.plist
if [ -f "$SYSTEM_PLIST" ]; then
    echo "Found existing system-level installation, removing it first..."
    launchctl stop com.example.kanata 2>/dev/null || true
    launchctl bootout system "$SYSTEM_PLIST" 2>/dev/null || true
    echo "Existing system-level installation removed."
fi

# Setup system-level launch daemon (kanata)
echo "Setting up system-level launch daemon..."
mkdir -p /Library/LaunchDaemons
mkdir -p /Library/Logs/Kanata

# TODO: Generate the plist file dynamically instead of copying a template with hard-coded paths
# This would allow the script to work for any user by substituting $USER, $HOME, etc.
# For now, the plist file contains hard-coded paths specific to the original user
cp launch-daemon/com.example.kanata.plist /Library/LaunchDaemons/
chown root:wheel /Library/LaunchDaemons/com.example.kanata.plist
chmod 644 /Library/LaunchDaemons/com.example.kanata.plist
echo "Kanata launch daemon copied to /Library/LaunchDaemons/"
echo "Log directory created at /Library/Logs/Kanata/"

echo ""
echo "Bootstrapping and enabling kanata launch daemon..."
launchctl bootstrap system /Library/LaunchDaemons/com.example.kanata.plist
launchctl enable system/com.example.kanata

echo ""
echo "Starting kanata service..."
launchctl kickstart -k system/com.example.kanata

echo ""
echo "Setup complete! Kanata launch daemon is now enabled and running."
echo ""
echo "To manually start/stop/restart/unload the daemon:"
echo "  sudo launchctl start com.example.kanata"
echo "  sudo launchctl stop com.example.kanata"
echo "  sudo launchctl kickstart -k system/com.example.kanata"
echo "  sudo launchctl bootout system /Library/LaunchDaemons/com.example.kanata.plist"
