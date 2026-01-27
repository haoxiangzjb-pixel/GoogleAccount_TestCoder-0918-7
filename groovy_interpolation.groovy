#!/usr/bin/env python3
# Script que simula cadenas interpoladas en Groovy y las guarda en archivo con nombre aleatorio

import uuid
from pathlib import Path

# Generar nombre de archivo aleatorio (UUID)
file_name = f"datos_{uuid.uuid4()}.txt"
print(f"Nombre del archivo: {file_name}")

# Datos para interpolar (simulando variables en Groovy)
nombre = "Juan"
edad = 30
ciudad = "Madrid"

# Cadenas interpoladas (f-strings en Python equivalen a interpolación en Groovy)
cadena1 = f"Hola, mi nombre es {nombre} y tengo {edad} años."
cadena2 = f"{nombre} vive en {ciudad}."

# Interpolación con expresiones (equivalente a ${expresion} en Groovy)
mensaje_completo = f"""
=== Información de {nombre} ===
Edad: {edad + 1} años (el próximo año)
Ciudad actual: {ciudad}
Mensaje: {cadena1}
"""

# Guardar en archivo
Path(file_name).write_text(mensaje_completo, encoding='utf-8')

print("\nContenido del archivo:")
print(mensaje_completo)
print(f"\nArchivo guardado exitosamente: {file_name}")