#!/bin/bash

# --- 1. CONFIGURATION (REQUIRED EDITS) ---
EMS_INVITATION_CODE="<REDACTED_EMS_INVITATION_CODE>"
VPN_GATEWAY="https://vpn.example.com/corp-vpn"
VPN_NAME="Corp-VPN"

# --- 2. CORE UTILITY VARIABLES ---
EPCTRL_PATH="/Library/Application Support/Fortinet/FortiClient/bin/epctrl"
SLEEP_TIME=15

echo "Starting FortiClient Deployment Script: EMS Registration and VPN Setup..."

# Step 1: Wait for services to fully initialize (CRITICAL)
echo "Pausing for ${SLEEP_TIME} seconds to allow FortiClient services to start..."
sleep ${SLEEP_TIME}

# Step 2: Check for the control utility
if [ ! -f "$EPCTRL_PATH" ]; then
    echo "ERROR: FortiClient control utility not found at $EPCTRL_PATH. Exiting."
    exit 1
fi

# --- 3. EMS TELEMETRY REGISTRATION ---
echo "Attempting to register with EMS using Invitation Code..."
sudo "$EPCTRL_PATH" -r "$EMS_INVITATION_CODE"

if [ $? -eq 0 ]; then
    echo "Successfully registered FortiClient with EMS."
else
    echo "WARNING: EMS registration failed. Proceeding with VPN setup..."
fi

# --- 4. SSL VPN PROFILE CONFIGURATION ---
echo "Attempting to add SSL VPN connection profile: $VPN_NAME..."

# REVISED COMMAND: Removing the unsupported '-n' flag.
# We are now relying on the utility to either auto-name the connection 
# or to accept the connection without an explicit name set.
# epctrl: -c 2 (SSL VPN type) and -a (gateway address)
sudo "$EPCTRL_PATH" -c 2 -a "$VPN_GATEWAY"

if [ $? -eq 0 ]; then
    echo "Successfully added SSL VPN profile '$VPN_NAME' (Name may default to gateway address)."
    # Add a check here to rename the connection if necessary using a separate command, 
    # but let's test this simpler addition first.
else
    echo "ERROR: Failed to add SSL VPN profile. Ensure FortiClient is running and address is correct."
fi

echo "Deployment script finished."
exit 0
