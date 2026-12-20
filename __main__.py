print(f"Start")

import time
import pyautogui
import os
import platform
import subprocess

if False:
    STEAM_APP_ID = "2062430"
    steam_uri = f"steam://rungameid/{STEAM_APP_ID}"

    system = platform.system()
    if system == "Windows":
        os.startfile(steam_uri)
    elif system == "Darwin":  # macOS
        subprocess.run(["open", steam_uri], check=True)
    else:  # Linux
        subprocess.run(["xdg-open", steam_uri], check=True)

# Searched in priority order (first match gets clicked)
TARGET_IMAGES = [
    #"images/games/BALLxPIT/images/return.png",
    "images/games/BALLxPIT/images/whoa.png",
    "images/games/BALLxPIT/images/retry.png",
    "images/games/BALLxPIT/images/cool.png",
]
CONFIDENCE = 0.8

def find_and_click_any():
    # Take one screenshot to reuse for all images
    screenshot = pyautogui.screenshot()

    for img in TARGET_IMAGES:
        try:
            box = pyautogui.locate(img, screenshot, confidence=CONFIDENCE)
            if box:
                x, y = pyautogui.center(box)
                pyautogui.moveTo(x, y, duration=0.05)
                pyautogui.mouseDown()
                time.sleep(0.05)
                pyautogui.mouseUp()
                print(f"Clicked {img} at ({x}, {y})")
                return True
        except pyautogui.ImageNotFoundException:
            continue

    return False

print("Searching... Press Ctrl+C to stop.")
while True:
    if find_and_click_any():
        time.sleep(1.0)  # Cooldown after clicking
    else:
        time.sleep(0.2)
