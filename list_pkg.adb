with Unchecked_Deallocation;
generic
   type Item_Type is private;
package body List_Pkg is
   
   procedure Append(L : in out List; Item : in Item_Type) is
      New_Node : Node_Ptr := new Node'(Data => Item, Next => null);
   begin
      if L.Head = null then
         L.Head := New_Node;
      else
         declare
            Current : Node_Ptr := L.Head;
         begin
            while Current.Next /= null loop
               Current := Current.Next;
            end loop;
            Current.Next := New_Node;
         end;
      end if;
      L.Size := L.Size + 1;
   end Append;
   
   procedure Remove_First(L : in out List) is
      Temp : Node_Ptr;
   begin
      if L.Head /= null then
         Temp := L.Head;
         L.Head := L.Head.Next;
         Free(Temp);
         L.Size := L.Size - 1;
      end if;
   end Remove_First;
   
   function Is_Empty(L : List) return Boolean is
   begin
      return L.Head = null;
   end Is_Empty;
   
   function Length(L : List) return Natural is
   begin
      return L.Size;
   end Length;
   
   procedure Clear(L : in out List) is
      Current : Node_Ptr := L.Head;
      Temp    : Node_Ptr;
   begin
      while Current /= null loop
         Temp := Current;
         Current := Current.Next;
         Free(Temp);
      end loop;
      L.Head := null;
      L.Size := 0;
   end Clear;
   
   procedure Free is new Unchecked_Deallocation(Node, Node_Ptr);
   
end List_Pkg;