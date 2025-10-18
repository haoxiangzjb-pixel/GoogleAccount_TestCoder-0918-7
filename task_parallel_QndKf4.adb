with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Ada.Float_Text_IO; use Ada.Float_Text_IO;
with Ada.Numerics.Float_Random; use Ada.Numerics.Float_Random;

procedure task_parallel_QndKf4 is

   -- 定义任务类型
   task type Print_Task (ID : Integer) is
      entry Start;
   end Print_Task;

   -- 任务的具体实现
   task body Print_Task is
      R : Generator;
      Delay_Time : Float;
   begin
      accept Start;
      -- 生成随机延迟时间以模拟并行执行效果
      Reset (R);
      Delay_Time := Random (R) * 2.0; -- 0到2秒之间的随机延迟
      delay Duration (Delay_Time);
      Put_Line ("任务 " & Integer'Image (ID) & " 正在打印消息");
      Put_Line ("任务 " & Integer'Image (ID) & " 完成");
   end Print_Task;

   -- 创建任务实例
   Task1 : Print_Task (1);
   Task2 : Print_Task (2);
   Task3 : Print_Task (3);
   Task4 : Print_Task (4);
   Task5 : Print_Task (5);

begin
   Put_Line ("主程序启动并行任务");
   
   -- 启动所有任务
   Task1.Start;
   Task2.Start;
   Task3.Start;
   Task4.Start;
   Task5.Start;

   Put_Line ("所有任务已启动，等待完成...");
   
   -- 主程序等待一段时间以确保所有任务完成
   delay 5.0;
   
   Put_Line ("主程序结束");
end task_parallel_QndKf4;