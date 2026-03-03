# irdroid_automated_tests
Automated testing utilities for the USB Infrared Transceiver

The utilities in this repository are used for automated testing in production of the Irdroid USB Infrared transceiver, after manufacturing for proving functionality and for quality control.

The scripts are as follows:
- test_dut_tx.sh - Used for testing the transmission of IR Signals
- test_dut_rx.sh - Used for testing the reception of IR Signals
- test_trx - combination of both the above for testing transmission and reception.

Requirements:
- Properly installed Lirc and lirc-tools packages
- The lircd.conf file delivered in this project
- Properly installed tmux
