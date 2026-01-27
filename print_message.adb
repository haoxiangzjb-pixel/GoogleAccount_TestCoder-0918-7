with Ada.Text_IO; use Ada.Text_IO;
with Ada.Strings.Fixed; use Ada.Strings.Fixed;
with Ada.Numerics.Discrete_Random;
procedure Print_Message is
   -- Generador de números aleatorios para caracteres
   package Random_Characters is new Ada.Numerics.Discrete_Random(Character);
   Character_Generator : Random_Characters.Generator;
   
   -- Generador para longitud del nombre (entre 8 y 12 caracteres)
   package Random_Length is new Ada.Numerics.Discrete_Random(Integer);
   Length_Generator : Random_Length.Generator;
   
   FileName : String(1..10);
   Message : constant String := "Hola desde Ada! Este es un mensaje de prueba.";
   File : File_Type;
begin
   -- Inicializar generadores aleatorios
   Random_Characters.Reset(Character_Generator);
   Random_Length.Reset(Length_Generator, 8, 12);
   
   -- Generar nombre aleatorio para el archivo
   declare
      Length : constant Integer := Random_Length.Random(Length_Generator);
   begin
      for I in 1..Length loop
         -- Generar caracteres alfanuméricos aleatorios
         case Random_Characters.Random(Character_Generator) mod 3 is
            when 0 => 
               FileName(I) := Character'Val(Character'Pos('a') + (Random_Characters.Random(Character_Generator) mod 26));
            when 1 => 
               FileName(I) := Character'Val(Character'Pos('A') + (Random_Characters.Random(Character_Generator) mod 26));
            when others => 
               FileName(I) := Character'Val(Character'Pos('0') + (Random_Characters.Random(Character_Generator) mod 10));
         end case;
      end loop;
      
      -- Agregar extensión .txt
      FileName(Length+1) := '.';
      FileName(Length+2) := 't';
      FileName(Length+3) := 'x';
      FileName(Length+4) := 't';
      FileName := FileName(1..Length+4);
      
      Put_Line("Nombre del archivo generado: " & FileName);
   end;
   
   -- Escribir mensaje en el archivo
   Create(File, Out_File, FileName);
   Put_Line(File, Message);
   Close(File);
   
   -- Imprimir confirmación
   Put_Line("Mensaje guardado correctamente en " & FileName);
   Put_Line("Contenido: " & Message);
end Print_Message;