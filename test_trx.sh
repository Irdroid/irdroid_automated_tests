#!/bin/bash
################################################################################
# Irdroid USB Infrared TRansceiver V3 - Transmission and Reception Test Script #
################################################################################
# This script tests both the transmission and reception capabilities of the DUT#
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

# locate project directory based on script location
SCRIPT_DIR="$(dirname "$(realpath "$0")")"
"$SCRIPT_DIR/test_dut_tx.sh"
sleep 1
"$SCRIPT_DIR/test_dut_rx.sh"
