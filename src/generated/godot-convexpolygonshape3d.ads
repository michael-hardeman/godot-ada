--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Shape3D;

package Godot.ConvexPolygonShape3D is

   type ConvexPolygonShape3D is new Godot.Shape3D.Shape3D with null record;

   --  A new ConvexPolygonShape3D, like ConvexPolygonShape3D.new () in GDScript.
   function Create return ConvexPolygonShape3D'Class;

   procedure Set_Points (Self : Godot.ConvexPolygonShape3D.ConvexPolygonShape3D; Points : Godot.PackedVector3Array);

   function Get_Points (Self : Godot.ConvexPolygonShape3D.ConvexPolygonShape3D) return Godot.PackedVector3Array;

   --  Make Extended, an Ada type derived from ConvexPolygonShape3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ConvexPolygonShape3D.ConvexPolygonShape3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ConvexPolygonShape3D;
