# R script to create a scatter plot and save it with a random filename

# Generate some random data for the scatter plot
set.seed(42)  # For reproducible results
x <- rnorm(100, mean = 50, sd = 15)
y <- rnorm(100, mean = 60, sd = 10)

# Create a random filename
random_string <- paste(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
plot_filename <- paste0("scatter_plot_", random_string, ".png")

# Create the scatter plot
png(filename = plot_filename, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot of Random Data", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = rgb(0.2, 0.4, 0.8, alpha = 0.6),  # semi-transparent blue points
     cex = 1.2)  # size of points

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Add grid
grid(col = "gray", lty = "dotted", lwd = 1)

dev.off()

cat("Scatter plot saved as:", plot_filename, "\n")