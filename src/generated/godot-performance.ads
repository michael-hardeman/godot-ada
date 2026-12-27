--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;

package Godot.Performance is

   --  Exposes performance-related data.
   --
   --  This class provides access to a number of different monitors related to performance, such as memory usage,
   --  draw calls, and FPS. These are the same as the values displayed in the Monitor tab in the editor's
   --  Debugger panel. By using the Get_Monitor method of this class, you can access this data from your code.
   --  You can add custom monitors using the Add_Custom_Monitor method. Custom monitors are available in Monitor
   --  tab in the editor's Debugger panel together with built-in monitors.
   --  Note: Some of the built-in monitors are only available in debug mode and will always return 0 when used in
   --  a project exported in release mode.
   --  Note: Some of the built-in monitors are not updated in real-time for performance reasons, so there may be
   --  a delay of up to 1 second between changes.
   --  Note: Custom monitors do not support negative values. Negative values are clamped to 0.
   type Performance is new Godot.Object.Object with null record;

   type Monitor is
      --  The number of frames rendered in the last second. This metric is only updated once per second, even
      --  if queried more often. Higher is better.
     (TIME_FPS,
      --  Time it took to complete one frame, in seconds. Lower is better.
      TIME_PROCESS,
      --  Time it took to complete one physics frame, in seconds. Lower is better.
      TIME_PHYSICS_PROCESS,
      --  Time it took to complete one navigation step, in seconds. This includes navigation map updates as
      --  well as agent avoidance calculations. Lower is better.
      TIME_NAVIGATION_PROCESS,
      --  Static memory currently used, in bytes. Not available in release builds. Lower is better.
      MEMORY_STATIC,
      --  Available static memory. Not available in release builds. Lower is better.
      MEMORY_STATIC_MAX,
      --  Largest amount of memory the message queue buffer has used, in bytes. The message queue is used for
      --  deferred functions calls and notifications. Lower is better.
      MEMORY_MESSAGE_BUFFER_MAX,
      --  Number of objects currently instantiated (including nodes). Lower is better.
      OBJECT_COUNT,
      --  Number of resources currently used. Lower is better.
      OBJECT_RESOURCE_COUNT,
      --  Number of nodes currently instantiated in the scene tree. This also includes the root node. Lower is
      --  better.
      OBJECT_NODE_COUNT,
      --  Number of orphan nodes, i.e. nodes which are not parented to a node of the scene tree. Lower is
      --  better.
      --  Note: This is only available in debug mode and will always return 0 when used in a project exported
      --  in release mode.
      OBJECT_ORPHAN_NODE_COUNT,
      --  The total number of objects in the last rendered frame. This metric doesn't include culled objects
      --  (either via hiding nodes, frustum culling or occlusion culling). Lower is better.
      RENDER_TOTAL_OBJECTS_IN_FRAME,
      --  The total number of vertices or indices rendered in the last rendered frame. This metric doesn't
      --  include primitives from culled objects (either via hiding nodes, frustum culling or occlusion
      --  culling). Due to the depth prepass and shadow passes, the number of primitives is always higher than
      --  the actual number of vertices in the scene (typically double or triple the original vertex count).
      --  Lower is better.
      RENDER_TOTAL_PRIMITIVES_IN_FRAME,
      --  The total number of draw calls performed in the last rendered frame. This metric doesn't include
      --  culled objects (either via hiding nodes, frustum culling or occlusion culling), since they do not
      --  result in draw calls. Lower is better.
      RENDER_TOTAL_DRAW_CALLS_IN_FRAME,
      --  The amount of video memory used (texture and vertex memory combined, in bytes). Since this metric
      --  also includes miscellaneous allocations, this value is always greater than the sum of
      --  RENDER_TEXTURE_MEM_USED and RENDER_BUFFER_MEM_USED. Lower is better.
      RENDER_VIDEO_MEM_USED,
      --  The amount of texture memory used (in bytes). Lower is better.
      RENDER_TEXTURE_MEM_USED,
      --  The amount of render buffer memory used (in bytes). Lower is better.
      RENDER_BUFFER_MEM_USED,
      --  Number of active RigidBody2D nodes in the game. Lower is better.
      PHYSICS_2D_ACTIVE_OBJECTS,
      --  Number of collision pairs in the 2D physics engine. Lower is better.
      PHYSICS_2D_COLLISION_PAIRS,
      --  Number of islands in the 2D physics engine. Lower is better.
      PHYSICS_2D_ISLAND_COUNT,
      --  Number of active RigidBody3D and VehicleBody3D nodes in the game. Lower is better.
      PHYSICS_3D_ACTIVE_OBJECTS,
      --  Number of collision pairs in the 3D physics engine. Lower is better.
      PHYSICS_3D_COLLISION_PAIRS,
      --  Number of islands in the 3D physics engine. Lower is better.
      PHYSICS_3D_ISLAND_COUNT,
      --  Output latency of the AudioServer. Equivalent to calling AudioServer.Get_Output_Latency, it is not
      --  recommended to call this every frame.
      AUDIO_OUTPUT_LATENCY,
      --  Number of active navigation maps in NavigationServer2D and NavigationServer3D. This also includes
      --  the empty default navigation maps created by World2D and World3D instances.
      NAVIGATION_ACTIVE_MAPS,
      --  Number of active navigation regions in NavigationServer2D and NavigationServer3D.
      NAVIGATION_REGION_COUNT,
      --  Number of active navigation agents processing avoidance in NavigationServer2D and
      --  NavigationServer3D.
      NAVIGATION_AGENT_COUNT,
      --  Number of active navigation links in NavigationServer2D and NavigationServer3D.
      NAVIGATION_LINK_COUNT,
      --  Number of navigation mesh polygons in NavigationServer2D and NavigationServer3D.
      NAVIGATION_POLYGON_COUNT,
      --  Number of navigation mesh polygon edges in NavigationServer2D and NavigationServer3D.
      NAVIGATION_EDGE_COUNT,
      --  Number of navigation mesh polygon edges that were merged due to edge key overlap in
      --  NavigationServer2D and NavigationServer3D.
      NAVIGATION_EDGE_MERGE_COUNT,
      --  Number of polygon edges that are considered connected by edge proximity NavigationServer2D and
      --  NavigationServer3D.
      NAVIGATION_EDGE_CONNECTION_COUNT,
      --  Number of navigation mesh polygon edges that could not be merged in NavigationServer2D and
      --  NavigationServer3D. The edges still may be connected by edge proximity or with links.
      NAVIGATION_EDGE_FREE_COUNT,
      --  Number of active navigation obstacles in the NavigationServer2D and NavigationServer3D.
      NAVIGATION_OBSTACLE_COUNT,
      --  Number of pipeline compilations that were triggered by the 2D canvas renderer.
      PIPELINE_COMPILATIONS_CANVAS,
      --  Number of pipeline compilations that were triggered by loading meshes. These compilations will show
      --  up as longer loading times the first time a user runs the game and the pipeline is required.
      PIPELINE_COMPILATIONS_MESH,
      --  Number of pipeline compilations that were triggered by building the surface cache before rendering
      --  the scene. These compilations will show up as a stutter when loading a scene the first time a user
      --  runs the game and the pipeline is required.
      PIPELINE_COMPILATIONS_SURFACE,
      --  Number of pipeline compilations that were triggered while drawing the scene. These compilations will
      --  show up as stutters during gameplay the first time a user runs the game and the pipeline is
      --  required.
      PIPELINE_COMPILATIONS_DRAW,
      --  Number of pipeline compilations that were triggered to optimize the current scene. These
      --  compilations are done in the background and should not cause any stutters whatsoever.
      PIPELINE_COMPILATIONS_SPECIALIZATION,
      --  Number of active navigation maps in the NavigationServer2D. This also includes the empty default
      --  navigation maps created by World2D instances.
      NAVIGATION_2D_ACTIVE_MAPS,
      --  Number of active navigation regions in the NavigationServer2D.
      NAVIGATION_2D_REGION_COUNT,
      --  Number of active navigation agents processing avoidance in the NavigationServer2D.
      NAVIGATION_2D_AGENT_COUNT,
      --  Number of active navigation links in the NavigationServer2D.
      NAVIGATION_2D_LINK_COUNT,
      --  Number of navigation mesh polygons in the NavigationServer2D.
      NAVIGATION_2D_POLYGON_COUNT,
      --  Number of navigation mesh polygon edges in the NavigationServer2D.
      NAVIGATION_2D_EDGE_COUNT,
      --  Number of navigation mesh polygon edges that were merged due to edge key overlap in the
      --  NavigationServer2D.
      NAVIGATION_2D_EDGE_MERGE_COUNT,
      --  Number of polygon edges that are considered connected by edge proximity NavigationServer2D.
      NAVIGATION_2D_EDGE_CONNECTION_COUNT,
      --  Number of navigation mesh polygon edges that could not be merged in the NavigationServer2D. The
      --  edges still may be connected by edge proximity or with links.
      NAVIGATION_2D_EDGE_FREE_COUNT,
      --  Number of active navigation obstacles in the NavigationServer2D.
      NAVIGATION_2D_OBSTACLE_COUNT,
      --  Number of active navigation maps in the NavigationServer3D. This also includes the empty default
      --  navigation maps created by World3D instances.
      NAVIGATION_3D_ACTIVE_MAPS,
      --  Number of active navigation regions in the NavigationServer3D.
      NAVIGATION_3D_REGION_COUNT,
      --  Number of active navigation agents processing avoidance in the NavigationServer3D.
      NAVIGATION_3D_AGENT_COUNT,
      --  Number of active navigation links in the NavigationServer3D.
      NAVIGATION_3D_LINK_COUNT,
      --  Number of navigation mesh polygons in the NavigationServer3D.
      NAVIGATION_3D_POLYGON_COUNT,
      --  Number of navigation mesh polygon edges in the NavigationServer3D.
      NAVIGATION_3D_EDGE_COUNT,
      --  Number of navigation mesh polygon edges that were merged due to edge key overlap in the
      --  NavigationServer3D.
      NAVIGATION_3D_EDGE_MERGE_COUNT,
      --  Number of polygon edges that are considered connected by edge proximity NavigationServer3D.
      NAVIGATION_3D_EDGE_CONNECTION_COUNT,
      --  Number of navigation mesh polygon edges that could not be merged in the NavigationServer3D. The
      --  edges still may be connected by edge proximity or with links.
      NAVIGATION_3D_EDGE_FREE_COUNT,
      --  Number of active navigation obstacles in the NavigationServer3D.
      NAVIGATION_3D_OBSTACLE_COUNT,
      --  The amount of memory used by texture streaming (in bytes). This represents the current VRAM usage of
      --  streamed textures at their currently loaded mipmap levels.
      RENDER_STREAMING_TEXTURE_MEM_USED,
      --  Represents the size of the Monitor enum.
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
      --  Monitor output is formatted as an integer value.
     (MONITOR_TYPE_QUANTITY,
      --  Monitor output is formatted as computer memory. Submitted values should represent a number of bytes.
      MONITOR_TYPE_MEMORY,
      --  Monitor output is formatted as time in milliseconds. Submitted values should represent a time in
      --  seconds (not milliseconds).
      MONITOR_TYPE_TIME,
      --  Monitor output is formatted as a percentage. Submitted values should represent a fractional value
      --  rather than the percentage directly, e.g. 0.5 for 50.00%.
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

   --  Returns the value of one of the available built-in monitors. You should provide one of the Monitor
   --  constants as the argument, like this:
   --
   --    print(Performance.get_monitor(Performance.TIME_FPS)) # Prints the FPS to the console.
   --
   --  See Get_Custom_Monitor to query custom performance monitors' values.
   function Get_Monitor
     (Self          : Godot.Performance.Performance;
      Monitor_Value : Godot.Performance.Monitor) return Long_Float;

   --  Adds a custom monitor with the name Id. You can specify the category of the monitor using slash delimiters
   --  in Id (for example: "Game/NumberOfNPCs"). If there is more than one slash delimiter, then the default
   --  category is used. The default category is "Custom". Prints an error if given Id is already present.
   --
   --    func _ready():
   --        var monitor_value = Callable(self, "get_monitor_value")
   --
   --        # Adds monitor with name "MyName" to category "MyCategory".
   --        Performance.add_custom_monitor("MyCategory/MyMonitor", monitor_value)
   --
   --        # Adds monitor with name "MyName" to category "Custom".
   --        # Note: "MyCategory/MyMonitor" and "MyMonitor" have same name but different IDs, so the code is valid.
   --        Performance.add_custom_monitor("MyMonitor", monitor_value)
   --
   --        # Adds monitor with name "MyName" to category "Custom".
   --        # Note: "MyMonitor" and "Custom/MyMonitor" have same name and same category but different IDs, so the code 
   --  is valid.
   --        Performance.add_custom_monitor("Custom/MyMonitor", monitor_value)
   --
   --        # Adds monitor with name "MyCategoryOne/MyCategoryTwo/MyMonitor" to category "Custom".
   --        Performance.add_custom_monitor("MyCategoryOne/MyCategoryTwo/MyMonitor", monitor_value)
   --
   --    func get_monitor_value():
   --        return randi() % 25
   --
   --  The debugger calls the callable to get the value of custom monitor. The callable must return a zero or
   --  positive integer or floating-point number.
   --  Callables are called with arguments supplied in argument array.
   procedure Add_Custom_Monitor
     (Self           : Godot.Performance.Performance;
      Id             : Godot.StringName;
      Callable_Value : Godot.Callable;
      Arguments      : Godot.GArray := Godot.Empty;
      Type_Value     : Godot.Performance.MonitorType := Godot.Performance.MONITOR_TYPE_QUANTITY);

   --  Removes the custom monitor with given Id. Prints an error if the given Id is already absent.
   procedure Remove_Custom_Monitor (Self : Godot.Performance.Performance; Id : Godot.StringName);

   --  Returns true if custom monitor with the given Id is present, false otherwise.
   function Has_Custom_Monitor (Self : Godot.Performance.Performance; Id : Godot.StringName) return Boolean;

   --  Returns the value of custom monitor with given Id. The callable is called to get the value of custom
   --  monitor. See also Has_Custom_Monitor. Prints an error if the given Id is absent.
   function Get_Custom_Monitor (Self : Godot.Performance.Performance; Id : Godot.StringName) return Godot.Variant;

   --  Returns the last tick in which custom monitor was added/removed (in microseconds since the engine
   --  started). This is set to Time.Get_Ticks_Usec when the monitor is updated.
   function Get_Monitor_Modification_Time (Self : Godot.Performance.Performance) return Interfaces.Unsigned_64;

   --  Returns the names of active custom monitors in an Array.
   --  Godot types: the result is Array[StringName].
   function Get_Custom_Monitor_Names (Self : Godot.Performance.Performance) return Godot.GArray;

   --  Returns the MonitorType values of active custom monitors in an Array.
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
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "Performance", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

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
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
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
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Performance;
