-- Ada程序：使用任务并行打印消息
with Ada.Text_IO; use Ada.Text_IO;

procedure Parallel_Messages is

   -- 定义任务类型
   task type Message_Task is
      entry Start(Msg : String);
   end Message_Task;

   -- 任务类型的实现
   task body Message_Task is
      Local_Msg : String(1..100);
      Msg_Length : Natural;
   begin
      accept Start(Msg : String) do
         Local_Msg(1..Msg'Length) := Msg;
         Msg_Length := Msg'Length;
      end Start;
      
      -- 打印消息
      for I in 1..5 loop
         Put_Line("任务消息: " & Local_Msg(1..Msg_Length) & " (第" & Integer'Image(I) & "次)");
         delay 0.5; -- 延迟0.5秒
      end loop;
   end Message_Task;

   -- 创建多个任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;

begin
   Put_Line("开始并行任务...");
   
   -- 启动任务
   Task1.Start("来自任务1的消息");
   Task2.Start("来自任务2的消息");
   Task3.Start("来自任务3的消息");
   
   Put_Line("所有任务已启动，等待完成...");
   
   -- 等待所有任务完成
   null; -- 在实际应用中，任务会自动完成
   
end Parallel_Messages;