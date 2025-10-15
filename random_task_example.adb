with Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Random_Task_Example is
   package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
   Gen: Random_Int.Generator;

   task Printer_A;
   task Printer_B;

   task body Printer_A is
      Value: Integer;
   begin
      Random_Int.Reset(Gen);
      for I in 1..7 loop
         Value := Random_Int.Random(Gen) mod 100;
         Ada.Text_IO.Put_Line("Task A: Printing random number " & Integer'Image(Value) & " - Count " & Integer'Image(I));
         delay 0.1;
      end loop;
   end Printer_A;

   task body Printer_B is
   begin
      for I in 1..7 loop
         Ada.Text_IO.Put_Line("Task B: Sequential message " & Integer'Image(I));
         delay 0.12;
      end loop;
   end Printer_B;

begin
   Ada.Text_IO.Put_Line("Starting parallel tasks with random elements...");
   Ada.Text_IO.Put_Line("Observing parallel execution:");
   -- Program waits for tasks to complete automatically
end Random_Task_Example;