import matplotlib.pyplot as plt
import numpy as np
import random
import string
import os

# Generate random filename
def random_filename(ext):
    letters = string.ascii_lowercase
    name = ''.join(random.choice(letters) for i in range(10))
    return f"{name}.{ext}"

# Create x values
x = np.linspace(0, 10, 100)

# Create multiple y values for different lines
y1 = np.sin(x)
y2 = np.cos(x)
y3 = np.tan(x)
y4 = np.exp(-x)

# Create the plot with multiple lines
plt.figure(figsize=(10, 6))
plt.plot(x, y1, label='sin(x)', linewidth=2)
plt.plot(x, y2, label='cos(x)', linewidth=2)
plt.plot(x, y3, label='tan(x)', linewidth=2)
plt.plot(x, y4, label='exp(-x)', linewidth=2)

# Add labels and title
plt.xlabel('X values')
plt.ylabel('Y values')
plt.title('Multiple Lines Plot')
plt.legend()
plt.grid(True, alpha=0.3)

# Generate random filename and save the plot
filename = random_filename('png')
plt.savefig(filename)
print(f"Plot saved as {filename}")

# Also show the plot
plt.show()