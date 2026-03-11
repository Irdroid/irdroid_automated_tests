# irdroid_automated_tests
Automated testing utilities for the USB Infrared Transceiver, USB IrDA Adapter and the PRONTO IR Blaster products.

The utilities in this repository are used for automated testing in production of the Irdroid USB Infrared transceiver, the Irdroid USB IrDA transceiver and the PRONTO USB IR Blaster. Those tests are performed after manufacturing for quality control.

The scripts are as follows:
- test_dut_tx.sh - Used for testing the transmission of IR Signals (Irdroid USB Infrared Transceiver)
- test_dut_rx.sh - Used for testing the reception of IR Signals (Irdroid USB Infrared Transceiver)
- test_trx.sh - combination of both the above for testing transmission and reception. (Irdroid USB Infrared Transceiver)
- test_dut_irda.sh - Used for testing the Irdroid USB IrDA Adapter
- test_pronto_tx.sh - Used for testing the Irdroid PRONTO IR Blaster.

Requirements:
- Properly installed Lirc and lirc-tools packages
- The lircd.conf file delivered in this project
- Properly installed tmux
