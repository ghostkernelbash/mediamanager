
#!/bin/bash

MUSIC_FOLDER="$HOME/Music"

scan_music_folder() {
    clear
    echo "======================================"
    echo "        SCANNING MUSIC FOLDER"
    echo "======================================"
    echo

    total=$(find "$MUSIC_FOLDER" -type f | wc -l)
    mp3=$(find "$MUSIC_FOLDER" -type f -iname "*.mp3" | wc -l)
    mp4=$(find "$MUSIC_FOLDER" -type f -iname "*.mp4" | wc -l)
    wav=$(find "$MUSIC_FOLDER" -type f -iname "*.wav" | wc -l)
    m4a=$(find "$MUSIC_FOLDER" -type f -iname "*.m4a" | wc -l)
    jpg=$(find "$MUSIC_FOLDER" -type f \( -iname "*.jpg" -o -iname "*.jpeg" \) | wc -l)
    png=$(find "$MUSIC_FOLDER" -type f -iname "*.png" | wc -l)

    audio=$((mp3 + wav + m4a))
    video=$((mp4))
    images=$((jpg + png))
    other=$((total - audio - video - images))

    echo "Music folder: $MUSIC_FOLDER"
    echo
    echo "MP3 files:     $mp3"
    echo "WAV files:     $wav"
    echo "M4A files:     $m4a"
    echo "MP4 files:     $mp4"
    echo "JPG files:     $jpg"
    echo "PNG files:     $png"
    echo
    echo "Audio total:   $audio"
    echo "Video total:   $video"
    echo "Image total:   $images"
    echo "Other files:   $other"
    echo "--------------------------------------"
    echo "Total files:   $total"
    echo
    read -p "Press Enter to return to menu..."
}

while true
do
    clear
    echo "======================================"
    echo "        ROBERT'S MEDIA MANAGER"
    echo "======================================"
    echo
    echo "1) Scan Music Folder"
    echo "2) Find Duplicates"
    echo "3) Read MP3 Metadata"
    echo "4) Rename Files"
    echo "5) Search Library"
    echo "6) create report"
    echo "7) exit"
    read -p "Choose an option: " choice

    case $choice in
    1) ./modules/scan.sh; read -p "Press Enter to continue..." ;;
    2) ./modules/duplicates.sh; read -p "Press Enter to continue..." ;;
    3) echo "Metadata reader coming soon..."; read -p "Press Enter..." ;;
    4) echo "Rename tool coming soon..."; read -p "Press Enter..." ;;
    5) echo "Search tool coming soon..."; read -p "Press Enter..." ;;
    6) ./modules/report.sh; read -p "Press Enter to continue..." ;;
    7) exit ;;
    *) echo "Invalid choice."; sleep 2 ;;
esac 
    
done

