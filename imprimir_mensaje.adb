with Ada.Text_IO; use Ada.Text_IO;
with Ada.Calendar; use Ada.Calendar;

procedure Imprimir_Mensaje is
   -- Procedimiento que imprime un mensaje y lo guarda en un archivo con nombre aleatorio
   
   procedure Guardar_En_Archivo (Mensaje : in String) is
      Tiempo       : Time := Clock;
      Ano          : Year_Number;
      Mes          : Month_Number;
      Dia          : Day_Number;
      Seg          : Duration;
      Nombre_Archivo : String (1..64);
      Longitud     : Natural;
      Archivo      : File_Type;
      Pos          : Positive := 1;
      
      procedure Agregar_Cadena (Cadena : in String) is
      begin
         for I in Cadena'Range loop
            Nombre_Archivo (Pos) := Cadena (I);
            Pos := Pos + 1;
         end loop;
      end Agregar_Cadena;
      
   begin
      -- Obtener componentes del tiempo para generar nombre aleatorio
      Split (Tiempo, Ano, Mes, Dia, Seg);
      
      -- Crear nombre de archivo usando tiempo como semilla aleatoria
      -- Formato: mensaje_YYYYMMDD_HHMMSS.txt
      declare
         Seg_Entera : constant Integer := Integer (Seg);
         Hora       : constant Integer := Seg_Entera / 3600;
         Minuto     : constant Integer := (Seg_Entera mod 3600) / 60;
         Segundo    : constant Integer := Seg_Entera mod 60;
         Ano_Str    : constant String := Integer'Image (Ano);
         Mes_Str    : constant String := Integer'Image (Mes);
         Dia_Str    : constant String := Integer'Image (Dia);
         Hora_Str   : constant String := Integer'Image (Hora);
         Min_Str    : constant String := Integer'Image (Minuto);
         Seg_Str    : constant String := Integer'Image (Segundo);
      begin
         Agregar_Cadena ("mensaje_");
         Agregar_Cadena (Ano_Str (Ano_Str'First + 1 .. Ano_Str'Last));
         Agregar_Cadena (Mes_Str (Mes_Str'First + 1 .. Mes_Str'Last));
         Agregar_Cadena (Dia_Str (Dia_Str'First + 1 .. Dia_Str'Last));
         Agregar_Cadena ("_");
         Agregar_Cadena (Hora_Str (Hora_Str'First + 1 .. Hora_Str'Last));
         Agregar_Cadena (Min_Str (Min_Str'First + 1 .. Min_Str'Last));
         Agregar_Cadena (Seg_Str (Seg_Str'First + 1 .. Seg_Str'Last));
         Agregar_Cadena (".txt");
         
         Longitud := Pos - 1;
      end;
      
      -- Crear y escribir en el archivo
      Create (Archivo, Out_File, Nombre_Archivo (1..Longitud));
      Put_Line (Archivo, Mensaje);
      Close (Archivo);
      
      Put_Line ("Mensaje guardado en: " & Nombre_Archivo (1..Longitud));
   end Guardar_En_Archivo;
   
   Mensaje : constant String := "Hola desde Ada! Este es un mensaje de prueba.";
   
begin
   -- Imprimir el mensaje en pantalla
   Put_Line (Mensaje);
   
   -- Guardar el mensaje en un archivo con nombre aleatorio
   Guardar_En_Archivo (Mensaje);
end Imprimir_Mensaje;
