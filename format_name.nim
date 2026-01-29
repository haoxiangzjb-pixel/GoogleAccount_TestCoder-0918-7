import strutils, random, os

# Generar nombre aleatorio para el archivo
proc generateRandomFilename(): string =
  let chars = "abcdefghijklmnopqrstuvwxyz0123456789"
  result = ""
  randomize()
  for i in 1..16:
    let idx = rand(chars.high)
    result.add(chars[idx])
  result &= ".txt"

# Formatear nombre completo
proc formatFullName(firstName, lastName: string): string =
  let
    formattedFirst = firstName.strip().capitalizeAscii()
    formattedLast = lastName.strip().capitalizeAscii()
  result = "$1 $2" % [formattedFirst, formattedLast]

# Programa principal
let
  firstName = "  juan  "
  lastName = "  pérez  "
  fullName = formatFullName(firstName, lastName)
  filename = generateRandomFilename()

echo "Nombre formateado: $1" % [fullName]
echo "Guardado en: $1" % [filename]

# Guardar en archivo
try:
  writeFile(filename, fullName)
  echo "¡Archivo creado exitosamente!"
except:
  echo "Error al crear el archivo"
