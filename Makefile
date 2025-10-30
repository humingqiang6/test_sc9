# Variable que define el nombre del ejecutable
EXECUTABLE_NAME := my_program

# Genera un nombre aleatorio para el archivo (usando una marca de tiempo)
RANDOM_NAME := $(shell date +%s%N)

# Regla para crear un archivo con el nombre aleatorio que contiene el nombre del ejecutable
random_file:
	@echo $(EXECUTABLE_NAME) > $(RANDOM_NAME).txt
	@echo "Archivo creado: $(RANDOM_NAME).txt con contenido: $(EXECUTABLE_NAME)"

# Opcional: Regla para limpiar archivos generados
clean:
	rm -f *random*.txt *.txt