--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Occluder3D;

package Godot.ArrayOccluder3D is

   type ArrayOccluder3D is new Godot.Occluder3D.Occluder3D with null record;

   --  A new ArrayOccluder3D, like ArrayOccluder3D.new () in GDScript.
   function Create return ArrayOccluder3D'Class;

   procedure Set_Arrays
     (Self     : Godot.ArrayOccluder3D.ArrayOccluder3D;
      Vertices : Godot.PackedVector3Array;
      Indices  : Godot.PackedInt32Array);

   procedure Set_Vertices (Self : Godot.ArrayOccluder3D.ArrayOccluder3D; Vertices : Godot.PackedVector3Array);

   procedure Set_Indices (Self : Godot.ArrayOccluder3D.ArrayOccluder3D; Indices : Godot.PackedInt32Array);

   --  Make Extended, an Ada type derived from ArrayOccluder3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ArrayOccluder3D.ArrayOccluder3D with private;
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

end Godot.ArrayOccluder3D;
