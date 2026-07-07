#!/bin/bash

MUSIC_FOLDER="$HOME/Music"

clear
echo "======================================"
echo "          MEDIA SCAN"
echo "======================================"
echo

echo "Scanning..."

total=$(find "$MUSIC_FOLDER" -type f | wc -l)

echo
echo "Total files found: $total"
echo
echo "Scan complete."
