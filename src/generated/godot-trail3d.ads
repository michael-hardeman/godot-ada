--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.LineBase3D;
with Godot.Properties;
with Godot.Signals;
limited with Godot.Curve;
limited with Godot.Gradient;
limited with Godot.InputEvent;
limited with Godot.ShaderMaterial;

package Godot.Trail3D is

   --  A node to draw lines behind moving objects.
   --
   --  The Trail3D node draws a flat line in space, with an optional billboard mode.
   --  Note: This node is designed for visual effects. For solid lines, pipes, and tubes, use a CSGPolygon3D node
   --  in CSGPolygon3D.MODE_PATH mode.
   type Trail3D is new Godot.LineBase3D.LineBase3D with null record;

   type LimitMode is
      --  Limit the trail length in time.
     (LIMIT_MODE_LIFETIME,
      --  Limit the trail length in size.
      LIMIT_MODE_MAX_LENGTH,
      --  Represents the size of the LimitMode enum.
      LIMIT_MODE_MAX);
   for LimitMode use
     (LIMIT_MODE_LIFETIME => 0,
      LIMIT_MODE_MAX_LENGTH => 1,
      LIMIT_MODE_MAX => 2);
   for LimitMode'Size use 64;

   --  A new Trail3D, like Trail3D.new () in GDScript.
   function Create return Trail3D'Class;

   --  Width of the trail.
   procedure Set_Width (Self : Godot.Trail3D.Trail3D; Width : Float);

   --  Width of the trail.
   function Get_Width (Self : Godot.Trail3D.Trail3D) return Float;

   --  Width across the length of the trail.
   procedure Set_Width_Curve (Self : Godot.Trail3D.Trail3D; Curve_Value : Godot.Curve.Curve'Class);

   --  Width across the length of the trail.
   function Get_Width_Curve (Self : Godot.Trail3D.Trail3D) return Godot.Curve.Curve'Class;

   --  If true, the trail will generate new points from its head.
   --  Note: Only one active trail is supported. Setting this property to true will cause the existing trail mesh
   --  to be cleared.
   procedure Set_Emitting (Self : Godot.Trail3D.Trail3D; Emitting : Boolean);

   --  If true, the trail will generate new points from its head.
   --  Note: Only one active trail is supported. Setting this property to true will cause the existing trail mesh
   --  to be cleared.
   function Is_Emitting (Self : Godot.Trail3D.Trail3D) return Boolean;

   --  The color of the trail.
   --  Note: Colors with values above 1.0 (overbright) are not supported.
   --  Note: To have a visible effect on a BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be
   --  true. For a ShaderMaterial, ALBEDO *= COLOR.rgb; must be inserted in the shader's fragment() function.
   --  Otherwise, color will have no visible effect.
   procedure Set_Color (Self : Godot.Trail3D.Trail3D; Color_Value : Godot.Color);

   --  The color of the trail.
   --  Note: Colors with values above 1.0 (overbright) are not supported.
   --  Note: To have a visible effect on a BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be
   --  true. For a ShaderMaterial, ALBEDO *= COLOR.rgb; must be inserted in the shader's fragment() function.
   --  Otherwise, color will have no visible effect.
   function Get_Color (Self : Godot.Trail3D.Trail3D) return Godot.Color;

   --  The color gradient over the trail length.
   --  Note: Colors with values above 1.0 (overbright) are not supported.
   --  Note: To have a visible effect on a BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be
   --  true. For a ShaderMaterial, ALBEDO *= COLOR.rgb; must be inserted in the shader's fragment() function.
   --  Otherwise, color will have no visible effect.
   procedure Set_Color_Gradient (Self : Godot.Trail3D.Trail3D; Gradient_Value : Godot.Gradient.Gradient'Class);

   --  The color gradient over the trail length.
   --  Note: Colors with values above 1.0 (overbright) are not supported.
   --  Note: To have a visible effect on a BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be
   --  true. For a ShaderMaterial, ALBEDO *= COLOR.rgb; must be inserted in the shader's fragment() function.
   --  Otherwise, color will have no visible effect.
   function Get_Color_Gradient (Self : Godot.Trail3D.Trail3D) return Godot.Gradient.Gradient'Class;

   --  The material mode for the trail.
   procedure Set_Material_Mode (Self : Godot.Trail3D.Trail3D; Material_Mode : Godot.LineBase3D.MaterialMode);

   --  The material mode for the trail.
   function Get_Material_Mode (Self : Godot.Trail3D.Trail3D) return Godot.LineBase3D.MaterialMode;

   --  The material to assign to the trail mesh when material_mode is LineBase3D.MATERIAL_MODE_CUSTOM.
   --  Tip: To preserve billboarding, use the following shader as a base:
   --
   --    shader_type spatial;
   --    render_mode blend_mix, depth_draw_never, unshaded, skip_vertex_transform, cull_disabled;
   --
   --    void vertex() {
   --        // Billboarding code for trails
   --        // CUSTOM0 contains the tangent of the trail and the width.
   --        if (dot(CUSTOM0.xyz, CUSTOM0.xyz) > 0.0) {
   --            vec3 p = (inverse(MODELVIEW_MATRIX) * vec4(0.0, 0.0, 0.0, 1.0)).xyz;
   --            p = VERTEX - p;
   --            vec3 t = CUSTOM0.xyz;
   --            vec3 binormal = normalize(cross(p, t));
   --            vec3 normal = normalize(cross(t, binormal));
   --            vec3 tangent = normalize(cross(binormal, normal));
   --            VERTEX += CUSTOM0.w * binormal;
   --            NORMAL = normal;
   --            TANGENT = tangent;
   --            BINORMAL = binormal;
   --        }
   --    }
   --
   --    void fragment() {
   --        ALBEDO = COLOR.rgb;
   --        ALPHA = COLOR.a;
   --    }
   procedure Set_Material (Self : Godot.Trail3D.Trail3D; Material : Godot.ShaderMaterial.ShaderMaterial'Class);

   --  The material to assign to the trail mesh when material_mode is LineBase3D.MATERIAL_MODE_CUSTOM.
   --  Tip: To preserve billboarding, use the following shader as a base:
   --
   --    shader_type spatial;
   --    render_mode blend_mix, depth_draw_never, unshaded, skip_vertex_transform, cull_disabled;
   --
   --    void vertex() {
   --        // Billboarding code for trails
   --        // CUSTOM0 contains the tangent of the trail and the width.
   --        if (dot(CUSTOM0.xyz, CUSTOM0.xyz) > 0.0) {
   --            vec3 p = (inverse(MODELVIEW_MATRIX) * vec4(0.0, 0.0, 0.0, 1.0)).xyz;
   --            p = VERTEX - p;
   --            vec3 t = CUSTOM0.xyz;
   --            vec3 binormal = normalize(cross(p, t));
   --            vec3 normal = normalize(cross(t, binormal));
   --            vec3 tangent = normalize(cross(binormal, normal));
   --            VERTEX += CUSTOM0.w * binormal;
   --            NORMAL = normal;
   --            TANGENT = tangent;
   --            BINORMAL = binormal;
   --        }
   --    }
   --
   --    void fragment() {
   --        ALBEDO = COLOR.rgb;
   --        ALPHA = COLOR.a;
   --    }
   function Get_Material (Self : Godot.Trail3D.Trail3D) return Godot.ShaderMaterial.ShaderMaterial'Class;

   --  Alignment of the trail. Possible options are LineBase3D.MESH_ALIGNMENT_LOCAL for a 3D line, and
   --  LineBase3D.MESH_ALIGNMENT_BILLBOARD for a billboarded line.
   procedure Set_Mesh_Alignment (Self : Godot.Trail3D.Trail3D; Alignment : Godot.LineBase3D.MeshAlignment);

   --  Alignment of the trail. Possible options are LineBase3D.MESH_ALIGNMENT_LOCAL for a 3D line, and
   --  LineBase3D.MESH_ALIGNMENT_BILLBOARD for a billboarded line.
   function Get_Mesh_Alignment (Self : Godot.Trail3D.Trail3D) return Godot.LineBase3D.MeshAlignment;

   --  UV multiplier across the length of the trail.
   procedure Set_Tiling_Multiplier (Self : Godot.Trail3D.Trail3D; Tiling_Multiplier : Float);

   --  UV multiplier across the length of the trail.
   function Get_Tiling_Multiplier (Self : Godot.Trail3D.Trail3D) return Float;

   --  How to tile the UVs across the length of the trail.
   procedure Set_Tiling_Mode (Self : Godot.Trail3D.Trail3D; Tiling_Mode : Godot.LineBase3D.TilingMode);

   --  How to tile the UVs across the length of the trail.
   function Get_Tiling_Mode (Self : Godot.Trail3D.Trail3D) return Godot.LineBase3D.TilingMode;

   --  Clears the trail.
   procedure Clear (Self : Godot.Trail3D.Trail3D);

   --  Minimum required distance before adding a new section.
   procedure Set_Min_Section_Length (Self : Godot.Trail3D.Trail3D; Min_Section_Length : Float);

   --  Minimum required distance before adding a new section.
   function Get_Min_Section_Length (Self : Godot.Trail3D.Trail3D) return Float;

   --  Whether to limit the trail by lifetime or length.
   procedure Set_Limit_Mode (Self : Godot.Trail3D.Trail3D; Limit_Mode : Godot.Trail3D.LimitMode);

   --  Whether to limit the trail by lifetime or length.
   function Get_Limit_Mode (Self : Godot.Trail3D.Trail3D) return Godot.Trail3D.LimitMode;

   --  The lifetime of the trail when limit_mode is LIMIT_MODE_LIFETIME.
   procedure Set_Lifetime (Self : Godot.Trail3D.Trail3D; Lifetime : Float);

   --  The lifetime of the trail when limit_mode is LIMIT_MODE_LIFETIME.
   function Get_Lifetime (Self : Godot.Trail3D.Trail3D) return Float;

   --  The maximum length of the trail when limit_mode is LIMIT_MODE_MAX_LENGTH.
   procedure Set_Max_Length (Self : Godot.Trail3D.Trail3D; Max_Length : Float);

   --  The maximum length of the trail when limit_mode is LIMIT_MODE_MAX_LENGTH.
   function Get_Max_Length (Self : Godot.Trail3D.Trail3D) return Float;

   --  If true, pins the UVs to their positions in space.
   procedure Set_Pin_Uv (Self : Godot.Trail3D.Trail3D; Pin_Uv : Boolean);

   --  If true, pins the UVs to their positions in space.
   function Get_Pin_Uv (Self : Godot.Trail3D.Trail3D) return Boolean;

   --  Returns the current length of the trail.
   function Get_Current_Length (Self : Godot.Trail3D.Trail3D) return Float;

   --  Make Extended, an Ada type derived from Trail3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Trail3D.Trail3D with private;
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
        (Extended, Name, "Trail3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Trail3D;
