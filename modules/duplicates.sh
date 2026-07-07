#!/bin/bash

MUSIC_FOLDER="$HOME/Music"

clear
echo "======================================"
echo "       DUPLICATE FILE SCANNER"
echo "======================================"
echo
echo "Scanning..."
echo

find "$MUSIC_FOLDER" -type f -exec sha256sum "{}" \; | \
sort | \
awk '
{
    if ($1 == lasthash)
    {
        print "Duplicate Found:"
        print "  " lastfile
        print "  " $2
        print ""
    }

    lasthash = $1
    lastfile = $2
}
'

echo
echo "Scan complete."
