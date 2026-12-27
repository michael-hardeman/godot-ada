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

package Godot.VisualInstance3D is

   --  Parent of all visual 3D nodes.
   --
   --  The VisualInstance3D is used to connect a resource to a visual representation. All visual 3D nodes inherit
   --  from the VisualInstance3D. In general, you should not access the VisualInstance3D properties directly as
   --  they are accessed and managed by the nodes that inherit from VisualInstance3D. VisualInstance3D is the
   --  node representation of the RenderingServer instance.
   type VisualInstance3D is new Godot.Node3D.Node3D with null record;

   --  A new VisualInstance3D, like VisualInstance3D.new () in GDScript.
   function Create return VisualInstance3D'Class;

   --  Sets the resource that is instantiated by this VisualInstance3D, which changes how the engine handles the
   --  VisualInstance3D under the hood. Equivalent to RenderingServer.Instance_Set_Base.
   procedure Set_Base (Self : Godot.VisualInstance3D.VisualInstance3D; Base : Godot.RID);

   --  Returns the RID of the resource associated with this VisualInstance3D. For example, if the Node is a
   --  MeshInstance3D, this will return the RID of the associated Mesh.
   function Get_Base (Self : Godot.VisualInstance3D.VisualInstance3D) return Godot.RID;

   --  Returns the RID of this instance. This RID is the same as the RID returned by
   --  RenderingServer.Instance_Create. This RID is needed if you want to call RenderingServer functions directly
   --  on this VisualInstance3D.
   function Get_Instance (Self : Godot.VisualInstance3D.VisualInstance3D) return Godot.RID;

   --  The render layer(s) this VisualInstance3D is drawn on.
   --  This object will only be visible for Camera3Ds whose cull mask includes any of the render layers this
   --  VisualInstance3D is set to.
   --  For Light3Ds, this can be used to control which VisualInstance3Ds are affected by a specific light. For
   --  GPUParticles3D, this can be used to control which particles are effected by a specific attractor. For
   --  Decals, this can be used to control which VisualInstance3Ds are affected by a specific decal.
   --  To adjust layers more easily using a script, use Get_Layer_Mask_Value and Set_Layer_Mask_Value.
   --  Note: VoxelGI, SDFGI and LightmapGI will always take all layers into account to determine what contributes
   --  to global illumination. If this is an issue, set GeometryInstance3D.gi_mode to
   --  GeometryInstance3D.GI_MODE_DISABLED for meshes and Light3D.light_bake_mode to Light3D.BAKE_DISABLED for
   --  lights to exclude them from global illumination.
   procedure Set_Layer_Mask (Self : Godot.VisualInstance3D.VisualInstance3D; Mask : Interfaces.Unsigned_32);

   --  The render layer(s) this VisualInstance3D is drawn on.
   --  This object will only be visible for Camera3Ds whose cull mask includes any of the render layers this
   --  VisualInstance3D is set to.
   --  For Light3Ds, this can be used to control which VisualInstance3Ds are affected by a specific light. For
   --  GPUParticles3D, this can be used to control which particles are effected by a specific attractor. For
   --  Decals, this can be used to control which VisualInstance3Ds are affected by a specific decal.
   --  To adjust layers more easily using a script, use Get_Layer_Mask_Value and Set_Layer_Mask_Value.
   --  Note: VoxelGI, SDFGI and LightmapGI will always take all layers into account to determine what contributes
   --  to global illumination. If this is an issue, set GeometryInstance3D.gi_mode to
   --  GeometryInstance3D.GI_MODE_DISABLED for meshes and Light3D.light_bake_mode to Light3D.BAKE_DISABLED for
   --  lights to exclude them from global illumination.
   function Get_Layer_Mask (Self : Godot.VisualInstance3D.VisualInstance3D) return Interfaces.Unsigned_32;

   --  Based on Value, enables or disables the specified layer in the layers, given a Layer_Number between 1 and
   --  20.
   procedure Set_Layer_Mask_Value
     (Self         : Godot.VisualInstance3D.VisualInstance3D;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the layers is enabled, given a Layer_Number between 1 and
   --  20.
   function Get_Layer_Mask_Value
     (Self         : Godot.VisualInstance3D.VisualInstance3D;
      Layer_Number : Integer) return Boolean;

   --  The amount by which the depth of this VisualInstance3D will be adjusted when sorting by depth. Uses the
   --  same units as the engine (which are typically meters). Adjusting it to a higher value will make the
   --  VisualInstance3D reliably draw on top of other VisualInstance3Ds that are otherwise positioned at the same
   --  spot. To ensure it always draws on top of other objects around it (not positioned at the same spot), set
   --  the value to be greater than the distance between this VisualInstance3D and the other nearby
   --  VisualInstance3Ds.
   procedure Set_Sorting_Offset (Self : Godot.VisualInstance3D.VisualInstance3D; Offset : Float);

   --  The amount by which the depth of this VisualInstance3D will be adjusted when sorting by depth. Uses the
   --  same units as the engine (which are typically meters). Adjusting it to a higher value will make the
   --  VisualInstance3D reliably draw on top of other VisualInstance3Ds that are otherwise positioned at the same
   --  spot. To ensure it always draws on top of other objects around it (not positioned at the same spot), set
   --  the value to be greater than the distance between this VisualInstance3D and the other nearby
   --  VisualInstance3Ds.
   function Get_Sorting_Offset (Self : Godot.VisualInstance3D.VisualInstance3D) return Float;

   --  If true, the object is sorted based on the AABB center. The object will be sorted based on the global
   --  position otherwise.
   --  The AABB center based sorting is generally more accurate for 3D models. The position based sorting instead
   --  allows to better control the drawing order when working with GPUParticles3D and CPUParticles3D.
   procedure Set_Sorting_Use_Aabb_Center (Self : Godot.VisualInstance3D.VisualInstance3D; Enabled : Boolean);

   --  If true, the object is sorted based on the AABB center. The object will be sorted based on the global
   --  position otherwise.
   --  The AABB center based sorting is generally more accurate for 3D models. The position based sorting instead
   --  allows to better control the drawing order when working with GPUParticles3D and CPUParticles3D.
   function Is_Sorting_Use_Aabb_Center (Self : Godot.VisualInstance3D.VisualInstance3D) return Boolean;

   --  Returns the AABB (also known as the bounding box) for this VisualInstance3D.
   function Get_Aabb (Self : Godot.VisualInstance3D.VisualInstance3D) return Godot.AABB;

   --  Make Extended, an Ada type derived from VisualInstance3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualInstance3D.VisualInstance3D with private;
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
        (Extended, Name, "VisualInstance3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.VisualInstance3D;
