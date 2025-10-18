# 生成示例数据
data <- data.frame(
  category = c("A", "B", "C", "D", "E"),
  values = c(23, 45, 56, 78, 32)
)

# 绘制柱状图
barplot(data$values, 
        names.arg = data$category,
        main = "Bar Chart Example",
        xlab = "Category",
        ylab = "Values",
        col = "skyblue",
        border = "black")

# 保存图形到文件
png("bar_chart.png", width = 800, height = 600)
barplot(data$values, 
        names.arg = data$category,
        main = "Bar Chart Example",
        xlab = "Category",
        ylab = "Values",
        col = "skyblue",
        border = "black")
dev.off()

# 打印数据框
print(data)