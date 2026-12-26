package body Delve.Heaps is

   function Is_Empty (H : Heap) return Boolean is (H.Items.Is_Empty);

   --  Element and Swap rather than indexing: GNAT finalizes each indexing reference, and in a program with tasks it
   --  does so under the runtime's global lock.
   procedure Swap (H : in out Heap; I, J : Natural) is
   begin
      H.Items.Swap (I, J);
   end Swap;

   procedure Push (H : in out Heap; Item : Element) is
      I      : Natural;
      Parent : Natural;
   begin
      H.Items.Append (Item);
      I := H.Items.Last_Index;
      while I > 0 loop
         Parent := (I - 1) / 2;
         exit when not (H.Items.Element (I) < H.Items.Element (Parent));
         Swap (H, I, Parent);
         I := Parent;
      end loop;
   end Push;

   function Pop (H : in out Heap) return Element is
      Top      : constant Element := H.Items.First_Element;
      Last     : constant Natural := H.Items.Last_Index;
      I        : Natural := 0;
      Smallest : Natural;
      N        : Natural;
   begin
      H.Items.Replace_Element (0, H.Items.Element (Last));
      H.Items.Delete_Last;
      N := Natural (H.Items.Length);
      loop
         Smallest := I;
         for Child in 2 * I + 1 .. 2 * I + 2 loop
            if Child < N and then H.Items.Element (Child) < H.Items.Element (Smallest) then
               Smallest := Child;
            end if;
         end loop;
         exit when Smallest = I;
         Swap (H, I, Smallest);
         I := Smallest;
      end loop;
      return Top;
   end Pop;

end Delve.Heaps;
