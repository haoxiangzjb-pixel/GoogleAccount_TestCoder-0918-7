with Ada.Text_IO; use Ada.Text_IO;
with Ada.Task_Identification; use Ada.Task_Identification;

procedure Parallel_Messages is

   task type Message_Task;
   task body Message_Task is
      Task_Id : Task_Id := Current_Task;
   begin
      for I in 1..5 loop
         Put_Line("Task " & Task_Id'Img & " - Message " & I'Img);
         delay 0.1; -- 稍微延迟以显示并行性
      end loop;
   end Message_Task;

   -- 创建几个任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- 等待所有任务完成
   delay 2.0;  -- 给任务足够的时间完成
   
end Parallel_Messages;