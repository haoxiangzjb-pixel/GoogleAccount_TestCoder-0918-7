# Função em R que gera um histograma e salva em um arquivo com nome aleatório
generate_and_save_histogram <- function(data = NULL, n = 1000) {
  # Se não for fornecido nenhum conjunto de dados, gerar dados aleatórios
  if (is.null(data)) {
    data <- rnorm(n)  # Gerando n valores aleatórios com distribuição normal
  }
  
  # Gerar um nome de arquivo aleatório
  random_string <- paste(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
  filename <- paste0("histogram_", random_string, ".png")
  
  # Salvar o histograma em um arquivo PNG com o nome aleatório
  png(filename, width = 800, height = 600)
  hist(data, 
       main = "Histograma Gerado", 
       xlab = "Valores", 
       ylab = "Frequência", 
       col = "lightblue", 
       border = "black")
  dev.off()
  
  # Retornar o nome do arquivo gerado
  cat("Histograma salvo no arquivo:", filename, "\n")
  return(filename)
}

# Exemplo de uso:
# generate_and_save_histogram()
# generate_and_save_histogram(rnorm(500), n = 500)