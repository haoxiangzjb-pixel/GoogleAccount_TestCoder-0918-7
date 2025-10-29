-- Ada package for mathematical operations
-- Random filename: xebknzmv.adb

with Ada.Text_IO; use Ada.Text_IO;

procedure xebknzmv is

  -- Package declaration for mathematical operations
  package Math_Operations is
    -- Function to calculate the square of a number
    function Square(X : in Float) return Float;
    
    -- Function to calculate the square root of a number
    function Sqrt(X : in Float) return Float;
    
    -- Function to calculate the power of a number
    function Power(Base, Exponent : in Float) return Float;
    
    -- Function to find the maximum of two numbers
    function Max(X, Y : in Float) return Float;
    
    -- Function to find the minimum of two numbers
    function Min(X, Y : in Float) return Float;
    
    -- Function to calculate the absolute value
    function Abs_Val(X : in Float) return Float;
  end Math_Operations;

  -- Package body for mathematical operations
  package body Math_Operations is
    function Square(X : in Float) return Float is
    begin
      return X * X;
    end Square;
    
    function Sqrt(X : in Float) return Float is
      Guess : Float := X;
      Tolerance : constant Float := 0.0001;
    begin
      if X < 0.0 then
        Put_Line("Error: Cannot calculate square root of negative number");
        return 0.0;
      elsif X = 0.0 then
        return 0.0;
      else
        loop
          if abs(Guess * Guess - X) < Tolerance then
            exit;
          end if;
          Guess := (Guess + X / Guess) / 2.0;
        end loop;
        return Guess;
      end if;
    end Sqrt;
    
    function Power(Base, Exponent : in Float) return Float is
      Result : Float := 1.0;
      I : Integer;
    begin
      if Exponent = 0.0 then
        return 1.0;
      elsif Exponent > 0.0 then
        for I in 1 .. Integer(Exponent) loop
          Result := Result * Base;
        end loop;
        return Result;
      else
        for I in 1 .. abs(Integer(Exponent)) loop
          Result := Result * Base;
        end loop;
        return 1.0 / Result;
      end if;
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
    
    function Abs_Val(X : in Float) return Float is
    begin
      if X < 0.0 then
        return -X;
      else
        return X;
      end if;
    end Abs_Val;
  end Math_Operations;

  use Math_Operations;
  
  -- Example usage of the mathematical operations
  Num1 : Float := 25.0;
  Num2 : Float := 4.0;
  Result : Float;

begin
  Put_Line("Mathematical Operations Package Example");
  Put_Line("=======================================");
  
  Result := Square(5.0);
  Put_Line("Square of 5: " & Float'Image(Result));
  
  Result := Sqrt(Num1);
  Put_Line("Square root of" & Float'Image(Num1) & ": " & Float'Image(Result));
  
  Result := Power(2.0, 8.0);
  Put_Line("2 to the power of 8: " & Float'Image(Result));
  
  Result := Max(15.5, 10.3);
  Put_Line("Maximum of 15.5 and 10.3: " & Float'Image(Result));
  
  Result := Min(15.5, 10.3);
  Put_Line("Minimum of 15.5 and 10.3: " & Float'Image(Result));
  
  Result := Abs_Val(-7.5);
  Put_Line("Absolute value of -7.5: " & Float'Image(Result));
end xebknzmv;