--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;

package Godot.NavigationPathQueryParameters2D is

   type NavigationPathQueryParameters2D is new Godot.RefCounted.RefCounted with null record;

   type PathfindingAlgorithm is
     (PATHFINDING_ALGORITHM_ASTAR);
   for PathfindingAlgorithm use
     (PATHFINDING_ALGORITHM_ASTAR => 0);
   for PathfindingAlgorithm'Size use 64;

   type PathPostProcessing is
     (PATH_POSTPROCESSING_CORRIDORFUNNEL,
      PATH_POSTPROCESSING_EDGECENTERED,
      PATH_POSTPROCESSING_NONE);
   for PathPostProcessing use
     (PATH_POSTPROCESSING_CORRIDORFUNNEL => 0,
      PATH_POSTPROCESSING_EDGECENTERED => 1,
      PATH_POSTPROCESSING_NONE => 2);
   for PathPostProcessing'Size use 64;

   type PathMetadataFlags is new Interfaces.Unsigned_64;
   PATH_METADATA_INCLUDE_NONE   : constant PathMetadataFlags := 0;
   PATH_METADATA_INCLUDE_TYPES  : constant PathMetadataFlags := 1;
   PATH_METADATA_INCLUDE_RIDS   : constant PathMetadataFlags := 2;
   PATH_METADATA_INCLUDE_OWNERS : constant PathMetadataFlags := 4;
   PATH_METADATA_INCLUDE_ALL    : constant PathMetadataFlags := 7;

   --  A new NavigationPathQueryParameters2D, like NavigationPathQueryParameters2D.new () in GDScript.
   function Create return NavigationPathQueryParameters2D'Class;

   procedure Set_Pathfinding_Algorithm
     (Self                  : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Pathfinding_Algorithm : Godot.NavigationPathQueryParameters2D.PathfindingAlgorithm);

   function Get_Pathfinding_Algorithm
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D)
     return Godot.NavigationPathQueryParameters2D.PathfindingAlgorithm;

   procedure Set_Path_Postprocessing
     (Self                : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Path_Postprocessing : Godot.NavigationPathQueryParameters2D.PathPostProcessing);

   function Get_Path_Postprocessing
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D)
     return Godot.NavigationPathQueryParameters2D.PathPostProcessing;

   procedure Set_Map (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D; Map : Godot.RID);

   function Get_Map (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Godot.RID;

   procedure Set_Start_Position
     (Self           : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Start_Position : Godot.Vector2);

   function Get_Start_Position
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Godot.Vector2;

   procedure Set_Target_Position
     (Self            : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Target_Position : Godot.Vector2);

   function Get_Target_Position
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Godot.Vector2;

   procedure Set_Navigation_Layers
     (Self              : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Navigation_Layers : Interfaces.Unsigned_32);

   function Get_Navigation_Layers
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Interfaces.Unsigned_32;

   procedure Set_Metadata_Flags
     (Self  : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Flags : Godot.NavigationPathQueryParameters2D.PathMetadataFlags);

   function Get_Metadata_Flags
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D)
     return Godot.NavigationPathQueryParameters2D.PathMetadataFlags;

   procedure Set_Simplify_Path
     (Self    : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Enabled : Boolean);

   function Get_Simplify_Path
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Boolean;

   procedure Set_Simplify_Epsilon
     (Self    : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Epsilon : Float);

   function Get_Simplify_Epsilon
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Float;

   procedure Set_Included_Regions
     (Self    : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Regions : Godot.GArray);

   function Get_Included_Regions
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Godot.GArray;

   procedure Set_Excluded_Regions
     (Self    : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Regions : Godot.GArray);

   function Get_Excluded_Regions
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Godot.GArray;

   procedure Set_Path_Return_Max_Length
     (Self   : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Length : Float);

   function Get_Path_Return_Max_Length
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Float;

   procedure Set_Path_Return_Max_Radius
     (Self   : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Radius : Float);

   function Get_Path_Return_Max_Radius
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Float;

   procedure Set_Path_Search_Max_Polygons
     (Self         : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Max_Polygons : Integer);

   function Get_Path_Search_Max_Polygons
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Integer;

   procedure Set_Path_Search_Max_Distance
     (Self     : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Distance : Float);

   function Get_Path_Search_Max_Distance
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Float;

   --  Make Extended, an Ada type derived from NavigationPathQueryParameters2D, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D with private;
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

end Godot.NavigationPathQueryParameters2D;
