#!/usr/bin/env python3
"""Simple serial loopback tester

Sends a test message three times to /dev/ttyUSB0 then checks /dev/ttyUSB1 for reception.
Assumes both devices are configured at 9600 8N1.
"""

import time
import serial
import fcntl
import termios      # нови импорти

USB0 = "/dev/ttyUSB0"
USB1 = "/dev/ttyUSB1"
BAUD = 9600

TEST_MESSAGE = b"Hello from Irdroid"

# ANSI escape sequences for colored console output
GREEN = "\033[32m"
RED = "\033[31m"
RESET = "\033[0m"


def open_port(path):
    try:
        return serial.Serial(path, BAUD, timeout=1)
    except serial.SerialException as e:
        print(f"Error opening {path}: {e}")
        return None

def send_and_wait(send_port, recv_port, message, times=3, timeout=5):
    """Send ``message`` ``times`` times on ``send_port`` and listen on ``recv_port``.
    Returns number of complete messages observed on the receive side.
    """
    # send the data
    print(f"Sending test message {message!r} three times on {send_port.port}")
    for _ in range(times):
        send_port.write(message)
        send_port.flush()
        time.sleep(0.1)

    print(f"Waiting for data on {recv_port.port}...")
    received = b""
    count = 0
    start = time.time()
    while time.time() - start < timeout:
        data = recv_port.read(1024)
        if data:
            received += data
            while message.strip() in received:
                count += 1
                received = received.split(message.strip(), 1)[1]
                if count >= times:
                    break
        if count >= times:
            break
    return count


# функции за управление на LED на клавиатурата
KDGETLED = 0x4B31
KDSETLED = 0x4B32
LED_NUM = 0x02

def set_led(mask):
    """Задава състоянието на клавиатурните LED чрез /dev/console."""
    try:
        with open('/dev/console', 'w') as cons:
            fcntl.ioctl(cons, KDSETLED, mask)
    except OSError as e:
        print(f"неуспех при задаване на LED: {e}")

def blink_numlock(times=3, interval=0.5):
    """Мига Num‑Lock `times` пъти с интервал `interval` секунди."""
    for _ in range(times):
        set_led(LED_NUM)
        time.sleep(interval)
        set_led(0)
        time.sleep(interval)


def main():
    print("Opening ports...")
    port0 = open_port(USB0)
    port1 = open_port(USB1)
    if not port0 or not port1:
        print("Failed to open both serial ports. Exiting.")
        return

    # първа фаза: USB0 -> USB1
    count01 = send_and_wait(port0, port1, TEST_MESSAGE, times=3)
    phase1_ok = False
    phase2_ok = False

    if count01 >= 3:
        phase1_ok = True
        print(f"Phase 1 SUCCESS: received {count01} messages on {USB1}")
        # втора фаза: обратното направление
        count10 = send_and_wait(port1, port0, TEST_MESSAGE, times=3)
        if count10 >= 3:
            phase2_ok = True
            print(f"Phase 2 SUCCESS: received {count10} messages on {USB0}")
        else:
            print(f"Phase 2 failure: only got {count10} messages on {USB0}")
    else:
        print(f"Phase 1 failure: only got {count01} messages on {USB1}")

    port0.close()
    port1.close()

    # финален резултат
    if phase1_ok and phase2_ok:
        print(f"{GREEN}Test completed{RESET}")
        blink_numlock()            # мига Num‑Lock, ако всичко е ОК
    else:
        print(f"{RED}Test failed{RESET}")


if __name__ == "__main__":
    main()
