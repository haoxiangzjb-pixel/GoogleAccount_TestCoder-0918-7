-- Ada package specification for mathematical operations
package Math_Operations is
   -- Function to calculate the square of a number
   function Square(X : in Float) return Float;
   
   -- Function to calculate the square root of a number
   function Sqrt(X : in Float) return Float;
   
   -- Function to calculate the power of a number (base^exponent)
   function Power(Base : in Float; Exponent : in Integer) return Float;
   
   -- Function to find the maximum of two numbers
   function Max(X, Y : in Float) return Float;
   
   -- Function to find the minimum of two numbers
   function Min(X, Y : in Float) return Float;
   
   -- Function to calculate the absolute value
   function Abs_Value(X : in Float) return Float;
   
   -- Function to calculate factorial of an integer
   function Factorial(N : in Integer) return Integer;
   
   -- Function to calculate greatest common divisor
   function GCD(A, B : in Integer) return Integer;
end Math_Operations;

-- Package body implementation
package body Math_Operations is
   
   function Square(X : in Float) return Float is
   begin
      return X * X;
   end Square;
   
   function Sqrt(X : in Float) return Float is
      Result : Float := X;
      Tmp    : Float;
   begin
      if X <= 0.0 then
         return 0.0;
      end if;
      
      -- Newton's method for finding square root
      for I in 1..10 loop
         Tmp := Result;
         Result := 0.5 * (Result + X / Result);
         exit when abs(Result - Tmp) < 0.000001;
      end loop;
      
      return Result;
   end Sqrt;
   
   function Power(Base : in Float; Exponent : in Integer) return Float is
      Result : Float := 1.0;
      Abs_Exp : Integer := Exponent;
   begin
      if Exponent = 0 then
         return 1.0;
      end if;
      
      if Exponent < 0 then
         Abs_Exp := -Exponent;
         return 1.0 / Power(Base, Abs_Exp);
      end if;
      
      for I in 1..Abs_Exp loop
         Result := Result * Base;
      end loop;
      
      return Result;
   end Power;
   
   function Max(X, Y : in Float) return Float is
   begin
      if X > Y then
         return X;
      else
         return Y;
      end if;
   end Max;
   
   function Min(X, Y : in Float) return Float is
   begin
      if X < Y then
         return X;
      else
         return Y;
      end if;
   end Min;
   
   function Abs_Value(X : in Float) return Float is
   begin
      if X >= 0.0 then
         return X;
      else
         return -X;
      end if;
   end Abs_Value;
   
   function Factorial(N : in Integer) return Integer is
      Result : Integer := 1;
   begin
      if N <= 1 then
         return 1;
      end if;
      
      for I in 2..N loop
         Result := Result * I;
      end loop;
      
      return Result;
   end Factorial;
   
   function GCD(A, B : in Integer) return Integer is
      M : Integer := A;
      N : Integer := B;
      Temp : Integer;
   begin
      while N /= 0 loop
         Temp := M mod N;
         M := N;
         N := Temp;
      end loop;
      
      if M < 0 then
         return -M;
      else
         return M;
      end if;
   end GCD;

end Math_Operations;