#!/usr/bin/env groovy

// Definir algunas variables para usar en la interpolación de cadenas
def nombre = "Juan"
def apellido = "Pérez"
def edad = 30
def ciudad = "Madrid"
def profesion = "desarrollador"

// Ejemplos de cadenas interpoladas en Groovy
println "Hola, me llamo ${nombre} ${apellido} y tengo ${edad} años."
println "Vivo en ${ciudad} y soy ${profesion}."
println "${nombre} ${apellido} es un ${profesion} de ${edad} años."
println "En 5 años, ${nombre} tendrá ${edad + 5} años."
println "La inicial de mi nombre es '${nombre[0]}' y la de mi apellido es '${apellido[0]}'."
println "Hoy es ${new Date()}, y estamos probando la interpolación de cadenas en Groovy."

// Usando expresiones más complejas en la interpolación
def saludo = { "¡Hola!" }
println "${saludo()} ${nombre}, la longitud de tu nombre es ${nombre.length()} y la de tu apellido es ${apellido.length()}."

// Interpolación en cadenas multilínea
def mensaje = """
Información del usuario:
  Nombre: ${nombre}
  Apellido: ${apellido}
  Edad: ${edad}
  Ciudad: ${ciudad}
  Profesión: ${profesion}
"""
println mensaje