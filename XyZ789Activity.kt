package com.example.toastdemo

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class XyZ789Activity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Display a toast message immediately when the activity is created
        Toast.makeText(this, "Welcome to the Toast Activity!", Toast.LENGTH_LONG).show()
        
        // You can set your content view here if needed
        // setContentView(R.layout.activity_xyz789)
    }
}