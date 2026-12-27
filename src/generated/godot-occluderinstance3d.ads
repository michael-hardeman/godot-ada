--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.VisualInstance3D;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.Occluder3D;

package Godot.OccluderInstance3D is

   --  Provides occlusion culling for 3D nodes, which improves performance in closed areas.
   --
   --  Occlusion culling can improve rendering performance in closed/semi-open areas by hiding geometry that is
   --  occluded by other objects.
   --  The occlusion culling system is mostly static. OccluderInstance3Ds can be moved or hidden at run-time, but
   --  doing so will trigger a background recomputation that can take several frames. It is recommended to only
   --  move OccluderInstance3Ds sporadically (e.g. for procedural generation purposes), rather than doing so
   --  every frame.
   --  The occlusion culling system works by rendering the occluders on the CPU in parallel using Embree
   --  (https://www.embree.org/), drawing the result to a low-resolution buffer then using this to cull 3D nodes
   --  individually. In the 3D editor, you can preview the occlusion culling buffer by choosing Perspective >
   --  Display Advanced... > Occlusion Culling Buffer in the top-left corner of the 3D viewport. The occlusion
   --  culling buffer quality can be adjusted in the Project Settings.
   --  Baking: Select an OccluderInstance3D node, then use the Bake Occluders button at the top of the 3D editor.
   --  Only opaque materials will be taken into account; transparent materials (alpha-blended or alpha-tested)
   --  will be ignored by the occluder generation.
   --  Note: Occlusion culling is only effective if
   --  ProjectSettings.rendering/occlusion_culling/use_occlusion_culling is true. Enabling occlusion culling has
   --  a cost on the CPU. Only enable occlusion culling if you actually plan to use it. Large open scenes with
   --  few or no objects blocking the view will generally not benefit much from occlusion culling. Large open
   --  scenes generally benefit more from mesh LOD and visibility ranges
   --  (GeometryInstance3D.visibility_range_begin and GeometryInstance3D.visibility_range_end) compared to
   --  occlusion culling.
   --  Note: Due to memory constraints, occlusion culling is not supported by default in Web export templates. It
   --  can be enabled by compiling custom Web export templates with module_raycast_enabled=yes.
   type OccluderInstance3D is new Godot.VisualInstance3D.VisualInstance3D with null record;

   --  A new OccluderInstance3D, like OccluderInstance3D.new () in GDScript.
   function Create return OccluderInstance3D'Class;

   --  The visual layers to account for when baking for occluders. Only MeshInstance3Ds whose
   --  VisualInstance3D.layers match with this bake_mask will be included in the generated occluder mesh. By
   --  default, all objects with opaque materials are taken into account for the occluder baking.
   --  To improve performance and avoid artifacts, it is recommended to exclude dynamic objects, small objects
   --  and fixtures from the baking process by moving them to a separate visual layer and excluding this layer in
   --  bake_mask.
   procedure Set_Bake_Mask (Self : Godot.OccluderInstance3D.OccluderInstance3D; Mask : Interfaces.Unsigned_32);

   --  The visual layers to account for when baking for occluders. Only MeshInstance3Ds whose
   --  VisualInstance3D.layers match with this bake_mask will be included in the generated occluder mesh. By
   --  default, all objects with opaque materials are taken into account for the occluder baking.
   --  To improve performance and avoid artifacts, it is recommended to exclude dynamic objects, small objects
   --  and fixtures from the baking process by moving them to a separate visual layer and excluding this layer in
   --  bake_mask.
   function Get_Bake_Mask (Self : Godot.OccluderInstance3D.OccluderInstance3D) return Interfaces.Unsigned_32;

   --  Based on Value, enables or disables the specified layer in the bake_mask, given a Layer_Number between 1
   --  and 32.
   procedure Set_Bake_Mask_Value
     (Self         : Godot.OccluderInstance3D.OccluderInstance3D;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the bake_mask is enabled, given a Layer_Number between 1 and
   --  32.
   function Get_Bake_Mask_Value
     (Self         : Godot.OccluderInstance3D.OccluderInstance3D;
      Layer_Number : Integer) return Boolean;

   --  The simplification distance to use for simplifying the generated occluder polygon (in 3D units). Higher
   --  values result in a less detailed occluder mesh, which improves performance but reduces culling accuracy.
   --  The occluder geometry is rendered on the CPU, so it is important to keep its geometry as simple as
   --  possible. Since the buffer is rendered at a low resolution, less detailed occluder meshes generally still
   --  work well. The default value is fairly aggressive, so you may have to decrease it if you run into false
   --  negatives (objects being occluded even though they are visible by the camera). A value of 0.01 will act
   --  conservatively, and will keep geometry perceptually unaffected in the occlusion culling buffer. Depending
   --  on the scene, a value of 0.01 may still simplify the mesh noticeably compared to disabling simplification
   --  entirely.
   --  Setting this to 0.0 disables simplification entirely, but vertices in the exact same position will still
   --  be merged. The mesh will also be re-indexed to reduce both the number of vertices and indices.
   --  Note: This uses the meshoptimizer (https://meshoptimizer.org/) library under the hood, similar to LOD
   --  generation.
   procedure Set_Bake_Simplification_Distance
     (Self                    : Godot.OccluderInstance3D.OccluderInstance3D;
      Simplification_Distance : Float);

   --  The simplification distance to use for simplifying the generated occluder polygon (in 3D units). Higher
   --  values result in a less detailed occluder mesh, which improves performance but reduces culling accuracy.
   --  The occluder geometry is rendered on the CPU, so it is important to keep its geometry as simple as
   --  possible. Since the buffer is rendered at a low resolution, less detailed occluder meshes generally still
   --  work well. The default value is fairly aggressive, so you may have to decrease it if you run into false
   --  negatives (objects being occluded even though they are visible by the camera). A value of 0.01 will act
   --  conservatively, and will keep geometry perceptually unaffected in the occlusion culling buffer. Depending
   --  on the scene, a value of 0.01 may still simplify the mesh noticeably compared to disabling simplification
   --  entirely.
   --  Setting this to 0.0 disables simplification entirely, but vertices in the exact same position will still
   --  be merged. The mesh will also be re-indexed to reduce both the number of vertices and indices.
   --  Note: This uses the meshoptimizer (https://meshoptimizer.org/) library under the hood, similar to LOD
   --  generation.
   function Get_Bake_Simplification_Distance (Self : Godot.OccluderInstance3D.OccluderInstance3D) return Float;

   --  The occluder resource for this OccluderInstance3D. You can generate an occluder resource by selecting an
   --  OccluderInstance3D node then using the Bake Occluders button at the top of the editor.
   --  You can also draw your own 2D occluder polygon by adding a new PolygonOccluder3D resource to the occluder
   --  property in the Inspector.
   --  Alternatively, you can select a primitive occluder to use: QuadOccluder3D, BoxOccluder3D or
   --  SphereOccluder3D.
   procedure Set_Occluder
     (Self     : Godot.OccluderInstance3D.OccluderInstance3D;
      Occluder : Godot.Occluder3D.Occluder3D'Class);

   --  The occluder resource for this OccluderInstance3D. You can generate an occluder resource by selecting an
   --  OccluderInstance3D node then using the Bake Occluders button at the top of the editor.
   --  You can also draw your own 2D occluder polygon by adding a new PolygonOccluder3D resource to the occluder
   --  property in the Inspector.
   --  Alternatively, you can select a primitive occluder to use: QuadOccluder3D, BoxOccluder3D or
   --  SphereOccluder3D.
   function Get_Occluder
     (Self : Godot.OccluderInstance3D.OccluderInstance3D) return Godot.Occluder3D.Occluder3D'Class;

   --  Make Extended, an Ada type derived from OccluderInstance3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OccluderInstance3D.OccluderInstance3D with private;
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
        (Extended, Name, "OccluderInstance3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.OccluderInstance3D;
