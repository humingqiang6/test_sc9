import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate data for multiple lines
x = np.linspace(0, 10, 100)
y1 = np.sin(x)
y2 = np.cos(x)
y3 = np.sin(x) * np.cos(x)
y4 = np.sin(x)**2

# Create the plot with multiple lines
plt.figure(figsize=(10, 6))
plt.plot(x, y1, label='sin(x)', color='red', linewidth=2)
plt.plot(x, y2, label='cos(x)', color='blue', linestyle='--', linewidth=2)
plt.plot(x, y3, label='sin(x)cos(x)', color='green', linestyle=':', linewidth=2)
plt.plot(x, y4, label='sin²(x)', color='magenta', linewidth=2)

# Add titles, labels, and legend
plt.title('Gráfico com Múltiplas Linhas')
plt.xlabel('Eixo X')
plt.ylabel('Eixo Y')
plt.legend()
plt.grid(True)

# Generate random filename
random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f'grafico_aleatorio_{random_string}.png'

# Save the plot to file with random name
plt.savefig(filename)
print(f'Gráfico salvo como {filename}')

# Show the plot
plt.show()