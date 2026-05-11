-- Tabela de exemplo com métodos e metatables em Lua

-- Define a tabela base (classe)
Local Carro = {}
Carro.__index = Carro

-- Construtor
function Carro:novo(marca, modelo, ano)
    local self = setmetatable({}, Carro)
    self.marca = marca
    self.modelo = modelo
    self.ano = ano
    self.velocidade = 0
    return self
end

-- Método para acelerar
function Carro:acelerar(valor)
    self.velocidade = self.velocidade + valor
    print(self.modelo .. " acelerou para " .. self.velocidade .. " km/h")
end

-- Método para frear
function Carro:frear(valor)
    self.velocidade = math.max(0, self.velocidade - valor)
    print(self.modelo .. " reduziu para " .. self.velocidade .. " km/h")
end

-- Método para exibir informações
function Carro:exibirInfo()
    print(string.format("Carro: %s %s (%d) - Velocidade atual: %d km/h", 
        self.marca, self.modelo, self.ano, self.velocidade))
end

-- Criando instâncias
local carro1 = Carro:novo("Toyota", "Corolla", 2022)
local carro2 = Carro:novo("Honda", "Civic", 2023)

-- Usando os métodos
print("=== Teste com Metatables ===")
carro1:exibirInfo()
carro1:acelerar(50)
carro1:acelerar(30)
carro1:frear(20)

print("\n")

carro2:exibirInfo()
carro2:acelerar(80)

-- Verificando metatable
print("\nMetatable de carro1:", getmetatable(carro1) == Carro)
print("Índice de carro1 aponta para Carro:", Carro.__index == Carro)
