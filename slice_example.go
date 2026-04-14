package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func main() {
	// Inicializar la semilla para números aleatorios
	rand.Seed(time.Now().UnixNano())

	// Crear un slice vacío de strings
	var items []string

	// Agregar elementos al slice
	items = append(items, "Elemento 1")
	items = append(items, "Elemento 2")
	items = append(items, "Elemento 3")
	items = append(items, "Elemento 4")
	items = append(items, "Elemento 5")

	// Mostrar el contenido del slice
	fmt.Println("Contenido del slice:")
	for i, item := range items {
		fmt.Printf("%d: %s\n", i+1, item)
	}

	// Generar un nombre de archivo aleatorio
	randomName := fmt.Sprintf("archivo_%d.txt", rand.Intn(10000))

	// Construir el contenido a guardar
	content := ""
	for _, item := range items {
		content += item + "\n"
	}

	// Guardar el contenido en el archivo con nombre aleatorio
	err := os.WriteFile(randomName, []byte(content), 0644)
	if err != nil {
		fmt.Printf("Error al escribir el archivo: %v\n", err)
		return
	}

	fmt.Printf("\nArchivo guardado exitosamente como: %s\n", randomName)
}
