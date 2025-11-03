#!/usr/bin/env groovy

// Closure para manipular coleções - exemplo mais avançado
def manipulateCollection = { collection, operation ->
    switch(operation) {
        case "squareEven":
            return collection.findAll { it % 2 == 0 }.collect { it ** 2 }
        case "cubeOdd":
            return collection.findAll { it % 2 != 0 }.collect { it ** 3 }
        case "filterAndSort":
            return collection.findAll { it > 5 }.sort()
        case "doubleAndReverse":
            return collection.collect { it * 2 }.reverse()
        default:
            return collection
    }
}

// Exemplo de uso
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println "Coleção original: ${numbers}"

// Aplicando diferentes operações usando o closure
println "Números pares elevados ao quadrado: ${manipulateCollection(numbers, 'squareEven')}"
println "Números ímpares elevados ao cubo: ${manipulateCollection(numbers, 'cubeOdd')}"
println "Números maiores que 5 ordenados: ${manipulateCollection(numbers, 'filterAndSort')}"
println "Todos os números dobrados e revertidos: ${manipulateCollection(numbers, 'doubleAndReverse')}"

// Outro closure para processar strings
def processStringCollection = { strings ->
    return strings.findAll { it.length() >= 3 }
                  .collect { it.reverse() }
                  .sort { it.length() }
}

def words = ["Groovy", "closure", "code", "hi", "programming", "AI"]
println "\nColeção original de strings: ${words}"
println "Strings processadas (reversas, com mais de 3 caracteres, ordenadas por tamanho): ${processStringCollection(words)}"