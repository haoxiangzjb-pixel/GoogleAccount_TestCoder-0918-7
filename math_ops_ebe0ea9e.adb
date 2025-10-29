package body Math_Pkg is
   
   function Add(A, B : Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : Float) return Float is
      Result : Float := 1.0;
      Abs_Exponent : Natural := Natural(abs Exponent);
   begin
      for I in 1 .. Abs_Exponent loop
         Result := Result * Base;
      end loop;
      
      if Exponent < 0.0 then
         Result := 1.0 / Result;
      end if;
      
      return Result;
   end Power;
   
   function Sqrt(Value : Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.00001;
      Guess : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      if Value = 0.0 then
         return 0.0;
      end if;
      
      loop
         Guess := (X + Value / X) / 2.0;
         exit when abs(X - Guess) < Tolerance;
         X := Guess;
      end loop;
      
      return X;
   end Sqrt;
   
   function Abs_Value(Value : Float) return Float is
   begin
      if Value >= 0.0 then
         return Value;
      else
         return -Value;
      end if;
   end Abs_Value;
   
   function Max(A, B : Float) return Float is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;
   
   function Min(A, B : Float) return Float is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;
   
   function Factorial(N : Integer) return Integer is
      Result : Integer := 1;
   begin
      if N < 0 then
         raise Constraint_Error with "Factorial of negative number";
      end if;
      
      for I in 1 .. N loop
         Result := Result * I;
      end loop;
      
      return Result;
   end Factorial;
   
end Math_Pkg;