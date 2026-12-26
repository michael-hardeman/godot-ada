private with Ada.Containers.Vectors;

--  A binary min-heap: Pop returns the element "<" puts first.
generic
   type Element is private;
   with function "<" (L, R : Element) return Boolean is <>;
package Delve.Heaps is

   type Heap is tagged limited private;

   function Is_Empty (H : Heap) return Boolean;
   procedure Push (H : in out Heap; Item : Element);
   function Pop (H : in out Heap) return Element with Pre => not H.Is_Empty;

private

   package Element_Vectors is new Ada.Containers.Vectors (Natural, Element);

   type Heap is tagged limited record
      Items : Element_Vectors.Vector;
   end record;

end Delve.Heaps;
