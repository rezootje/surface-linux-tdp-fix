#!/bin/bash
set -e

echo "Installing Surface TDP Fix..."

# Move files
sudo cp surface-tdp-fix.sh /usr/local/bin/
sudo chmod +x /usr/local/bin/surface-tdp-fix.sh
sudo cp surface-tdp.service /etc/systemd/system/

# Enable service
sudo systemctl daemon-reload
sudo systemctl enable surface-tdp.service
sudo systemctl start surface-tdp.service

echo "Installation complete. Hardware is now on a leash."