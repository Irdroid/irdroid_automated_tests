#!/bin/bash
# determine directory of this script (project root)
SCRIPT_DIR="$(dirname "$(realpath "$0")")"
python3 $SCRIPT_DIR/python/test_dut_irda.py > /dev/pts/1 2>&1 &
