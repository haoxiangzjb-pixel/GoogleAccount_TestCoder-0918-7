--  Math_Ops package body
package body Math_Ops is

   function Add (A, B : in Float) return Float is
   begin
      return A + B;
   end Add;

   function Subtract (A, B : in Float) return Float is
   begin
      return A - B;
   end Subtract;

   function Multiply (A, B : in Float) return Float is
   begin
      return A * B;
   end Multiply;

   function Divide (A, B : in Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;

   function Power (Base : in Float; Exponent : in Integer) return Float is
      Result : Float := 1.0;
      Abs_Exp : Integer := Exponent;
   begin
      if Exponent < 0 then
         Abs_Exp := -Exponent;
         for I in 1..Abs_Exp loop
            Result := Result * Base;
         end loop;
         return 1.0 / Result;
      else
         for I in 1..Abs_Exp loop
            Result := Result * Base;
         end loop;
         return Result;
      end if;
   end Power;

   function Sqrt (Value : in Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.00001;
      Guess : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      else
         loop
            Guess := (X + Value / X) / 2.0;
            exit when (if X > Guess then X - Guess else Guess - X) < Tolerance;
            X := Guess;
         end loop;
         return X;
      end if;
   end Sqrt;

end Math_Ops;