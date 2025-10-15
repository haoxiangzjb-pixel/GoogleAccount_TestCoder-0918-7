package body Math_Pkg_bkweo574 is

   function Add(A, B : in Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : in Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : in Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : in Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : in Float) return Float is
      Result : Float := 1.0;
      Abs_Exponent : Integer := Integer(abs Exponent);
   begin
      if Exponent = 0.0 then
         return 1.0;
      elsif Exponent > 0.0 then
         for I in 1 .. Abs_Exponent loop
            Result := Result * Base;
         end loop;
      else -- Exponent < 0
         for I in 1 .. Abs_Exponent loop
            Result := Result * Base;
         end loop;
         Result := 1.0 / Result;
      end if;
      return Result;
   end Power;
   
   function Square_Root(Value : in Float) return Float is
      X : Float := Value;
      Y : Float;
   begin
      if Value <= 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      -- Newton's method for finding square root
      for I in 1 .. 20 loop
         Y := (X + Value / X) / 2.0;
         exit when abs (X - Y) < 1.0e-10;
         X := Y;
      end loop;
      
      return X;
   end Square_Root;
   
   function Absolute_Value(Value : in Float) return Float is
   begin
      if Value >= 0.0 then
         return Value;
      else
         return -Value;
      end if;
   end Absolute_Value;

end Math_Pkg_bkweo574;