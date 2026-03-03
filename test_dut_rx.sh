#!/bin/bash
###############################################################################
# Irdroid USB Infrared TRansceiver V3 - Reception Test Script                 #
###############################################################################
# This script tests the DUT's ability to receive remote signals from the      # 
# TESTER (Another USB Infrared Transceiver with confirmed functionality ).    #
# It starts two lircd instances: one to send signals (TESTER) and another to  #
# listen for signals (DUT RX).                                                #
# The script waits for specific signals and counts how many times a particular#
# signal is received.                                                         #
# If the expected signal is received a certain number of times, it indicates  #
# that the RX test is successful.                                             #
#                                                                             #
# Requirements:                                                               #
# - Installed Lirc package, lirc-tools and its dependencies.                  #                        
# - The TESTER must be properly configured and connected to the system first. #
#   e.g enumerated as /dev/lirc0.                                             #
# - The lircd.conf file must contain the correct configuration for the remote #
#   use the lircd.conf file provided in the project.                          #
# - The script must be run with appropriate permissions to access the LIRC    #
#   devices.                                                                  #
# - The script uses tmux to run the auto_rx.sh script in a separate session.  # 
###############################################################################

# determine directory of this script (project root)
SCRIPT_DIR="$(dirname "$(realpath "$0")")"

# Initialize a counter
count=0
# Set timeout in seconds
TIMEOUT_SECONDS=10
export LIRC_SOCKET_PATH=/run/lirc/lircd1
echo "Starting lircd instance 0 to send remote signals TESTER.."
sudo lircd -a -P /var/run/lirc/lircd.pid -o /var/run/lirc/lircd -d /dev/lirc0 --listen=8765 /etc/lirc/lircd.conf
echo "Starting lircd instance 1 to listen for remote signals DUT RX.."
sudo nice -n -21 lircd -a --immediate-init -P /var/run/lirc/lircd1.pid -o /var/run/lirc/lircd1 -d /dev/lirc1 --listen=8766 /etc/lirc/lircd.conf
sudo sh -c 'setleds +num < /dev/console'
sleep 1
sudo sh -c 'setleds -num < /dev/console'
LOCK_FILE0="/var/run/lirc/lircd.pid"
LOCK_FILE1="/var/run/lirc/lircd1.pid"

if [ -f "$LOCK_FILE0" ]; then
    LIRCD_PID0=$(cat "$LOCK_FILE0")
    echo "LIRC instance 0 is running with PID: $LIRCD_PID0"
else
    echo "Lock file not found."
fi

if [ -f "$LOCK_FILE1" ]; then
    LIRCD_PID1=$(cat "$LOCK_FILE1")
    echo "LIRC instance 1 is running with PID: $LIRCD_PID1"
else
    echo "Lock file not found."
fi

echo "Waiting for remote signals (10s timeout)..."
# launch the helper script from the same project directory

tmux new-session -d -s auto_irtx "$SCRIPT_DIR/auto_rx.sh"
# Use process substitution so variables stay in the main shell
while read -t $TIMEOUT_SECONDS line; do
    # If read fails (exit code > 128), it's a timeout
    if [ $? -gt 128 ]; then
        echo "No signal received for $TIMEOUT_SECONDS seconds. Exiting."
        exit 1
    fi
    printf "DUT Received signal from TESTER: %s\n" "$line"
    case "$line" in
        "PLAY_PRESSED")
            ((count++))
            sudo sh -c 'setleds +num < /dev/console'
            echo "Button pressed $count time(s)"
            sudo sh -c 'setleds -num < /dev/console'

            if [ $count -eq 3 ]; then
                echo "RX test completed"
                sleep 1
                sudo sh -c 'setleds +num < /dev/console'
                sleep 1
                sudo sh -c 'setleds -num < /dev/console'
                sudo kill $LIRCD_PID0
                sudo kill $LIRCD_PID1
                exit 0
            fi
            ;;
    esac
done < <(ircat myscript)

# This part runs if the loop exits due to a timeout
echo "Script timed out."
sudo kill $LIRCD_PID0
sudo kill $LIRCD_PID1 
exit 1
