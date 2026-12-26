with Godot.Control;
with Godot.Material;
with Godot.Mesh;
with Godot.StyleBox;

--  Ada classes overriding virtual methods that return a value, called back through the engine's public methods:
--  a record (Vector2), an opaque value (GString), an int, a bool and a RefCounted object (Material).
private package Smoke.Results is

   type Sized is new Godot.Control.Control with null record;
   function Minimum_Size (Self : in out Sized) return Godot.Vector2;
   function Tooltip (Self : in out Sized; At_Position : Godot.Vector2) return Godot.GString;
   function Cursor_Shape (Self : in out Sized; At_Position : Godot.Vector2) return Integer;

   package Sized_Class is new Godot.Control.Extension
     (Sized, "AdaSized",
      Get_Minimum_Size => Minimum_Size'Access, Get_Tooltip => Tooltip'Access, Get_Cursor_Shape => Cursor_Shape'Access);

   type Masked is new Godot.StyleBox.StyleBox with null record;
   function Inside_Mask (Self : in out Masked; Point : Godot.Vector2; Rect : Godot.Rect2) return Boolean;

   package Masked_Class is new Godot.StyleBox.Extension (Masked, "AdaMasked", Test_Mask => Inside_Mask'Access);

   type Surfaced is new Godot.Mesh.Mesh with null record;
   function Surface_Count (Self : in out Surfaced) return Integer;
   function Surface_Material (Self : in out Surfaced; Index : Integer) return Godot.Material.Material'Class;

   package Surfaced_Class is new Godot.Mesh.Extension
     (Surfaced, "AdaSurfaced",
      Get_Surface_Count => Surface_Count'Access, Surface_Get_Material => Surface_Material'Access);

   procedure Register;

   --  Make one of each class through ClassDB and check what the engine gets back.
   procedure Run;

end Smoke.Results;
