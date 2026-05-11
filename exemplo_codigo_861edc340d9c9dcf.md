# Exemplo de Blocos de Código em Markdown

Este arquivo contém exemplos de blocos de código com sintaxe destacada para diferentes linguagens.

## Python

```python
def saudacao(nome):
    """Função que retorna uma saudação personalizada."""
    return f"Olá, {nome}! Bem-vindo ao Python."

# Exemplo de uso
mensagem = saudacao("Mundo")
print(mensagem)

# Estrutura de dados
numeros = [1, 2, 3, 4, 5]
quadrados = [x**2 for x in numeros]
print(f"Quadrados: {quadrados}")
```

## JavaScript

```javascript
// Função assíncrona para buscar dados
async function buscarDados(url) {
    try {
        const resposta = await fetch(url);
        const dados = await resposta.json();
        return dados;
    } catch (erro) {
        console.error("Erro ao buscar dados:", erro);
        return null;
    }
}

// Arrow function e template literals
const saudar = (nome) => `Olá, ${nome}!`;

console.log(saudar("Desenvolvedor"));
```

## Bash

```bash
#!/bin/bash

# Script de exemplo em Bash
echo "Iniciando o script..."

# Variáveis
NOME="Usuario"
DATA=$(date +"%Y-%m-%d")

echo "Olá, $NOME!"
echo "Data atual: $DATA"

# Loop simples
for i in {1..5}; do
    echo "Contagem: $i"
done

echo "Script finalizado!"
```

## SQL

```sql
-- Consulta para selecionar usuários ativos
SELECT 
    u.id,
    u.nome,
    u.email,
    u.data_criacao
FROM usuarios u
WHERE u.ativo = TRUE
    AND u.data_criacao >= '2024-01-01'
ORDER BY u.data_criacao DESC
LIMIT 10;

-- Inserção de novo registro
INSERT INTO usuarios (nome, email, ativo)
VALUES ('João Silva', 'joao@exemplo.com', TRUE);
```

## HTML/CSS

```html
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Página de Exemplo</title>
    <style>
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .botao {
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        
        .botao:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Bem-vindo!</h1>
        <button class="botao">Clique aqui</button>
    </div>
</body>
</html>
```

## JSON

```json
{
    "projeto": "Exemplo Markdown",
    "versao": "1.0.0",
    "autor": "Desenvolvedor",
    "configuracoes": {
        "tema": "escuro",
        "idioma": "pt-BR",
        "notificacoes": true
    },
    "recursos": [
        "syntax-highlighting",
        "code-blocks",
        "markdown-support"
    ]
}
```

## Rust

```rust
fn main() {
    // Declaração de variável imutável
    let nome = "Mundo";
    
    // Declaração de variável mutável
    let mut contador = 0;
    
    println!("Olá, {}!", nome);
    
    // Loop com condição
    while contador < 5 {
        println!("Contagem: {}", contador);
        contador += 1;
    }
    
    // Pattern matching
    let valor = 42;
    match valor {
        0 => println!("Zero"),
        n if n > 0 => println!("Positivo: {}", n),
        _ => println!("Negativo"),
    }
}
```

---

*Arquivo gerado automaticamente com exemplos de blocos de código.*
