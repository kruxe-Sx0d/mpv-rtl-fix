#!/bin/bash

# mpv-rtl-fix
# Simple script to fix Persian subtitles in mpv

config_dir="$HOME/.config/mpv"
config_file="$config_dir/mpv.conf"


# add the settings to mpv.conf
enable_fix() {
    mkdir -p "$config_dir"

    echo "" >> "$config_file"
    echo "# Persian RTL subtitle support" >> "$config_file"
    echo "sub-ass-style-overrides=Encoding=-1" >> "$config_file"
    echo "sub-ass-override=yes" >> "$config_file"

    echo "Done! Restart mpv to apply the changes."
}
