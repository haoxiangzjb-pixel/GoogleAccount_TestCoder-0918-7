# R script to generate a bar chart
# Randomly generated script

# Sample data
categories <- c("Product A", "Product B", "Product C", "Product D")
sales <- c(150, 200, 175, 225)

# Create bar chart
barplot(sales,
        names.arg = categories,
        main = "Sales by Product",
        xlab = "Products",
        ylab = "Sales",
        col = rainbow(length(categories)),
        border = "black")

# Print confirmation
print("Bar chart has been created!")