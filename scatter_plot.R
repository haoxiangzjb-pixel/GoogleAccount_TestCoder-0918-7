# R script to create a scatter plot and save it with a random filename

# Generate random data for the scatter plot
set.seed(123)  # For reproducible results
x <- rnorm(100, mean = 5, sd = 2)
y <- 2 * x + rnorm(100, mean = 0, sd = 1)

# Generate a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values", 
     pch = 19, 
     col = "blue")
abline(lm(y ~ x), col = "red")  # Add regression line
dev.off()

cat("Scatter plot saved as:", random_name, "\n")