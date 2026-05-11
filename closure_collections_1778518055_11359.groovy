// Closure em Groovy para manipular coleções

// Closure que filtra elementos pares de uma lista
def filtrarPares = { lista ->
    lista.findAll { it % 2 == 0 }
}

// Closure que mapeia elementos para seus quadrados
def mapearQuadrados = { lista ->
    lista.collect { it * it }
}

// Closure que reduz uma lista somando todos os elementos
def somarElementos = { lista ->
    lista.sum() ?: 0
}

// Closure que combina múltiplas operações em uma coleção
def processarColecao = { lista ->
    def resultado = [:]
    resultado.original = lista
    resultado.pares = filtrarPares(lista)
    resultado.quadrados = mapearQuadrados(lista)
    resultado.soma = somarElementos(lista)
    resultado.media = lista ? resultado.soma / lista.size() : 0
    return resultado
}

// Exemplo de uso
def numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println "=== Manipulação de Coleções com Closures em Groovy ==="
println "\nLista original: ${numeros}"
println "\nNúmeros pares: ${filtrarPares(numeros)}"
println "Quadrados dos números: ${mapearQuadrados(numeros)}"
println "Soma dos elementos: ${somarElementos(numeros)}"

def processado = processarColecao(numeros)
println "\n=== Resultado Completo do Processamento ==="
processado.each { chave, valor ->
    println "${chave}: ${valor}"
}

// Demonstração com outra coleção
def frutas = ["maçã", "banana", "laranja", "uva"]
println "\n=== Exemplo com Strings ==="
println "Frutas originais: ${frutas}"
println "Frutas em maiúsculas: ${frutas.collect { it.toUpperCase() }}"
println "Frutas com mais de 5 letras: ${frutas.findAll { it.length() > 5 }}"
