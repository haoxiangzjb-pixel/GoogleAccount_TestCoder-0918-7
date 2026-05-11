# Скрипт R для построения диаграммы рассеяния

# Генерация случайных данных
set.seed(123)  # Для воспроизводимости результатов
x <- rnorm(100, mean = 50, sd = 10)
y <- rnorm(100, mean = 50, sd = 10)

# Создание диаграммы рассеяния
png("scatter_plot_result.png", width = 800, height = 600)
plot(x, y,
     main = "Диаграмма рассеяния",
     xlab = "Значения X",
     ylab = "Значения Y",
     pch = 19,
     col = rgb(0.2, 0.4, 0.6, 0.6),
     cex = 1.2)
grid()
dev.off()

cat("Диаграмма рассеяния сохранена в файл: scatter_plot_result.png\n")
