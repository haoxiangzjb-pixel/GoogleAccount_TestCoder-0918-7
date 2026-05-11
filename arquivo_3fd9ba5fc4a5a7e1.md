# Exemplo de Blocos de Código em Markdown

Este arquivo demonstra vários blocos de código com destaque de sintaxe.

## Python

```python
def saudacao(nome):
    return f"Olá, {nome}! Bem-vindo ao Python."

print(saudacao("Mundo"))
```

## JavaScript

```javascript
const saudacao = (nome) => {
    console.log(`Olá, ${nome}! Bem-vindo ao JavaScript.`);
};

saudacao("Mundo");
```

## Bash

```bash
#!/bin/bash
echo "Olá, Mundo! Bem-vindo ao Bash."
```

## SQL

```sql
SELECT nome, email
FROM usuarios
WHERE ativo = TRUE
ORDER BY nome ASC;
```

## HTML e CSS

```html
<!DOCTYPE html>
<html>
<head>
    <style>
        body { font-family: Arial, sans-serif; }
        .destaque { color: blue; }
    </style>
</head>
<body>
    <p class="destaque">Olá, Mundo!</p>
</body>
</html>
```

## JSON

```json
{
  "projeto": "Exemplo Markdown",
  "versao": 1.0,
  "ativo": true,
  "tags": ["markdown", "codigo", "exemplo"]
}
```
