generic
   type Element_Type is private;
   Max_Size : Positive := 100;
package Generic_List is
   type List is private;

   procedure Initialize(L : out List);
   function Is_Empty(L : in List) return Boolean;
   function Is_Full(L : in List) return Boolean;
   function Length(L : in List) return Natural;
   procedure Append(L : inout List; E : in Element_Type);
   procedure Remove_Last(L : inout List);
   function Get_Element(L : in List; Index : in Positive) return Element_Type;

private
   type Array_Type is array (Positive range <>) of Element_Type;
   type List is record
      Data : Array_Type(1 .. Max_Size);
      Count : Natural := 0;
   end record;
end Generic_List;
