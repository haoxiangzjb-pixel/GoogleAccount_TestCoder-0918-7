# Template for generating repetitive code in Nim
# This template demonstrates how to create reusable code patterns

import std/strutils

# A generic template for creating multiple similar functions
template createSetterGetter*(typeName: untyped, fieldName: untyped, fieldType: untyped): untyped =
  proc `set fieldName`*(obj: var typeName, value: fieldType) =
    obj.fieldName = value
  
  proc `get fieldName`*(obj: typeName): fieldType =
    return obj.fieldName

# Template for generating repetitive loops
template forEach*(collection: untyped, body: untyped): untyped =
  for item in collection:
    body

# Template for generating property accessors
template makeProperty*(T: typedesc, name: untyped, initialValue: untyped): untyped =
  var `name Value`: T = initialValue
  proc `name`(): T = `name Value`
  proc `name=`(val: T) = `name Value` = val

# Example usage of the templates
type
  Person = object
    name: string
    age: int

# Using the setter/getter template
createSetterGetter(Person, name, string)
createSetterGetter(Person, age, int)

# Example of using the forEach template
proc exampleUsage() =
  let numbers = @[1, 2, 3, 4, 5]
  
  echo "Original numbers:"
  forEach(numbers):
    echo item
  
  var doubled: seq[int] = @[]
  forEach(numbers):
    doubled.add(item * 2)
  
  echo "Doubled numbers:"
  forEach(doubled):
    echo item

# Example of using the property template
makeProperty(string, myName, "Default")

when isMainModule:
  var p: Person
  p.setName("Alice")
  p.setAge(30)
  
  echo "Name: ", p.getName()
  echo "Age: ", p.getAge()
  
  exampleUsage()
  echo "Property example: ", myName()
  myName = "New Name"
  echo "Property after change: ", myName()