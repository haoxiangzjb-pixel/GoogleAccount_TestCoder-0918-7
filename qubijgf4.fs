// F# record type to represent book information
type Book = {
    Id: int
    Title: string
    Author: string
    ISBN: string
    PublicationYear: int
    Genre: string
    Price: decimal
    Publisher: string option
}

// Example usage
let sampleBook = {
    Id = 1
    Title = "The F# Programming Language"
    Author = "Microsoft Press"
    ISBN = "978-1234567890"
    PublicationYear = 2023
    Genre = "Programming"
    Price = 49.99m
    Publisher = Some "Microsoft Press"
}

printfn "Sample book: %A" sampleBook

// Additional functions to work with books
let isClassicBook (book: Book) = 
    2025 - book.PublicationYear > 50

let getBookDescription (book: Book) = 
    sprintf "%s by %s (%d)" book.Title book.Author book.PublicationYear