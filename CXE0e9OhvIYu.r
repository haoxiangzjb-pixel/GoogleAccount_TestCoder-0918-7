# Randomly named R script to create a bar chart

# Generate sample data
data <- c(15, 28, 34, 47, 22, 39)
labels <- c("Product A", "Product B", "Product C", "Product D", "Product E", "Product F")

# Create a bar chart
barplot(data,
        names.arg = labels,
        main = "Sales by Product",
        xlab = "Products",
        ylab = "Sales (in thousands)",
        col = rainbow(length(data)),
        border = "black")

# Print confirmation
cat("Bar chart generated successfully!\n")

# Optional: Save the plot as an image
# png("bar_chart_output.png", width = 800, height = 600)
# barplot(data,
#         names.arg = labels,
#         main = "Sales by Product",
#         xlab = "Products",
#         ylab = "Sales (in thousands)",
#         col = rainbow(length(data)),
#         border = "black")
# dev.off()