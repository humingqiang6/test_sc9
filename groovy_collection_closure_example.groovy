#!/usr/bin/env groovy

// Criando um closure para manipular coleções
def processCollection = { collection ->
    // Exemplo de manipulação: dobrar os valores e filtrar apenas números pares
    return collection.findAll { it % 2 == 0 }.collect { it * 2 }
}

// Outro exemplo de closure: soma acumulada
def sumCollection = { collection ->
    return collection.inject(0) { acc, val -> acc + val }
}

// Exemplo de closure para mapear e transformar strings
def processStrings = { stringList ->
    return stringList.collect { it.toUpperCase() }.findAll { it.length() > 3 }
}

// Testando os closures
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def strings = ["hello", "hi", "groovy", "closure", "code"]

println "Coleção original de números: ${numbers}"
println "Após processamento (filtrar pares e dobrar): ${processCollection(numbers)}"
println "Soma de todos os números: ${sumCollection(numbers)}"

println "\nColeção original de strings: ${strings}"
println "Após processamento (mapear para maiúsculas e filtrar por tamanho): ${processStrings(strings)}"

// Demonstração de closure com it implícito
def square = { it * it }
def squaredNumbers = numbers.collect(square)
println "\nNúmeros elevados ao quadrado: ${squaredNumbers}"

// Demonstração de closure com múltiplos parâmetros para eachWithIndex
numbers.eachWithIndex { item, index ->
    println "Índice: ${index}, Valor: ${item}"
}