#!/bin/bash

# mpv-rtl-fix
# Simple script to fix Persian subtitles in mpv

config_dir="$HOME/.config/mpv"
config_file="$config_dir/mpv.conf"

# add the settings to mpv.conf
enable_fix() {
    mkdir -p "$config_dir"

    # if config file exists, make a backup first
    if [ -f "$config_file" ]; then
        backup="$config_file.bak.$(date +%Y%m%d-%H%M%S)"
        cp "$config_file" "$backup"
        echo "Backup created: $backup"

        # remove old lines so we don't get duplicates
        grep -v -E '^[[:space:]]*(sub-ass-style-overrides|sub-ass-override)[[:space:]]*=' "$config_file" > "$config_file.tmp"
        mv "$config_file.tmp" "$config_file"
    fi

    # add new settings at the end of the file
    echo "" >> "$config_file"
    echo "# Persian RTL subtitle support" >> "$config_file"
    echo "sub-ass-style-overrides=Encoding=-1" >> "$config_file"
    echo "sub-ass-override=yes" >> "$config_file"

    echo "Done! Restart mpv to apply the changes."
}


# restore one of the backups
restore_backup() {
    backups=( "$config_file".bak.* )

    # if no backup exists, the glob stays as a plain text
    if [ ! -f "${backups[0]}" ]; then
        echo "No backup found."
        return
    fi

    echo "Available backups:"
    i=1
    for b in "${backups[@]}"; do
        echo "$i) $b"
        i=$((i + 1))
    done

    read -p "Enter backup number (0 to cancel): " num

    # check if input is a number
    if ! [[ "$num" =~ ^[0-9]+$ ]]; then
        echo "Invalid input."
        return
    fi

    if [ "$num" -eq 0 ]; then
        echo "Cancelled."
        return
    fi

    if [ "$num" -gt "${#backups[@]}" ]; then
        echo "Invalid number."
        return
    fi

    selected="${backups[$((num - 1))]}"
    cp "$selected" "$config_file"
    echo "Backup restored. Restart mpv."
}


