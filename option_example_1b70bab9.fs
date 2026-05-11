// Ejemplo de uso del tipo Option en F# para manejar valores nulos

// Función que simula buscar un usuario por ID
let findUserById (id: int) : string option =
    match id with
    | 1 -> Some "Alice"
    | 2 -> Some "Bob"
    | _ -> None

// Función que obtiene la longitud de un nombre si existe
let getNameLength (nameOption: string option) : int option =
    match nameOption with
    | Some name -> Some (name.Length)
    | None -> None

// Uso de Option.bind para encadenar operaciones
let getUserLengthById (id: int) : int option =
    findUserById id |> getNameLength

// Programa principal
[<EntryPoint>]
let main argv =
    printfn "Ejemplo de uso de Option en F#\n"
    
    // Casos con valores existentes
    let user1 = findUserById 1
    match user1 with
    | Some name -> printfn "Usuario 1 encontrado: %s" name
    | None -> printfn "Usuario 1 no encontrado"
    
    let user2 = findUserById 2
    match user2 with
    | Some name -> printfn "Usuario 2 encontrado: %s" name
    | None -> printfn "Usuario 2 no encontrado"
    
    // Caso sin valor (None en lugar de null)
    let user3 = findUserById 999
    match user3 with
    | Some name -> printfn "Usuario 3 encontrado: %s" name
    | None -> printfn "Usuario 3 no encontrado (None)"
    
    // Usando Option.map
    let length1 = user1 |> Option.map (fun name -> name.Length)
    match length1 with
    | Some len -> printfn "Longitud del nombre del usuario 1: %d" len
    | None -> printfn "No se pudo obtener la longitud"
    
    // Usando función encadenada
    let length3 = getUserLengthById 999
    match length3 with
    | Some len -> printfn "Longitud: %d" len
    | None -> printfn "No se pudo obtener la longitud para el ID 999"
    
    // Usando Option.defaultValue
    let safeName = findUserById 999 |> Option.defaultValue "Desconocido"
    printfn "Nombre seguro: %s" safeName
    
    printfn "\nPresione Enter para salir..."
    System.Console.ReadLine() |> ignore
    0
