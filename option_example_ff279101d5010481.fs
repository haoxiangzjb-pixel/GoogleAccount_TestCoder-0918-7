// Ejemplo del uso del tipo Option en F# para manejar valores nulos de forma segura

// En F#, el tipo 'option' reemplaza el uso de null
// Puede ser: Some(valor) o None

// Función que simula buscar un usuario por ID
// Retorna Some(nombre) si existe, None si no
let findUserById (id: int) : string option =
    match id with
    | 1 -> Some "Ana García"
    | 2 -> Some "Carlos López"
    | 3 -> Some "María Rodríguez"
    | _ -> None

// Función que obtiene la longitud del nombre usando Option.map
let getNameLength (nameOption: string option) : int option =
    nameOption |> Option.map (fun name -> name.Length)

// Función que combina búsqueda y procesamiento
let getUserLengthById (id: int) : int option =
    findUserById id |> getNameLength

// Demostración de diferentes formas de trabajar con Option
let demonstrateOptionUsage () =
    printfn "=== Demostración del tipo Option en F# ===\n"
    
    // Caso 1: Usuario existente
    let user1 = findUserById 1
    printfn "Usuario con ID 1:"
    match user1 with
    | Some name -> printfn "  Encontrado: %s" name
    | None -> printfn "  No encontrado"
    
    // Caso 2: Usuario no existente
    let user2 = findUserById 99
    printfn "\nUsuario con ID 99:"
    match user2 with
    | Some name -> printfn "  Encontrado: %s" name
    | None -> printfn "  No encontrado (None)"
    
    // Usando Option.map para transformar
    printfn "\nLongitud del nombre del usuario 2:"
    let length2 = getUserLengthById 2
    match length2 with
    | Some len -> printfn "  Longitud: %d caracteres" len
    | None -> printfn "  No se pudo calcular"
    
    // Usando Option.defaultValue para valor por defecto
    printfn "\nValores por defecto:"
    let nameOrUnknown = findUserById 99 |> Option.defaultValue "Desconocido"
    printfn "  Nombre: %s" nameOrUnknown
    
    let lengthOrDefault = getUserLengthById 99 |> Option.defaultValue 0
    printfn "  Longitud: %d" lengthOrDefault
    
    // Usando Option.bind para encadenar operaciones
    printfn "\nEncadenamiento con Option.bind:"
    let tryGetUpperName (id: int) : string option =
        findUserById id
        |> Option.bind (fun name -> 
            if name.Length > 0 then 
                Some (name.ToUpper())
            else 
                None)
    
    match tryGetUpperName 1 with
    | Some upper -> printfn "  Mayúsculas: %s" upper
    | None -> printfn "  No disponible"
    
    printfn "\n=== Fin de la demostración ==="

// Ejecutar la demostración
[<EntryPoint>]
let main argv =
    demonstrateOptionUsage ()
    0
