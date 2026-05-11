-- Tabela Lua com métodos usando metatables

-- Definindo a classe Pessoa
Pessoa = {}
Pessoa.__index = Pessoa

-- Construtor
function Pessoa:novo(nome, idade)
    local self = setmetatable({}, Pessoa)
    self.nome = nome
    self.idade = idade
    return self
end

-- Método para apresentar a pessoa
function Pessoa:apresentar()
    return "Olá, meu nome é " .. self.nome .. " e tenho " .. self.idade .. " anos."
end

-- Método para fazer aniversário
function Pessoa:fazerAniversario()
    self.idade = self.idade + 1
    return self.nome .. " agora tem " .. self.idade .. " anos!"
end

-- Método para comparar idades
function Pessoa:compararIdade(outraPessoa)
    if self.idade > outraPessoa.idade then
        return self.nome .. " é mais velho que " .. outraPessoa.nome
    elseif self.idade < outraPessoa.idade then
        return self.nome .. " é mais novo que " .. outraPessoa.nome
    else
        return self.nome .. " e " .. outraPessoa.nome .. " têm a mesma idade"
    end
end

-- Exemplo de uso
local pessoa1 = Pessoa:novo("Alice", 25)
local pessoa2 = Pessoa:novo("Bob", 30)

print(pessoa1:apresentar())
print(pessoa2:apresentar())
print(pessoa1:fazerAniversario())
print(pessoa1:compararIdade(pessoa2))
