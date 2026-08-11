# Day 5 — Controller Exploration

## Goal

Explore the controller experience and establish an initial, implementation-neutral input interface.

## Topics

* Controller capabilities, connection options, and input mapping.
* Input normalization and calibration concepts.
* Safe, observable controller experiments.

## Tasks

### 1. Connect and verify the Nintendo Switch controllers

Before writing code, connect the Nintendo Switch controller to the Android phone over Bluetooth and confirm that Android detects it as an input device.

Use one controller first. After the first controller works reliably, repeat the same steps for the second controller if needed.

Steps:

1. Charge the Nintendo Switch controller.
2. On the Android phone, open **Settings > Bluetooth**.
3. Enable Bluetooth.
4. Put the Nintendo Switch controller into pairing mode.
   * For Joy-Con controllers, hold the small pairing button on the rail until the lights start moving.
   * For a Nintendo Switch Pro Controller, hold the pairing button near the USB-C port until the lights start moving.
5. On the Android phone, select the controller from the list of available Bluetooth devices.
6. Wait until Android shows the controller as connected.
7. Open any Android screen where directional or button input can be observed, or use a simple gamepad tester app if available.
8. Press buttons and move sticks to confirm that the phone receives input.

Record:

* Controller type: Joy-Con left, Joy-Con right, pair of Joy-Cons, or Pro Controller.
* Bluetooth device name shown by Android.
* Android phone model.
* Android version.
* Whether pairing succeeded.
* Whether buttons and sticks are detected.
* Any delay, disconnect, repeated input, missing input, or pairing issue.

**Expected result:** at least one Nintendo Switch controller is paired with the Android phone and produces observable input.

**Verification before continuing:** the team can press buttons or move sticks on the controller and see that the Android phone reacts to the input.

### 2. Define the first version of a controller interface.
### 3. Read and display simple controller values.
### 4. Note reliability, usability, and mapping questions.

## Expected outcome

The team can observe basic controller input and has a documented starting interface.

## Notes / open questions

* Which input mappings feel natural and safe?
* What should happen when a controller disconnects or sends unexpected data?
