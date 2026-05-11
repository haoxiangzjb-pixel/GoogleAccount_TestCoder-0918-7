// Closure para manipular coleções em Groovy

// Closure que filtra elementos pares de uma lista
def filtrarPares = { lista ->
    lista.findAll { it % 2 == 0 }
}

// Closure que mapeia elementos para seus quadrados
def mapearQuadrados = { lista ->
    lista.collect { it * it }
}

// Closure que soma todos os elementos de uma lista
def somarElementos = { lista ->
    lista.sum() ?: 0
}

// Closure que combina múltiplas operações: filtra pares, eleva ao quadrado e soma
def processarColecao = { lista ->
    def pares = filtrarPares(lista)
    def quadrados = mapearQuadrados(pares)
    somarElementos(quadrados)
}

// Exemplo de uso
def numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println "Lista original: ${numeros}"
println "Números pares: ${filtrarPares(numeros)}"
println "Quadrados dos números: ${mapearQuadrados(numeros)}"
println "Soma dos números: ${somarElementos(numeros)}"
println "Soma dos quadrados dos pares: ${processarColecao(numeros)}"

// Closure para trabalhar com strings
def filtrarPorTamanho = { lista, tamanhoMinimo ->
    lista.findAll { it.size() >= tamanhoMinimo }
}

def palavras = ["Groovy", "Java", "Python", "Go", "Ruby", "Kotlin"]
def palavrasLongas = filtrarPorTamanho(palavras, 5)

println "\nPalavras originais: ${palavras}"
println "Palavras com 5+ caracteres: ${palavrasLongas}"

// Closure que transforma coleção usando map e filter combinados
def transformarFiltrar = { lista, filtro, transformacao ->
    lista.findAll(filtro).collect(transformacao)
}

def resultado = transformarFiltrar(
    numeros,
    { it > 5 },
    { it * 3 }
)

println "\nNúmeros > 5 multiplicados por 3: ${resultado}"
