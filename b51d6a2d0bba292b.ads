generic
   type Element_Type is private;
   Max_Size : Positive := 100;
package Generic_List is

   type List is tagged private;

   procedure Initialize (L : in out List);
   function Is_Empty (L : List) return Boolean;
   function Is_Full (L : List) return Boolean;
   function Length (L : List) return Natural;
   procedure Append (L : in out List; E : Element_Type);
   procedure Remove_Last (L : in out List);
   function Get_Element (L : List; Index : Positive) return Element_Type;

   Error : exception;

private
   type Array_Type is array (Positive range <>) of Element_Type;
   type List is tagged record
      Data : Array_Type (1 .. Max_Size);
      Count : Natural := 0;
   end record;

end Generic_List;

package body Generic_List is

   procedure Initialize (L : in out List) is
   begin
      L.Count := 0;
   end Initialize;

   function Is_Empty (L : List) return Boolean is
   begin
      return L.Count = 0;
   end Is_Empty;

   function Is_Full (L : List) return Boolean is
   begin
      return L.Count = Max_Size;
   end Is_Full;

   function Length (L : List) return Natural is
   begin
      return L.Count;
   end Length;

   procedure Append (L : in out List; E : Element_Type) is
   begin
      if L.Is_Full then
         raise Error with "List is full";
      end if;
      L.Count := L.Count + 1;
      L.Data (L.Count) := E;
   end Append;

   procedure Remove_Last (L : in out List) is
   begin
      if L.Is_Empty then
         raise Error with "List is empty";
      end if;
      L.Count := L.Count - 1;
   end Remove_Last;

   function Get_Element (L : List; Index : Positive) return Element_Type is
   begin
      if Index = 0 or else Index > L.Count then
         raise Error with "Index out of bounds";
      end if;
      return L.Data (Index);
   end Get_Element;

end Generic_List;
