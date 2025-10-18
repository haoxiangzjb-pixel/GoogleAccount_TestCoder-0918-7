with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Float_Random;

procedure Parallel_Messages is
   task type Message_Task (Id : Integer);
   type Message_Task_Access is access Message_Task;

   -- 生成随机文件名的函数
   function Generate_Random_Name return String is
      package Random_Generator renames Ada.Numerics.Float_Random;
      Gen : Random_Generator.Generator;
      Rand_Num : Float;
      Rand_Int : Integer;
   begin
      Random_Generator.Reset(Gen);
      Rand_Num := Random_Generator.Random(Gen);
      Rand_Int := Integer(Rand_Num * 10000.0);
      return "task_message_" & Integer'Image(Rand_Int) & ".adb";
   end Generate_Random_Name;

   task body Message_Task is
      Task_Id : Integer := Id;
      Message_Count : Integer := 0;
   begin
      for I in 1..5 loop
         delay 0.5; -- 稍作延迟以展示并行性
         Put_Line("Task " & Integer'Image(Task_Id) & " - Message " & Integer'Image(I));
         Message_Count := Message_Count + 1;
      end loop;
      
      Put_Line("Task " & Integer'Image(Task_Id) & 
               " completed. Total messages: " & Integer'Image(Message_Count));
   end Message_Task;

   -- 创建多个任务
   Task_Array : array(1..3) of Message_Task_Access;

begin
   Put_Line("Starting parallel message tasks...");
   
   -- 创建并启动任务
   for I in Task_Array'Range loop
      Task_Array(I) := new Message_Task(Id => I);
   end loop;
   
   -- 任务会自动等待完成
   
   Put_Line("All tasks completed. Generating random filename...");
   
   -- 生成随机文件名并输出
   declare
      Random_File_Name : constant String := Generate_Random_Name;
   begin
      Put_Line("Random filename generated: " & Random_File_Name);
   end;
   
   Put_Line("Program finished.");
end Parallel_Messages;