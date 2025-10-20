with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Message_Task is
   package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Int;
   
   -- 生成随机数生成器
   Seed : Random_Int.Generator;

   -- 定义任务类型
   task type Message_Task is
      entry Set_Message(Msg : String);
   end Message_Task;

   -- 任务实现
   task body Message_Task is
      My_Message : String(1..100);
      Msg_Length : Natural;
      Delay_Time : Integer;
   begin
      accept Set_Message(Msg : String) do
         My_Message(1..Msg'Length) := Msg;
         Msg_Length := Msg'Length;
      end Set_Message;
      
      -- 生成随机延迟时间
      Delay_Time := Random(Seed) mod 5 + 1; -- 1到5秒之间的随机延迟
      
      -- 延迟一段时间后打印消息
      delay Duration(Delay_Time);
      Ada.Text_IO.Put_Line("Task printing: " & My_Message(1..Msg_Length));
   end Message_Task;

   -- 创建任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
   
begin
   -- 向任务发送消息
   Task1.Set_Message("Hello from Task 1!");
   Task2.Set_Message("Greetings from Task 2!");
   Task3.Set_Message("Message from Task 3!");
   
   -- 等待所有任务完成
   null; -- 在实际应用中，可能需要更明确的同步机制
end Parallel_Message_Task;