--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.NavigationPathQueryResult2D is

   type NavigationPathQueryResult2D is new Godot.RefCounted.RefCounted with null record;

   type PathSegmentType is
     (PATH_SEGMENT_TYPE_REGION,
      PATH_SEGMENT_TYPE_LINK);
   for PathSegmentType use
     (PATH_SEGMENT_TYPE_REGION => 0,
      PATH_SEGMENT_TYPE_LINK => 1);
   for PathSegmentType'Size use 64;

   --  A new NavigationPathQueryResult2D, like NavigationPathQueryResult2D.new () in GDScript.
   function Create return NavigationPathQueryResult2D'Class;

   procedure Set_Path
     (Self : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D;
      Path : Godot.PackedVector2Array);

   function Get_Path
     (Self : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D) return Godot.PackedVector2Array;

   procedure Set_Path_Types
     (Self       : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D;
      Path_Types : Godot.PackedInt32Array);

   function Get_Path_Types
     (Self : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D) return Godot.PackedInt32Array;

   procedure Set_Path_Rids
     (Self      : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D;
      Path_Rids : Godot.GArray);

   function Get_Path_Rids (Self : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D) return Godot.GArray;

   procedure Set_Path_Owner_Ids
     (Self           : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D;
      Path_Owner_Ids : Godot.PackedInt64Array);

   function Get_Path_Owner_Ids
     (Self : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D) return Godot.PackedInt64Array;

   procedure Set_Path_Length (Self : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D; Length : Float);

   function Get_Path_Length (Self : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D) return Float;

   procedure Reset (Self : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D);

   --  Make Extended, an Ada type derived from NavigationPathQueryResult2D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D with private;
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

end Godot.NavigationPathQueryResult2D;
