#!/bin/bash
TARGET_DIR="/home/georgi/projects/trxv3/checks/trx_v3/"
# Change this to the appropriate terminal if needed
ECHOTO="/dev/pts/1"
# Check if directory exists before jumping
if [ -d "$TARGET_DIR" ]; then
    cd "$TARGET_DIR" || exit
    echo -e "\e[32mMoved to: $(pwd)\e[0m"
    make flash-bg > $ECHOTO 2>&1
else
    echo -e "\e[31mError: Directory not found\e[0m"
fi
