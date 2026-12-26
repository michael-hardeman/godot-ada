--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.NavigationPathQueryParameters3D is

   type NavigationPathQueryParameters3D is new Godot.RefCounted.RefCounted with null record;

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

   --  A new NavigationPathQueryParameters3D, like NavigationPathQueryParameters3D.new () in GDScript.
   function Create return NavigationPathQueryParameters3D'Class;

   procedure Set_Pathfinding_Algorithm
     (Self                  : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Pathfinding_Algorithm : Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm);

   function Get_Pathfinding_Algorithm
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D)
     return Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm;

   procedure Set_Path_Postprocessing
     (Self                : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Path_Postprocessing : Godot.NavigationPathQueryParameters3D.PathPostProcessing);

   function Get_Path_Postprocessing
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D)
     return Godot.NavigationPathQueryParameters3D.PathPostProcessing;

   procedure Set_Map (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D; Map : Godot.RID);

   function Get_Map (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Godot.RID;

   procedure Set_Start_Position
     (Self           : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Start_Position : Godot.Vector3);

   function Get_Start_Position
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Godot.Vector3;

   procedure Set_Target_Position
     (Self            : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Target_Position : Godot.Vector3);

   function Get_Target_Position
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Godot.Vector3;

   procedure Set_Navigation_Layers
     (Self              : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Navigation_Layers : Interfaces.Unsigned_32);

   function Get_Navigation_Layers
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Interfaces.Unsigned_32;

   procedure Set_Metadata_Flags
     (Self  : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Flags : Godot.NavigationPathQueryParameters3D.PathMetadataFlags);

   function Get_Metadata_Flags
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D)
     return Godot.NavigationPathQueryParameters3D.PathMetadataFlags;

   procedure Set_Simplify_Path
     (Self    : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Enabled : Boolean);

   function Get_Simplify_Path
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Boolean;

   procedure Set_Simplify_Epsilon
     (Self    : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Epsilon : Float);

   function Get_Simplify_Epsilon
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Float;

   --  Godot types: Regions is Array[RID].
   procedure Set_Included_Regions
     (Self    : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Regions : Godot.GArray);

   --  Godot types: the result is Array[RID].
   function Get_Included_Regions
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Godot.GArray;

   --  Godot types: Regions is Array[RID].
   procedure Set_Excluded_Regions
     (Self    : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Regions : Godot.GArray);

   --  Godot types: the result is Array[RID].
   function Get_Excluded_Regions
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Godot.GArray;

   procedure Set_Path_Return_Max_Length
     (Self   : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Length : Float);

   function Get_Path_Return_Max_Length
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Float;

   procedure Set_Path_Return_Max_Radius
     (Self   : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Radius : Float);

   function Get_Path_Return_Max_Radius
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Float;

   procedure Set_Path_Search_Max_Polygons
     (Self         : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Max_Polygons : Integer);

   function Get_Path_Search_Max_Polygons
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Integer;

   procedure Set_Path_Search_Max_Distance
     (Self     : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Distance : Float);

   function Get_Path_Search_Max_Distance
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Float;

   --  Make Extended, an Ada type derived from NavigationPathQueryParameters3D, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "NavigationPathQueryParameters3D", Runs_In_Editor,
        Notification);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.NavigationPathQueryParameters3D;
