--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
with Interfaces;

package Godot.Performance is

   type Performance is new Godot.Object.Object with null record;

   type Monitor is
     (TIME_FPS,
      TIME_PROCESS,
      TIME_PHYSICS_PROCESS,
      TIME_NAVIGATION_PROCESS,
      MEMORY_STATIC,
      MEMORY_STATIC_MAX,
      MEMORY_MESSAGE_BUFFER_MAX,
      OBJECT_COUNT,
      OBJECT_RESOURCE_COUNT,
      OBJECT_NODE_COUNT,
      OBJECT_ORPHAN_NODE_COUNT,
      RENDER_TOTAL_OBJECTS_IN_FRAME,
      RENDER_TOTAL_PRIMITIVES_IN_FRAME,
      RENDER_TOTAL_DRAW_CALLS_IN_FRAME,
      RENDER_VIDEO_MEM_USED,
      RENDER_TEXTURE_MEM_USED,
      RENDER_BUFFER_MEM_USED,
      PHYSICS_2D_ACTIVE_OBJECTS,
      PHYSICS_2D_COLLISION_PAIRS,
      PHYSICS_2D_ISLAND_COUNT,
      PHYSICS_3D_ACTIVE_OBJECTS,
      PHYSICS_3D_COLLISION_PAIRS,
      PHYSICS_3D_ISLAND_COUNT,
      AUDIO_OUTPUT_LATENCY,
      NAVIGATION_ACTIVE_MAPS,
      NAVIGATION_REGION_COUNT,
      NAVIGATION_AGENT_COUNT,
      NAVIGATION_LINK_COUNT,
      NAVIGATION_POLYGON_COUNT,
      NAVIGATION_EDGE_COUNT,
      NAVIGATION_EDGE_MERGE_COUNT,
      NAVIGATION_EDGE_CONNECTION_COUNT,
      NAVIGATION_EDGE_FREE_COUNT,
      NAVIGATION_OBSTACLE_COUNT,
      PIPELINE_COMPILATIONS_CANVAS,
      PIPELINE_COMPILATIONS_MESH,
      PIPELINE_COMPILATIONS_SURFACE,
      PIPELINE_COMPILATIONS_DRAW,
      PIPELINE_COMPILATIONS_SPECIALIZATION,
      NAVIGATION_2D_ACTIVE_MAPS,
      NAVIGATION_2D_REGION_COUNT,
      NAVIGATION_2D_AGENT_COUNT,
      NAVIGATION_2D_LINK_COUNT,
      NAVIGATION_2D_POLYGON_COUNT,
      NAVIGATION_2D_EDGE_COUNT,
      NAVIGATION_2D_EDGE_MERGE_COUNT,
      NAVIGATION_2D_EDGE_CONNECTION_COUNT,
      NAVIGATION_2D_EDGE_FREE_COUNT,
      NAVIGATION_2D_OBSTACLE_COUNT,
      NAVIGATION_3D_ACTIVE_MAPS,
      NAVIGATION_3D_REGION_COUNT,
      NAVIGATION_3D_AGENT_COUNT,
      NAVIGATION_3D_LINK_COUNT,
      NAVIGATION_3D_POLYGON_COUNT,
      NAVIGATION_3D_EDGE_COUNT,
      NAVIGATION_3D_EDGE_MERGE_COUNT,
      NAVIGATION_3D_EDGE_CONNECTION_COUNT,
      NAVIGATION_3D_EDGE_FREE_COUNT,
      NAVIGATION_3D_OBSTACLE_COUNT,
      RENDER_STREAMING_TEXTURE_MEM_USED,
      MONITOR_MAX);
   for Monitor use
     (TIME_FPS => 0,
      TIME_PROCESS => 1,
      TIME_PHYSICS_PROCESS => 2,
      TIME_NAVIGATION_PROCESS => 3,
      MEMORY_STATIC => 4,
      MEMORY_STATIC_MAX => 5,
      MEMORY_MESSAGE_BUFFER_MAX => 6,
      OBJECT_COUNT => 7,
      OBJECT_RESOURCE_COUNT => 8,
      OBJECT_NODE_COUNT => 9,
      OBJECT_ORPHAN_NODE_COUNT => 10,
      RENDER_TOTAL_OBJECTS_IN_FRAME => 11,
      RENDER_TOTAL_PRIMITIVES_IN_FRAME => 12,
      RENDER_TOTAL_DRAW_CALLS_IN_FRAME => 13,
      RENDER_VIDEO_MEM_USED => 14,
      RENDER_TEXTURE_MEM_USED => 15,
      RENDER_BUFFER_MEM_USED => 16,
      PHYSICS_2D_ACTIVE_OBJECTS => 17,
      PHYSICS_2D_COLLISION_PAIRS => 18,
      PHYSICS_2D_ISLAND_COUNT => 19,
      PHYSICS_3D_ACTIVE_OBJECTS => 20,
      PHYSICS_3D_COLLISION_PAIRS => 21,
      PHYSICS_3D_ISLAND_COUNT => 22,
      AUDIO_OUTPUT_LATENCY => 23,
      NAVIGATION_ACTIVE_MAPS => 24,
      NAVIGATION_REGION_COUNT => 25,
      NAVIGATION_AGENT_COUNT => 26,
      NAVIGATION_LINK_COUNT => 27,
      NAVIGATION_POLYGON_COUNT => 28,
      NAVIGATION_EDGE_COUNT => 29,
      NAVIGATION_EDGE_MERGE_COUNT => 30,
      NAVIGATION_EDGE_CONNECTION_COUNT => 31,
      NAVIGATION_EDGE_FREE_COUNT => 32,
      NAVIGATION_OBSTACLE_COUNT => 33,
      PIPELINE_COMPILATIONS_CANVAS => 34,
      PIPELINE_COMPILATIONS_MESH => 35,
      PIPELINE_COMPILATIONS_SURFACE => 36,
      PIPELINE_COMPILATIONS_DRAW => 37,
      PIPELINE_COMPILATIONS_SPECIALIZATION => 38,
      NAVIGATION_2D_ACTIVE_MAPS => 39,
      NAVIGATION_2D_REGION_COUNT => 40,
      NAVIGATION_2D_AGENT_COUNT => 41,
      NAVIGATION_2D_LINK_COUNT => 42,
      NAVIGATION_2D_POLYGON_COUNT => 43,
      NAVIGATION_2D_EDGE_COUNT => 44,
      NAVIGATION_2D_EDGE_MERGE_COUNT => 45,
      NAVIGATION_2D_EDGE_CONNECTION_COUNT => 46,
      NAVIGATION_2D_EDGE_FREE_COUNT => 47,
      NAVIGATION_2D_OBSTACLE_COUNT => 48,
      NAVIGATION_3D_ACTIVE_MAPS => 49,
      NAVIGATION_3D_REGION_COUNT => 50,
      NAVIGATION_3D_AGENT_COUNT => 51,
      NAVIGATION_3D_LINK_COUNT => 52,
      NAVIGATION_3D_POLYGON_COUNT => 53,
      NAVIGATION_3D_EDGE_COUNT => 54,
      NAVIGATION_3D_EDGE_MERGE_COUNT => 55,
      NAVIGATION_3D_EDGE_CONNECTION_COUNT => 56,
      NAVIGATION_3D_EDGE_FREE_COUNT => 57,
      NAVIGATION_3D_OBSTACLE_COUNT => 58,
      RENDER_STREAMING_TEXTURE_MEM_USED => 59,
      MONITOR_MAX => 60);
   for Monitor'Size use 64;

   type MonitorType is
     (MONITOR_TYPE_QUANTITY,
      MONITOR_TYPE_MEMORY,
      MONITOR_TYPE_TIME,
      MONITOR_TYPE_PERCENTAGE);
   for MonitorType use
     (MONITOR_TYPE_QUANTITY => 0,
      MONITOR_TYPE_MEMORY => 1,
      MONITOR_TYPE_TIME => 2,
      MONITOR_TYPE_PERCENTAGE => 3);
   for MonitorType'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return Performance;

   --  A new Performance, like Performance.new () in GDScript.
   function Create return Performance'Class;

   function Get_Monitor
     (Self          : Godot.Performance.Performance;
      Monitor_Value : Godot.Performance.Monitor) return Long_Float;

   procedure Add_Custom_Monitor
     (Self           : Godot.Performance.Performance;
      Id             : Godot.StringName;
      Callable_Value : Godot.Callable;
      Arguments      : Godot.GArray := Godot.Empty;
      Type_Value     : Godot.Performance.MonitorType := Godot.Performance.MONITOR_TYPE_QUANTITY);

   procedure Remove_Custom_Monitor (Self : Godot.Performance.Performance; Id : Godot.StringName);

   function Has_Custom_Monitor (Self : Godot.Performance.Performance; Id : Godot.StringName) return Boolean;

   function Get_Custom_Monitor (Self : Godot.Performance.Performance; Id : Godot.StringName) return Godot.Variant;

   function Get_Monitor_Modification_Time (Self : Godot.Performance.Performance) return Interfaces.Unsigned_64;

   --  Godot types: the result is Array[StringName].
   function Get_Custom_Monitor_Names (Self : Godot.Performance.Performance) return Godot.GArray;

   function Get_Custom_Monitor_Types (Self : Godot.Performance.Performance) return Godot.PackedInt32Array;

   --  The methods above, called on the Singleton.
   function Get_Monitor (Monitor_Value : Godot.Performance.Monitor) return Long_Float;
   procedure Add_Custom_Monitor
     (Id             : Godot.StringName;
      Callable_Value : Godot.Callable;
      Arguments      : Godot.GArray := Godot.Empty;
      Type_Value     : Godot.Performance.MonitorType := Godot.Performance.MONITOR_TYPE_QUANTITY);
   procedure Remove_Custom_Monitor (Id : Godot.StringName);
   function Has_Custom_Monitor (Id : Godot.StringName) return Boolean;
   function Get_Custom_Monitor (Id : Godot.StringName) return Godot.Variant;
   function Get_Monitor_Modification_Time return Interfaces.Unsigned_64;
   function Get_Custom_Monitor_Names return Godot.GArray;
   function Get_Custom_Monitor_Types return Godot.PackedInt32Array;

   --  Make Extended, an Ada type derived from Performance, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Performance.Performance with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "Performance", Runs_In_Editor, Notification);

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

end Godot.Performance;
