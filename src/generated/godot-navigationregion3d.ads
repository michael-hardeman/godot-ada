--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.NavigationMesh;

package Godot.NavigationRegion3D is

   --  A traversable 3D region that NavigationAgent3Ds can use for pathfinding.
   --
   --  A traversable 3D region based on a NavigationMesh that NavigationAgent3Ds can use for pathfinding.
   --  Two regions can be connected to each other if they share a similar edge. You can set the minimum distance
   --  between two vertices required to connect two edges by using
   --  NavigationServer3D.Map_Set_Edge_Connection_Margin.
   --  Note: Overlapping two regions' navigation meshes is not enough for connecting two regions. They must share
   --  a similar edge.
   --  The cost of entering this region from another region can be controlled with the enter_cost value.
   --  Note: This value is not added to the path cost when the start position is already inside this region.
   --  The cost of traveling distances inside this region can be controlled with the travel_cost multiplier.
   --  Note: This node caches changes to its properties, so if you make changes to the underlying region RID in
   --  NavigationServer3D, they will not be reflected in this node's properties.
   type NavigationRegion3D is new Godot.Node3D.Node3D with null record;

   --  A new NavigationRegion3D, like NavigationRegion3D.new () in GDScript.
   function Create return NavigationRegion3D'Class;

   --  Returns the RID of this region on the NavigationServer3D. Combined with
   --  NavigationServer3D.Map_Get_Closest_Point_Owner can be used to identify the NavigationRegion3D closest to a
   --  point on the merged navigation map.
   function Get_Rid (Self : Godot.NavigationRegion3D.NavigationRegion3D) return Godot.RID;

   --  The NavigationMesh resource to use.
   procedure Set_Navigation_Mesh
     (Self            : Godot.NavigationRegion3D.NavigationRegion3D;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class);

   --  The NavigationMesh resource to use.
   function Get_Navigation_Mesh
     (Self : Godot.NavigationRegion3D.NavigationRegion3D) return Godot.NavigationMesh.NavigationMesh'Class;

   --  Determines if the NavigationRegion3D is enabled or disabled.
   procedure Set_Enabled (Self : Godot.NavigationRegion3D.NavigationRegion3D; Enabled : Boolean);

   --  Determines if the NavigationRegion3D is enabled or disabled.
   function Is_Enabled (Self : Godot.NavigationRegion3D.NavigationRegion3D) return Boolean;

   --  Sets the RID of the navigation map this region should use. By default the region will automatically join
   --  the World3D default navigation map so this function is only required to override the default map.
   procedure Set_Navigation_Map (Self : Godot.NavigationRegion3D.NavigationRegion3D; Navigation_Map : Godot.RID);

   --  Returns the current navigation map RID used by this region.
   function Get_Navigation_Map (Self : Godot.NavigationRegion3D.NavigationRegion3D) return Godot.RID;

   --  If enabled the navigation region will use edge connections to connect with other navigation regions within
   --  proximity of the navigation map edge connection margin.
   procedure Set_Use_Edge_Connections (Self : Godot.NavigationRegion3D.NavigationRegion3D; Enabled : Boolean);

   --  If enabled the navigation region will use edge connections to connect with other navigation regions within
   --  proximity of the navigation map edge connection margin.
   function Get_Use_Edge_Connections (Self : Godot.NavigationRegion3D.NavigationRegion3D) return Boolean;

   --  A bitfield determining all navigation layers the region belongs to. These navigation layers can be checked
   --  upon when requesting a path with NavigationServer3D.Map_Get_Path.
   procedure Set_Navigation_Layers
     (Self              : Godot.NavigationRegion3D.NavigationRegion3D;
      Navigation_Layers : Interfaces.Unsigned_32);

   --  A bitfield determining all navigation layers the region belongs to. These navigation layers can be checked
   --  upon when requesting a path with NavigationServer3D.Map_Get_Path.
   function Get_Navigation_Layers (Self : Godot.NavigationRegion3D.NavigationRegion3D) return Interfaces.Unsigned_32;

   --  Based on Value, enables or disables the specified layer in the navigation_layers bitmask, given a
   --  Layer_Number between 1 and 32.
   procedure Set_Navigation_Layer_Value
     (Self         : Godot.NavigationRegion3D.NavigationRegion3D;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the navigation_layers bitmask is enabled, given a
   --  Layer_Number between 1 and 32.
   function Get_Navigation_Layer_Value
     (Self         : Godot.NavigationRegion3D.NavigationRegion3D;
      Layer_Number : Integer) return Boolean;

   --  Returns the RID of this region on the NavigationServer3D.
   function Get_Region_Rid (Self : Godot.NavigationRegion3D.NavigationRegion3D) return Godot.RID;

   --  When pathfinding enters this region's navigation mesh from another region's navigation mesh, this
   --  property's value is added to the path distance used to determine the shortest path.
   procedure Set_Enter_Cost (Self : Godot.NavigationRegion3D.NavigationRegion3D; Enter_Cost : Float);

   --  When pathfinding enters this region's navigation mesh from another region's navigation mesh, this
   --  property's value is added to the path distance used to determine the shortest path.
   function Get_Enter_Cost (Self : Godot.NavigationRegion3D.NavigationRegion3D) return Float;

   --  When pathfinding moves inside this region's navigation mesh the traveled distances are multiplied with
   --  travel_cost for determining the shortest path.
   procedure Set_Travel_Cost (Self : Godot.NavigationRegion3D.NavigationRegion3D; Travel_Cost : Float);

   --  When pathfinding moves inside this region's navigation mesh the traveled distances are multiplied with
   --  travel_cost for determining the shortest path.
   function Get_Travel_Cost (Self : Godot.NavigationRegion3D.NavigationRegion3D) return Float;

   --  Bakes the NavigationMesh. If On_Thread is set to true (default), the baking is done on a separate thread.
   --  Baking on separate thread is useful because navigation baking is not a cheap operation. When it is
   --  completed, it automatically sets the new NavigationMesh. Please note that baking on separate thread may be
   --  very slow if geometry is parsed from meshes as async access to each mesh involves heavy synchronization.
   --  Also, please note that baking on a separate thread is automatically disabled on operating systems that
   --  cannot use threads (such as Web with threads disabled).
   procedure Bake_Navigation_Mesh (Self : Godot.NavigationRegion3D.NavigationRegion3D; On_Thread : Boolean := True);

   --  Returns true when the NavigationMesh is being baked on a background thread.
   function Is_Baking (Self : Godot.NavigationRegion3D.NavigationRegion3D) return Boolean;

   --  Returns the axis-aligned bounding box for the region's transformed navigation mesh.
   function Get_Bounds (Self : Godot.NavigationRegion3D.NavigationRegion3D) return Godot.AABB;

   --  Make Extended, an Ada type derived from NavigationRegion3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationRegion3D.NavigationRegion3D with private;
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
        (Extended, Name, "NavigationRegion3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.NavigationRegion3D;
