!#/bin/bash
SCRIPT_DIR="$(dirname "$(realpath "$0")")"
irsend -d $SCRIPT_DIR/../lircd1 SEND_ONCE Samsung_TV MUTE
irsend -d $SCRIPT_DIR/../lircd1 SEND_ONCE Samsung_TV KEY_VOLUMEUP
irsend -d $SCRIPT_DIR/../lircd1 SEND_ONCE Samsung_TV MUTE
irsend -d $SCRIPT_DIR/../lircd1 SEND_ONCE Samsung_TV KEY_VOLUMEUP
irsend -d $SCRIPT_DIR/../lircd1 SEND_ONCE Samsung_TV MUTE
irsend -d $SCRIPT_DIR/../lircd1 SEND_ONCE Samsung_TV KEY_VOLUMEUP
irsend -d $SCRIPT_DIR/../lircd1 SEND_ONCE Samsung_TV MUTE
irsend -d $SCRIPT_DIR/../lircd1 SEND_ONCE Samsung_TV KEY_VOLUMEUP
