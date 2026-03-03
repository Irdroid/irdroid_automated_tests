!#/bin/bash
irsend -a localhost:8766 SEND_ONCE Samsung_TV KEY_VOLUMEDOWN
irsend -a localhost:8766 SEND_ONCE Samsung_TV KEY_VOLUMEUP
sleep 1
irsend -a localhost:8766 SEND_ONCE Samsung_TV KEY_VOLUMEUP
sleep 1
irsend -a localhost:8766 SEND_ONCE Samsung_TV KEY_VOLUMEUP
