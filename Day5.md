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
7. Install and open a controller test app on the Android phone, for example:
   * [GamepadTest](https://play.google.com/store/apps/details?id=com.bammellab.gamepadtest)
   * [Gamepad Tester](https://play.google.com/store/apps/details?id=com.chimera.saturday.evogamepadtester)
8. Press buttons and move sticks on the Nintendo Switch controller. Confirm that the app shows button presses, stick movement, and D-pad input.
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

### 2. Define the first version of a controller interface

Define the smallest possible controller interface for the first drone-control experiment.

For Day 5, only use the Nintendo Switch shoulder buttons:

* `L`: Moving the drone forward
* `ZL`: Moving the drone backward
* `R`: Descending the drone
* `ZR`: Ascending the drone

Do not include other buttongs such sticks, D-pad, `A/B/X/Y`, `+`, `-`, These details can be discovered and added later if the application needs them.

Initial controller model:

```kotlin
data class DroneControlButtons(
    val l: Boolean = false,
    val zl: Boolean = false,
    val r: Boolean = false,
    val zr: Boolean = false
)
```

Expected Joy-Con mapping:

| Joy-Con input | Interface field |
|---|---|
| Left Joy-Con `L` | `l` |
| Left Joy-Con `ZL` | `zl` |
| Right Joy-Con `R` | `r` |
| Right Joy-Con `ZR` | `zr` |

Expected Android mapping:

* `L` may map to `KeyEvent.KEYCODE_BUTTON_L1`.
* `R` may map to `KeyEvent.KEYCODE_BUTTON_R1`.
* `ZL` may map to `KeyEvent.KEYCODE_BUTTON_L2` or `MotionEvent.AXIS_LTRIGGER`.
* `ZR` may map to `KeyEvent.KEYCODE_BUTTON_R2` or `MotionEvent.AXIS_RTRIGGER`.

**NOTE** If `ZL` or `ZR` are reported as analog trigger values instead of button events, we'll need to convert them to `Boolean` using a simple threshold:

```kotlin
val pressed = triggerValue > 0.5f
```

This needs to be investigated further. 

**Expected result:** the team has a minimal controller interface that represents only the four button signals needed for the first drone-control experiment.

**Verification before continuing:** the team agrees that `L`, `ZL`, `R`, and `ZR` are enough for the first experiment, and the next task will verify how Android reports each of these buttons.

### 3. Add the interface to the app and display simple controller values

Add the minimal controller interface to the Android application before connecting it to any drone behavior.

For this step, do not create flight-control logic. The goal is only to prove that the app can receive `L`, `ZL`, `R`, and `ZR` input and display their current state on screen.

Recommended file location:

```text
app/src/main/java/com/example/projectosprey/controller/DroneControlButtons.kt
```

If the `controller` folder does not exist, create it under:

```text
app/src/main/java/com/example/projectosprey/
```

The file should contain only the simple data model from Step 2:

```kotlin
package com.example.projectosprey.controller

data class DroneControlButtons(
    val l: Boolean = false,
    val zl: Boolean = false,
    val r: Boolean = false,
    val zr: Boolean = false
)
```

Use this model from `MainActivity.kt` first. Keep the first implementation small and observable.

The screen needs one `TextView` that is kept as a property of `MainActivity`. The app should update this same `TextView` every time a controller event changes the button state.

Recommended first coding approach:

1. Add a `DroneControlButtons` variable in `MainActivity` to store the latest button state.
2. Add a `TextView` property in `MainActivity` so it can be updated after key events.
3. In `onCreate()`, create the `TextView`, set its first text using `renderButtons(buttons)`, and pass it to `setContentView()`.
4. Override `dispatchKeyEvent(event: KeyEvent)` to detect button press and release events.
5. When a known key code arrives, update the matching field in `DroneControlButtons`.
6. After updating `DroneControlButtons`, call `buttonTextView.text = renderButtons(buttons)` so the new values appear on screen.
7. If `ZL` or `ZR` do not appear as key events, override `dispatchGenericMotionEvent(event: MotionEvent)` and check trigger axes.

The important flow is:

```text
Controller event received
-> update DroneControlButtons
-> call renderButtons(buttons)
-> assign result to buttonTextView.text
-> Android screen shows the latest values
```

Example `MainActivity.kt` structure:

```kotlin
package com.example.projectosprey

import android.os.Bundle
import android.view.Gravity
import android.view.KeyEvent
import android.view.MotionEvent
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity
import com.example.projectosprey.controller.DroneControlButtons

class MainActivity : AppCompatActivity() {
    private var buttons = DroneControlButtons()
    private lateinit var buttonTextView: TextView

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        buttonTextView = TextView(this).apply {
            text = renderButtons(buttons)
            textSize = 32f
            gravity = Gravity.CENTER
        }

        setContentView(buttonTextView)
    }

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        val isPressed = event.action == KeyEvent.ACTION_DOWN
        val isReleased = event.action == KeyEvent.ACTION_UP

        if (!isPressed && !isReleased) {
            return super.dispatchKeyEvent(event)
        }

        val handled = when (event.keyCode) {
            KeyEvent.KEYCODE_BUTTON_L1 -> {
                buttons = buttons.copy(l = isPressed)
                true
            }
            KeyEvent.KEYCODE_BUTTON_L2 -> {
                buttons = buttons.copy(zl = isPressed)
                true
            }
            KeyEvent.KEYCODE_BUTTON_R1 -> {
                buttons = buttons.copy(r = isPressed)
                true
            }
            KeyEvent.KEYCODE_BUTTON_R2 -> {
                buttons = buttons.copy(zr = isPressed)
                true
            }
            else -> false
        }

        if (handled) {
            buttonTextView.text = renderButtons(buttons)
            return true
        }

        return super.dispatchKeyEvent(event)
    }

    override fun dispatchGenericMotionEvent(event: MotionEvent): Boolean {
        val zlValue = event.getAxisValue(MotionEvent.AXIS_LTRIGGER)
        val zrValue = event.getAxisValue(MotionEvent.AXIS_RTRIGGER)

        val newButtons = buttons.copy(
            zl = zlValue > 0.5f,
            zr = zrValue > 0.5f
        )

        if (newButtons != buttons) {
            buttons = newButtons
            buttonTextView.text = renderButtons(buttons)
            return true
        }

        return super.dispatchGenericMotionEvent(event)
    }

    private fun renderButtons(buttons: DroneControlButtons): String = """
        L:  ${buttons.l}
        ZL: ${buttons.zl}
        R:  ${buttons.r}
        ZR: ${buttons.zr}
    """.trimIndent()
}
```

In this example, `renderButtons()` does not print by itself. It only creates the text. The screen changes because the result is assigned to:

```kotlin
buttonTextView.text = renderButtons(buttons)
```

Expected display text:

```text
L:  false
ZL: false
R:  false
ZR: false
```

When a button is pressed, its value should change to `true`. When the button is released, its value should change back to `false`.

Keep this step focused. Do not add drone commands, Bluetooth connection management, calibration, or safety behavior yet.

**Expected result:** the app contains the `DroneControlButtons` model and shows live `true` or `false` values for `L`, `ZL`, `R`, and `ZR` on the Android phone screen.

**Verification before continuing:** pair the Joy-Con controller, run the app on the Android phone (as you learned before), press each of `L`, `ZL`, `R`, and `ZR`, and confirm that the matching value changes on screen.

### 4. Note reliability, usability, and mapping questions.

## Expected outcome

The team can observe basic controller input and has a documented starting interface.

## Notes / open questions

* Which input mappings feel natural and safe?
* What should happen when a controller disconnects or sends unexpected data?
