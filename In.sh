#!/bin/bash

# Update and install necessary packages
sudo apt-get update
sudo apt-get install -y curl

# Make bot.sh executable
chmod +x bot.sh

echo "Installation complete. You can now run the bot using ./bot.sh"
