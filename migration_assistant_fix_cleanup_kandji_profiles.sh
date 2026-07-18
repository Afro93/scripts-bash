#!/bin/bash

echo "🔍 Checking for Kandji / Restriction profiles..."

# List all profiles
sudo profiles show -type configuration > /tmp/all_profiles.txt

# Look for Kandji-related identifiers or restriction payloads
grep -E "Kandji|Restriction|AirDrop|MigrationAssistant|Sharing|applicationaccess" /tmp/all_profiles.txt

echo ""
read -p "⚠️ Do you want to remove ALL Kandji-related profiles found above? (y/n): " confirm

if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
    for id in $(grep "profileIdentifier" /tmp/all_profiles.txt | awk '{print $3}'); do
        echo "🗑 Removing profile: $id"
        sudo profiles remove -identifier "$id"
    done
    echo "✅ Cleanup complete. Please reboot your Mac."
else
    echo "❌ No profiles removed."
fi

