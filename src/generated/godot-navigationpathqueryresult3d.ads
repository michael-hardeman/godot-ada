--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.NavigationPathQueryResult3D is

   type NavigationPathQueryResult3D is new Godot.RefCounted.RefCounted with null record;

   type PathSegmentType is
     (PATH_SEGMENT_TYPE_REGION,
      PATH_SEGMENT_TYPE_LINK);
   for PathSegmentType use
     (PATH_SEGMENT_TYPE_REGION => 0,
      PATH_SEGMENT_TYPE_LINK => 1);
   for PathSegmentType'Size use 64;

   --  A new NavigationPathQueryResult3D, like NavigationPathQueryResult3D.new () in GDScript.
   function Create return NavigationPathQueryResult3D'Class;

   procedure Set_Path
     (Self : Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D;
      Path : Godot.PackedVector3Array);

   function Get_Path
     (Self : Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D) return Godot.PackedVector3Array;

   procedure Set_Path_Types
     (Self       : Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D;
      Path_Types : Godot.PackedInt32Array);

   function Get_Path_Types
     (Self : Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D) return Godot.PackedInt32Array;

   procedure Set_Path_Rids
     (Self      : Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D;
      Path_Rids : Godot.GArray);

   function Get_Path_Rids (Self : Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D) return Godot.GArray;

   procedure Set_Path_Owner_Ids
     (Self           : Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D;
      Path_Owner_Ids : Godot.PackedInt64Array);

   function Get_Path_Owner_Ids
     (Self : Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D) return Godot.PackedInt64Array;

   procedure Set_Path_Length (Self : Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D; Length : Float);

   function Get_Path_Length (Self : Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D) return Float;

   procedure Reset (Self : Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D);

   --  Make Extended, an Ada type derived from NavigationPathQueryResult3D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.NavigationPathQueryResult3D;
