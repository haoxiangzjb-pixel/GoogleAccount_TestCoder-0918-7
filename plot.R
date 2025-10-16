# Generate sample data
categories <- c("A", "B", "C", "D")
values <- c(23, 45, 56, 78)

# Create bar plot
barplot(values, 
        names.arg = categories,
        main = "Sample Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "lightblue",
        border = "black")

# Save the plot as a PNG file
png("bar_plot.png", width = 600, height = 400)
barplot(values, 
        names.arg = categories,
        main = "Sample Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "lightblue",
        border = "black")
dev.off()

print("Bar plot created and saved as bar_plot.png")