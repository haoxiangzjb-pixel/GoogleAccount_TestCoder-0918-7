# R script to create a scatter plot and save it with a random filename

# Generate random data for the scatter plot
set.seed(42)  # For reproducible results
x <- rnorm(100)  # 100 random x values from normal distribution
y <- 2 * x + rnorm(100, sd = 0.5)  # y values with some correlation to x

# Create a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = rgb(0.2, 0.4, 0.8, alpha = 0.6),  # semi-transparent blue
     cex = 1.2  # point size
)

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Save the plot as a PNG file with the random name
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,
     col = rgb(0.2, 0.4, 0.8, alpha = 0.6),
     cex = 1.2
)
abline(lm(y ~ x), col = "red", lwd = 2)
dev.off()

cat("Scatter plot saved as:", random_name, "\n")