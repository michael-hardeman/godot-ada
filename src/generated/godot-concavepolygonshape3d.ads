--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Shape3D;

package Godot.ConcavePolygonShape3D is

   type ConcavePolygonShape3D is new Godot.Shape3D.Shape3D with null record;

   --  A new ConcavePolygonShape3D, like ConcavePolygonShape3D.new () in GDScript.
   function Create return ConcavePolygonShape3D'Class;

   procedure Set_Faces (Self : Godot.ConcavePolygonShape3D.ConcavePolygonShape3D; Faces : Godot.PackedVector3Array);

   function Get_Faces (Self : Godot.ConcavePolygonShape3D.ConcavePolygonShape3D) return Godot.PackedVector3Array;

   procedure Set_Backface_Collision_Enabled
     (Self    : Godot.ConcavePolygonShape3D.ConcavePolygonShape3D;
      Enabled : Boolean);

   function Is_Backface_Collision_Enabled (Self : Godot.ConcavePolygonShape3D.ConcavePolygonShape3D) return Boolean;

   --  Make Extended, an Ada type derived from ConcavePolygonShape3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ConcavePolygonShape3D.ConcavePolygonShape3D with private;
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

end Godot.ConcavePolygonShape3D;
