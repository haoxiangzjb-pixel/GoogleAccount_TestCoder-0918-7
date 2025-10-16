-- Ada程序：使用任务并行打印消息
-- 随机生成的文件名：clkiUlQnpu.adb

with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;

procedure clkiUlQnpu is

   -- 定义任务类型用于并行打印消息
   task type Message_Printer (ID : Integer) is
      entry Start(Message : String);
   end Message_Printer;

   -- 任务体实现
   task body Message_Printer is
      Received_Message : String(1..100);
      Message_Length : Natural;
      Task_ID : constant Integer := ID;
   begin
      accept Start(Message : String) do
         Received_Message(1..Message'Length) := Message;
         Message_Length := Message'Length;
      end Start;
      
      -- 并行打印消息5次
      for I in 1..5 loop
         delay Duration(Float(Task_ID) * 0.1); -- 为每个任务创建稍微不同的延迟
         Put("任务 #" & Integer'Image(Task_ID) & ": ");
         Put_Line(Received_Message(1..Message_Length) & " (执行" & Integer'Image(I) & ")");
         delay 0.3; -- 每次循环后短暂延迟
      end loop;
      
      Put_Line("任务 #" & Integer'Image(Task_ID) & " 完成.");
   end Message_Printer;

   -- 创建多个任务实例
   Task_A : Message_Printer(1);
   Task_B : Message_Printer(2);
   Task_C : Message_Printer(3);
   Task_D : Message_Printer(4);

begin
   Put_Line("启动Ada并行任务程序...");
   Put_Line("创建了4个并行任务，每个任务将打印5条消息.");
   
   -- 启动各个任务
   Task_A.Start("来自第一个任务的消息");
   Task_B.Start("来自第二个任务的消息");
   Task_C.Start("来自第三个任务的消息");
   Task_D.Start("来自第四个任务的消息");
   
   Put_Line("所有任务已启动，等待它们完成...");
   
   -- 程序会等待所有任务完成
   null; -- 任务会自动运行到完成

end clkiUlQnpu;