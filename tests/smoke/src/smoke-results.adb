with Godot.ClassDB;
with Godot.Object;
with Godot.RefCounted;
with Godot.StandardMaterial3D;

package body Smoke.Results is

   use Godot;
   use type Control.CursorShape;

   function Minimum_Size (Self : in out Sized) return Vector2 is ((12.0, 34.0));

   function Tooltip (Self : in out Sized; At_Position : Vector2) return GString is
     (+("tip at" & Integer (At_Position.X)'Image));

   function Cursor_Shape (Self : in out Sized; At_Position : Vector2) return Integer is
     (Control.CursorShape'Enum_Rep (Control.CURSOR_CROSS));

   function Inside_Mask (Self : in out Masked; Point : Vector2; Rect : Rect2) return Boolean is
     (Point.X >= Rect.Position.X + 5.0);

   function Surface_Count (Self : in out Surfaced) return Integer is (7);

   function Surface_Material (Self : in out Surfaced; Index : Integer) return Material.Material'Class is
      Made : constant StandardMaterial3D.StandardMaterial3D'Class := StandardMaterial3D.Create;
   begin
      Made.Set_Name (+("surface" & Index'Image));
      return Made;
   end Surface_Material;

   --  A new instance of an Ada class, made by the engine as GDScript's ClassName.new () would.
   function Make (Name : String) return Wrapper'Class is (To_Object (ClassDB.Instantiate (+Name)));

   procedure Register is
   begin
      Sized_Class.Register;
      Masked_Class.Register;
      Surfaced_Class.Register;
   end Register;

   procedure Run is
   begin
      declare
         Item : constant Control.Control'Class := Control.Control'Class (Make ("AdaSized"));
      begin
         Check (Item.Get_Minimum_Size = (12.0, 34.0), "Vector2 result");
         Check (To_String (Item.Get_Tooltip ((5.0, 6.0))) = "tip at 5",
                "GString result: " & To_String (Item.Get_Tooltip ((5.0, 6.0))));
         Check (Item.Get_Cursor_Shape ((1.0, 1.0)) = Control.CURSOR_CROSS, "int result");
         Object.Free (Item);
      end;

      declare
         Item : constant StyleBox.StyleBox'Class := StyleBox.StyleBox'Class (Make ("AdaMasked"));
         Area : constant Rect2 := (Position => (0.0, 0.0), Size => (10.0, 10.0));
      begin
         Check (Item.Test_Mask ((6.0, 0.0), Area), "bool result true");
         Check (not Item.Test_Mask ((4.0, 0.0), Area), "bool result false");
      end;

      declare
         Item : constant Mesh.Mesh'Class := Mesh.Mesh'Class (Make ("AdaSurfaced"));
      begin
         Check (Item.Get_Surface_Count = 7, "int result from a RefCounted class");
         declare
            Surface : constant Material.Material'Class := Item.Surface_Get_Material (2);
         begin
            Check (To_String (Surface.Get_Name) = "surface 2", "object result: " & To_String (Surface.Get_Name));
            Check (To_String (Surface.Get_Class) = "StandardMaterial3D", "object result class");
            --  Ours is the only reference left: the callback's own was handed to the engine and released.
            Check (RefCounted.RefCounted'Class (Surface).Get_Reference_Count = 1,
                   "object result references:" & RefCounted.RefCounted'Class (Surface).Get_Reference_Count'Image);
         end;
      end;
   end Run;

end Smoke.Results;
