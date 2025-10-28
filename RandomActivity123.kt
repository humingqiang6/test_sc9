package com.example.randomapp

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class RandomActivity123 : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main) // You can replace this with your layout or use setContentView directly
        
        // Display a toast message
        Toast.makeText(this, "This is a random activity with toast!", Toast.LENGTH_SHORT).show()
    }
}