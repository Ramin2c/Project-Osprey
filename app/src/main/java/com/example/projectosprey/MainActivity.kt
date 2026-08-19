package com.example.projectosprey

import android.os.Bundle
import android.view.Gravity
import android.view.KeyEvent
import android.view.MotionEvent
import android.widget.TextView
import android.widget.LinearLayout
import androidx.appcompat.app.AppCompatActivity
import com.example.projectosprey.controller.DroneControlButtons

class MainActivity : AppCompatActivity() {
    private var buttons = DroneControlButtons()
    private lateinit var buttonTextView: TextView

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        val welcomeTextView = TextView(this).apply {
            text = "Hello, Osprey!"
            textSize = 32f
            gravity = Gravity.CENTER
        }

        buttonTextView = TextView(this).apply {
            text = renderButtons(buttons)
            textSize = 32f
            gravity = Gravity.CENTER
        }

        val layout = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER

            addView(welcomeTextView)
            addView(buttonTextView)
        }

        setContentView(layout)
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