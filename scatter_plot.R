# R script to create a scatter plot and save it with a random filename

# Generate some sample data
set.seed(42)  # for reproducible random results
x <- rnorm(100, mean = 50, sd = 15)
y <- 2 * x + rnorm(100, mean = 0, sd = 10)  # linear relationship with some noise

# Create a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot of X vs Y", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = rgb(0.2, 0.4, 0.8, alpha = 0.6),  # semi-transparent blue points
     cex = 1.2)  # point size

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Add grid
grid(col = "lightgray", lty = "dotted", lwd = par("lwd"))

dev.off()

cat("Scatter plot saved as:", random_name, "\n")