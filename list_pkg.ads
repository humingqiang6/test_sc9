generic
   type Item_Type is private;
package List_Pkg is
   type List is limited private;
   
   procedure Append(L : in out List; Item : in Item_Type);
   procedure Remove_First(L : in out List);
   function Is_Empty(L : List) return Boolean;
   function Length(L : List) return Natural;
   procedure Clear(L : in out List);
   
private
   type Node;
   type Node_Ptr is access Node;
   type Node is record
      Data : Item_Type;
      Next : Node_Ptr := null;
   end record;
   
   type List is record
      Head : Node_Ptr := null;
      Size : Natural := 0;
   end record;
end List_Pkg;