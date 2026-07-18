#!/bin/bash

# --- CONFIGURATION (EDIT THIS LINE) ---
EMS_INVITATION_CODE="<REDACTED_EMS_INVITATION_CODE>"

# --- CORE REGISTRATION LOGIC ---
EPCTRL_PATH="/Library/Application Support/Fortinet/FortiClient/bin/epctrl"
SLEEP_TIME=15

echo "Starting FortiClient EMS Registration Script..."

# Step 1: Wait for services to fully initialize (CRITICAL)
echo "Pausing for ${SLEEP_TIME} seconds to allow FortiClient services to start..."
sleep ${SLEEP_TIME}

# Step 2: Check for the control utility
if [ -f "$EPCTRL_PATH" ]; then
    echo "Attempting to register with EMS using Invitation Code..."

    # Run the registration command as root
    sudo "$EPCTRL_PATH" -r "$EMS_INVITATION_CODE"

    if [ $? -eq 0 ]; then
        echo "Successfully registered FortiClient with EMS."
    else
        echo "ERROR: EMS registration failed. Check invitation code and network path."
    fi
else
    echo "ERROR: FortiClient control utility not found at $EPCTRL_PATH."
fi

exit 0
