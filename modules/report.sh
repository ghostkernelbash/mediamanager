#!/bin/bash

LOGDIR="$HOME/Projects/MediaManager/logs"

mkdir -p "$LOGDIR"

REPORT="$LOGDIR/report_$(date +%Y%m%d_%H%M%S).txt"

echo "======================================" > "$REPORT"
echo "      ROBERT'S MEDIA MANAGER" >> "$REPORT"
echo "======================================" >> "$REPORT"
echo >> "$REPORT"
echo "Date: $(date)" >> "$REPORT"
echo >> "$REPORT"

total=$(find "$HOME/Music" -type f | wc -l)

echo "Total files: $total" >> "$REPORT"

echo
echo "Report saved to:"
echo "$REPORT"
