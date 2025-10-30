// Groovy closure for filtering a list
def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Example usage:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println "Even numbers: ${evenNumbers}"

def greaterThanFive = filterClosure(numbers) { it > 5 }
println "Numbers greater than 5: ${greaterThanFive}"

// More generic filter function using closure
def createFilter = { predicate ->
    return { list -> list.findAll(predicate) }
}

// Example of using the createFilter closure
def stringList = ["apple", "banana", "cherry", "date"]
def longWords = createFilter({ it.length() > 5 })(stringList)
println "Words with length > 5: ${longWords}"