--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Properties;
with Godot.Signals;
with Godot.VisualInstance3D;
limited with Godot.CameraAttributes;
limited with Godot.InputEvent;
limited with Godot.VoxelGIData;

package Godot.VoxelGI is

   --  Real-time global illumination (GI) probe.
   --
   --  VoxelGIs are used to provide high-quality real-time indirect light and reflections to scenes. They
   --  precompute the effect of objects that emit light and the effect of static geometry to simulate the
   --  behavior of complex light in real-time. VoxelGIs need to be baked before having a visible effect. However,
   --  once baked, dynamic objects will receive light from them. Furthermore, lights can be fully dynamic or
   --  baked.
   --  Note: VoxelGI is only supported in the Forward+ rendering method, not Mobile or Compatibility.
   --  Procedural generation: VoxelGI can be baked in an exported project, which makes it suitable for
   --  procedurally generated or user-built levels as long as all the geometry is generated in advance. For games
   --  where geometry is generated at any time during gameplay, SDFGI is more suitable (see
   --  Environment.sdfgi_enabled).
   --  Performance: VoxelGI is relatively demanding on the GPU and is not suited to low-end hardware such as
   --  integrated graphics (consider LightmapGI instead). To improve performance, adjust
   --  ProjectSettings.rendering/global_illumination/voxel_gi/quality and enable
   --  ProjectSettings.rendering/global_illumination/gi/use_half_resolution in the Project Settings. To provide a
   --  fallback for low-end hardware, consider adding an option to disable VoxelGI in your project's options
   --  menus. A VoxelGI node can be disabled by hiding it.
   --  Note: Meshes should have sufficiently thick walls to avoid light leaks (avoid one-sided walls). For
   --  interior levels, enclose your level geometry in a sufficiently large box and bridge the loops to close the
   --  mesh. To further prevent light leaks, you can also strategically place temporary MeshInstance3D nodes with
   --  their GeometryInstance3D.gi_mode set to GeometryInstance3D.GI_MODE_STATIC. These temporary nodes can then
   --  be hidden after baking the VoxelGI node.
   type VoxelGI is new Godot.VisualInstance3D.VisualInstance3D with null record;

   type Subdiv is
      --  Use 64 subdivisions. This is the lowest quality setting, but the fastest. Use it if you can, but
      --  especially use it on lower-end hardware.
     (SUBDIV_64,
      --  Use 128 subdivisions. This is the default quality setting.
      SUBDIV_128,
      --  Use 256 subdivisions.
      SUBDIV_256,
      --  Use 512 subdivisions. This is the highest quality setting, but the slowest. On lower-end hardware,
      --  this could cause the GPU to stall.
      SUBDIV_512,
      --  Represents the size of the Subdiv enum.
      SUBDIV_MAX);
   for Subdiv use
     (SUBDIV_64 => 0,
      SUBDIV_128 => 1,
      SUBDIV_256 => 2,
      SUBDIV_512 => 3,
      SUBDIV_MAX => 4);
   for Subdiv'Size use 64;

   --  A new VoxelGI, like VoxelGI.new () in GDScript.
   function Create return VoxelGI'Class;

   --  The VoxelGIData resource that holds the data for this VoxelGI.
   procedure Set_Probe_Data (Self : Godot.VoxelGI.VoxelGI; Data : Godot.VoxelGIData.VoxelGIData'Class);

   --  The VoxelGIData resource that holds the data for this VoxelGI.
   function Get_Probe_Data (Self : Godot.VoxelGI.VoxelGI) return Godot.VoxelGIData.VoxelGIData'Class;

   --  Number of times to subdivide the grid that the VoxelGI operates on. A higher number results in finer
   --  detail and thus higher visual quality, while lower numbers result in better performance.
   procedure Set_Subdiv (Self : Godot.VoxelGI.VoxelGI; Subdiv_Value : Godot.VoxelGI.Subdiv);

   --  Number of times to subdivide the grid that the VoxelGI operates on. A higher number results in finer
   --  detail and thus higher visual quality, while lower numbers result in better performance.
   function Get_Subdiv (Self : Godot.VoxelGI.VoxelGI) return Godot.VoxelGI.Subdiv;

   --  The size of the area covered by the VoxelGI. This must be 1.0 or greater on each axis.
   --  Note: If you make the size larger without increasing the number of subdivisions with subdiv, the size of
   --  each cell will increase and result in less detailed lighting.
   procedure Set_Size (Self : Godot.VoxelGI.VoxelGI; Size : Godot.Vector3);

   --  The size of the area covered by the VoxelGI. This must be 1.0 or greater on each axis.
   --  Note: If you make the size larger without increasing the number of subdivisions with subdiv, the size of
   --  each cell will increase and result in less detailed lighting.
   function Get_Size (Self : Godot.VoxelGI.VoxelGI) return Godot.Vector3;

   --  The CameraAttributes resource that specifies exposure levels to bake at. Auto-exposure and non exposure
   --  properties will be ignored. Exposure settings should be used to reduce the dynamic range present when
   --  baking. If exposure is too high, the VoxelGI will have banding artifacts or may have over-exposure
   --  artifacts.
   procedure Set_Camera_Attributes
     (Self              : Godot.VoxelGI.VoxelGI;
      Camera_Attributes : Godot.CameraAttributes.CameraAttributes'Class);

   --  The CameraAttributes resource that specifies exposure levels to bake at. Auto-exposure and non exposure
   --  properties will be ignored. Exposure settings should be used to reduce the dynamic range present when
   --  baking. If exposure is too high, the VoxelGI will have banding artifacts or may have over-exposure
   --  artifacts.
   function Get_Camera_Attributes (Self : Godot.VoxelGI.VoxelGI) return Godot.CameraAttributes.CameraAttributes'Class;

   --  Bakes the effect from all GeometryInstance3Ds marked with GeometryInstance3D.GI_MODE_STATIC and Light3Ds
   --  marked with either Light3D.BAKE_STATIC or Light3D.BAKE_DYNAMIC. If Create_Visual_Debug is true, after
   --  baking the light, this will generate a MultiMesh that has a cube representing each solid cell with each
   --  cube colored to the cell's albedo color. This can be used to visualize the VoxelGI's data and debug any
   --  issues that may be occurring.
   --  Note: Bake works from the editor and in exported projects. This makes it suitable for procedurally
   --  generated or user-built levels. Baking a VoxelGI node generally takes from 5 to 20 seconds in most scenes.
   --  Reducing subdiv can speed up baking.
   --  Note: GeometryInstance3Ds and Light3Ds must be fully ready before Bake is called. If you are procedurally
   --  creating those and some meshes or lights are missing from your baked VoxelGI, use call_deferred("bake")
   --  instead of calling Bake directly.
   procedure Bake
     (Self                : Godot.VoxelGI.VoxelGI;
      From_Node           : Godot.Node.Node'Class;
      Create_Visual_Debug : Boolean := False);

   --  Bake with From_Node at its default.
   procedure Bake (Self : Godot.VoxelGI.VoxelGI; Create_Visual_Debug : Boolean := False);

   --  Calls Bake with create_visual_debug enabled.
   procedure Debug_Bake (Self : Godot.VoxelGI.VoxelGI);

   --  Make Extended, an Ada type derived from VoxelGI, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VoxelGI.VoxelGI with private;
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
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. (Godot's _process; in full: Godot.Node.Extension)
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks.
      --  Delta_Value is the logical time between physics ticks in seconds and is equal to Engine.time_scale /
      --  Engine.physics_ticks_per_second. (Godot's _physics_process; in full: Godot.Node.Extension)
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the node enters the SceneTree (e.g. upon instantiating, scene changing, or after calling
      --  Add_Child in a script). If the node has children, its Enter_Tree callback will be called first, and
      --  then that of the children. (Godot's _enter_tree; in full: Godot.Node.Extension)
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is about to leave the SceneTree (e.g. upon freeing, scene changing, or after
      --  calling Remove_Child in a script). If the node has children, its Exit_Tree callback will be called
      --  last, after all its children have left the tree. (Godot's _exit_tree; in full: Godot.Node.Extension)
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is "ready", i.e. when both the node and its children have entered the scene
      --  tree. If the node has children, their Ready callbacks get triggered first, and the parent node will
      --  receive the ready notification afterwards. (Godot's _ready; in full: Godot.Node.Extension)
      Ready :
        access procedure
          (Self : in out Extended) := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script. (Godot's _get_configuration_warnings; in full:
      --  Godot.Node.Extension)
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script, and accessibility warnings are enabled in the editor
      --  settings. (Godot's _get_accessibility_configuration_warnings; in full: Godot.Node.Extension)
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called when there is an input event. The input event propagates up through the node tree until a
      --  node consumes it. (Godot's _input; in full: Godot.Node.Extension)
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey, InputEventShortcut, or InputEventJoypadButton hasn't been consumed by
      --  Input or any GUI Control item. It is called before Unhandled_Key_Input and Unhandled_Input. The
      --  input event propagates up through the node tree until a node consumes it. (Godot's _shortcut_input;
      --  in full: Godot.Node.Extension)
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEvent hasn't been consumed by Input or any GUI Control item. It is called after
      --  Shortcut_Input and after Unhandled_Key_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_input; in full: Godot.Node.Extension)
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey hasn't been consumed by Input or any GUI Control item. It is called
      --  after Shortcut_Input but before Unhandled_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_key_input; in full: Godot.Node.Extension)
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called during accessibility information updates to determine the currently focused sub-element,
      --  should return a sub-element RID or the value returned by Get_Accessibility_Element. (Godot's
      --  _get_focused_accessibility_element; in full: Godot.Node.Extension)
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "VoxelGI", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.VoxelGI;
