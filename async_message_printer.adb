with Ada.Text_IO;
with Ada.Calendar;

procedure Async_Message_Printer is
   Start_Time: Ada.Calendar.Time := Ada.Calendar.Clock;

   task String_Printer;
   task Number_Printer;
   task Timer;

   task body String_Printer is
   begin
      for I in 1..10 loop
         Ada.Text_IO.Put_Line("String Printer: Message #" & Integer'Image(I));
         delay 0.05;
      end loop;
      Ada.Text_IO.Put_Line("String Printer: Finished");
   end String_Printer;

   task body Number_Printer is
   begin
      for I in 1..10 loop
         Ada.Text_IO.Put_Line("Number Printer: Count" & Integer'Image(I));
         delay 0.07;
      end loop;
      Ada.Text_IO.Put_Line("Number Printer: Finished");
   end Number_Printer;

   task body Timer is
      Current_Time: Ada.Calendar.Time;
      Elapsed: Duration;
   begin
      for I in 1..5 loop
         delay 0.2;
         Current_Time := Ada.Calendar.Clock;
         Elapsed := Current_Time - Start_Time;
         Ada.Text_IO.Put_Line("Timer: Elapsed time" & Duration'Image(Elapsed) & " seconds");
      end loop;
   end Timer;

begin
   Ada.Text_IO.Put_Line("Async Message Printer started");
   Ada.Text_IO.Put_Line("Observing parallel execution of tasks...");
end Async_Message_Printer;