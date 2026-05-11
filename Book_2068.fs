// 定义图书信息的记录类型
type Book = {
    Title: string
    Author: string
    ISBN: string
    PublishedYear: int
    Price: decimal
}

// 示例：创建一本图书实例
let sampleBook = {
    Title = "F# Programming"
    Author = "Don Syme"
    ISBN = "978-0-123456-78-9"
    PublishedYear = 2023
    Price = 49.99m
}

// 打印图书信息
printfn "图书信息：%A" sampleBook
