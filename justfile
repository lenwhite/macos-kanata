# Kanata launch daemon management (system-level)
# https://github.com/casey/just

# Install and enable the kanata launch daemon (requires sudo)
install:
    sudo ./setup-launch.sh

# Start the kanata service
start:
    @echo "Starting kanata service..."
    sudo launchctl start com.example.kanata

# Stop the kanata service
stop:
    @echo "Stopping kanata service..."
    sudo launchctl stop com.example.kanata

# Restart the kanata service
restart:
    @echo "Restarting kanata service..."
    sudo launchctl kickstart -k system/com.example.kanata
    @echo "Kanata service restarted."

# Uninstall the kanata launch daemon
uninstall:
    @echo "Uninstalling kanata launch daemon..."
    sudo launchctl stop com.example.kanata 2>/dev/null || true
    sudo launchctl bootout system /Library/LaunchDaemons/com.example.kanata.plist
    sudo rm /Library/LaunchDaemons/com.example.kanata.plist
    @echo "Kanata launch daemon uninstalled."

# Show status of the kanata service
status:
    @echo "Kanata service status:"
    launchctl list | grep kanata || echo "Service not found"

# tail the kanata service logs
tail:
    tail -f /Library/Logs/Kanata/*