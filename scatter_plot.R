# Генерация случайных данных
set.seed(123)  # для воспроизводимости
x <- rnorm(100)
y <- rnorm(100)

# Сохранение диаграммы рассеяния в файл со случайным именем
filename <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")
png(filename)
plot(x, y, main="Scatter Plot", xlab="X-axis", ylab="Y-axis")
dev.off()

cat("Scatter plot saved to:", filename, "\n")