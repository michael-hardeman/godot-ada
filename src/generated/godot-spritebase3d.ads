--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.GeometryInstance3D;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.BaseMaterial3D;
limited with Godot.InputEvent;
limited with Godot.TriangleMesh;

package Godot.SpriteBase3D is

   --  2D sprite node in 3D environment.
   --
   --  A node that displays 2D texture information in a 3D environment. See also Sprite3D where many other
   --  properties are defined.
   type SpriteBase3D is new Godot.GeometryInstance3D.GeometryInstance3D with null record;

   type DrawFlags is
      --  If set, the texture's transparency and the opacity are used to make those parts of the sprite
      --  invisible.
     (FLAG_TRANSPARENT,
      --  If set, lights in the environment affect the sprite.
      FLAG_SHADED,
      --  If set, texture can be seen from the back as well. If not, the texture is invisible when looking at
      --  it from behind.
      FLAG_DOUBLE_SIDED,
      --  Disables the depth test, so this object is drawn on top of all others. However, objects drawn after
      --  it in the draw order may cover it.
      FLAG_DISABLE_DEPTH_TEST,
      --  Label is scaled by depth so that it always appears the same size on screen.
      FLAG_FIXED_SIZE,
      --  Represents the size of the DrawFlags enum.
      FLAG_MAX);
   for DrawFlags use
     (FLAG_TRANSPARENT => 0,
      FLAG_SHADED => 1,
      FLAG_DOUBLE_SIDED => 2,
      FLAG_DISABLE_DEPTH_TEST => 3,
      FLAG_FIXED_SIZE => 4,
      FLAG_MAX => 5);
   for DrawFlags'Size use 64;

   type AlphaCutMode is
      --  This mode performs standard alpha blending. It can display translucent areas, but transparency
      --  sorting issues may be visible when multiple transparent materials are overlapping.
     (ALPHA_CUT_DISABLED,
      --  This mode only allows fully transparent or fully opaque pixels. Harsh edges will be visible unless
      --  some form of screen-space antialiasing is enabled (see
      --  ProjectSettings.rendering/anti_aliasing/quality/screen_space_aa). On the bright side, this mode
      --  doesn't suffer from transparency sorting issues when multiple transparent materials are overlapping.
      --  This mode is also known as alpha testing or 1-bit transparency.
      ALPHA_CUT_DISCARD,
      --  This mode draws fully opaque pixels in the depth prepass. This is slower than ALPHA_CUT_DISABLED or
      --  ALPHA_CUT_DISCARD, but it allows displaying translucent areas and smooth edges while using proper
      --  sorting.
      ALPHA_CUT_OPAQUE_PREPASS,
      --  This mode draws cuts off all values below a spatially-deterministic threshold, the rest will remain
      --  opaque.
      ALPHA_CUT_HASH);
   for AlphaCutMode use
     (ALPHA_CUT_DISABLED => 0,
      ALPHA_CUT_DISCARD => 1,
      ALPHA_CUT_OPAQUE_PREPASS => 2,
      ALPHA_CUT_HASH => 3);
   for AlphaCutMode'Size use 64;

   --  If true, texture will be centered.
   procedure Set_Centered (Self : Godot.SpriteBase3D.SpriteBase3D; Centered : Boolean);

   --  If true, texture will be centered.
   function Is_Centered (Self : Godot.SpriteBase3D.SpriteBase3D) return Boolean;

   --  The texture's drawing offset.
   --  Note: When you increase offset.y in Sprite3D, the sprite moves upward in world space (i.e., +Y is up).
   procedure Set_Offset (Self : Godot.SpriteBase3D.SpriteBase3D; Offset : Godot.Vector2);

   --  The texture's drawing offset.
   --  Note: When you increase offset.y in Sprite3D, the sprite moves upward in world space (i.e., +Y is up).
   function Get_Offset (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.Vector2;

   --  If true, texture is flipped horizontally.
   procedure Set_Flip_H (Self : Godot.SpriteBase3D.SpriteBase3D; Flip_H : Boolean);

   --  If true, texture is flipped horizontally.
   function Is_Flipped_H (Self : Godot.SpriteBase3D.SpriteBase3D) return Boolean;

   --  If true, texture is flipped vertically.
   procedure Set_Flip_V (Self : Godot.SpriteBase3D.SpriteBase3D; Flip_V : Boolean);

   --  If true, texture is flipped vertically.
   function Is_Flipped_V (Self : Godot.SpriteBase3D.SpriteBase3D) return Boolean;

   --  A color value used to multiply the texture's colors. Can be used for mood-coloring or to simulate the
   --  color of ambient light.
   --  Note: Unlike CanvasItem.modulate for 2D, colors with values above 1.0 (overbright) are not supported.
   --  Note: If a GeometryInstance3D.material_override is defined on the SpriteBase3D, the material override must
   --  be configured to take vertex colors into account for albedo. Otherwise, the color defined in modulate will
   --  be ignored. For a BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a
   --  ShaderMaterial, ALBEDO *= COLOR.rgb; must be inserted in the shader's fragment() function.
   procedure Set_Modulate (Self : Godot.SpriteBase3D.SpriteBase3D; Modulate : Godot.Color);

   --  A color value used to multiply the texture's colors. Can be used for mood-coloring or to simulate the
   --  color of ambient light.
   --  Note: Unlike CanvasItem.modulate for 2D, colors with values above 1.0 (overbright) are not supported.
   --  Note: If a GeometryInstance3D.material_override is defined on the SpriteBase3D, the material override must
   --  be configured to take vertex colors into account for albedo. Otherwise, the color defined in modulate will
   --  be ignored. For a BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a
   --  ShaderMaterial, ALBEDO *= COLOR.rgb; must be inserted in the shader's fragment() function.
   function Get_Modulate (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.Color;

   --  Sets the render priority for the sprite. Higher priority objects will be sorted in front of lower priority
   --  objects.
   --  Note: This only applies if alpha_cut is set to ALPHA_CUT_DISABLED (default value).
   --  Note: This only applies to sorting of transparent objects. This will not impact how transparent objects
   --  are sorted relative to opaque objects. This is because opaque objects are not sorted, while transparent
   --  objects are sorted from back to front (subject to priority).
   procedure Set_Render_Priority (Self : Godot.SpriteBase3D.SpriteBase3D; Priority : Integer);

   --  Sets the render priority for the sprite. Higher priority objects will be sorted in front of lower priority
   --  objects.
   --  Note: This only applies if alpha_cut is set to ALPHA_CUT_DISABLED (default value).
   --  Note: This only applies to sorting of transparent objects. This will not impact how transparent objects
   --  are sorted relative to opaque objects. This is because opaque objects are not sorted, while transparent
   --  objects are sorted from back to front (subject to priority).
   function Get_Render_Priority (Self : Godot.SpriteBase3D.SpriteBase3D) return Integer;

   --  The size of one pixel's width on the sprite to scale it in 3D.
   procedure Set_Pixel_Size (Self : Godot.SpriteBase3D.SpriteBase3D; Pixel_Size : Float);

   --  The size of one pixel's width on the sprite to scale it in 3D.
   function Get_Pixel_Size (Self : Godot.SpriteBase3D.SpriteBase3D) return Float;

   --  The direction in which the front of the texture faces.
   procedure Set_Axis (Self : Godot.SpriteBase3D.SpriteBase3D; Axis : Godot.Vector3_Axis);

   --  The direction in which the front of the texture faces.
   function Get_Axis (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.Vector3_Axis;

   --  If true, the specified flag will be enabled.
   procedure Set_Draw_Flag
     (Self    : Godot.SpriteBase3D.SpriteBase3D;
      Flag    : Godot.SpriteBase3D.DrawFlags;
      Enabled : Boolean);

   --  Returns the value of the specified flag.
   function Get_Draw_Flag
     (Self : Godot.SpriteBase3D.SpriteBase3D;
      Flag : Godot.SpriteBase3D.DrawFlags) return Boolean;

   --  The alpha cutting mode to use for the sprite.
   procedure Set_Alpha_Cut_Mode (Self : Godot.SpriteBase3D.SpriteBase3D; Mode : Godot.SpriteBase3D.AlphaCutMode);

   --  The alpha cutting mode to use for the sprite.
   function Get_Alpha_Cut_Mode (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.SpriteBase3D.AlphaCutMode;

   --  Threshold at which the alpha scissor will discard values.
   procedure Set_Alpha_Scissor_Threshold (Self : Godot.SpriteBase3D.SpriteBase3D; Threshold : Float);

   --  Threshold at which the alpha scissor will discard values.
   function Get_Alpha_Scissor_Threshold (Self : Godot.SpriteBase3D.SpriteBase3D) return Float;

   --  The hashing scale for Alpha Hash. Recommended values between 0 and 2.
   procedure Set_Alpha_Hash_Scale (Self : Godot.SpriteBase3D.SpriteBase3D; Threshold : Float);

   --  The hashing scale for Alpha Hash. Recommended values between 0 and 2.
   function Get_Alpha_Hash_Scale (Self : Godot.SpriteBase3D.SpriteBase3D) return Float;

   --  The type of alpha antialiasing to apply.
   procedure Set_Alpha_Antialiasing
     (Self     : Godot.SpriteBase3D.SpriteBase3D;
      Alpha_Aa : Godot.BaseMaterial3D.AlphaAntiAliasing);

   --  The type of alpha antialiasing to apply.
   function Get_Alpha_Antialiasing
     (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.BaseMaterial3D.AlphaAntiAliasing;

   --  Threshold at which antialiasing will be applied on the alpha channel.
   procedure Set_Alpha_Antialiasing_Edge (Self : Godot.SpriteBase3D.SpriteBase3D; Edge : Float);

   --  Threshold at which antialiasing will be applied on the alpha channel.
   function Get_Alpha_Antialiasing_Edge (Self : Godot.SpriteBase3D.SpriteBase3D) return Float;

   --  The billboard mode to use for the sprite.
   --  Note: When billboarding is enabled and the material also casts shadows, billboards will face the camera in
   --  the scene when rendering shadows. In scenes with multiple cameras, the intended shadow cannot be
   --  determined and this will result in undefined behavior. See GitHub Pull Request #72638
   --  (https://github.com/godotengine/godot/pull/72638) for details.
   procedure Set_Billboard_Mode (Self : Godot.SpriteBase3D.SpriteBase3D; Mode : Godot.BaseMaterial3D.BillboardMode);

   --  The billboard mode to use for the sprite.
   --  Note: When billboarding is enabled and the material also casts shadows, billboards will face the camera in
   --  the scene when rendering shadows. In scenes with multiple cameras, the intended shadow cannot be
   --  determined and this will result in undefined behavior. See GitHub Pull Request #72638
   --  (https://github.com/godotengine/godot/pull/72638) for details.
   function Get_Billboard_Mode (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.BaseMaterial3D.BillboardMode;

   --  Filter flags for the texture.
   --  Note: Linear filtering may cause artifacts around the edges, which are especially noticeable on opaque
   --  textures. To prevent this, use textures with transparent or identical colors around the edges.
   procedure Set_Texture_Filter (Self : Godot.SpriteBase3D.SpriteBase3D; Mode : Godot.BaseMaterial3D.TextureFilter);

   --  Filter flags for the texture.
   --  Note: Linear filtering may cause artifacts around the edges, which are especially noticeable on opaque
   --  textures. To prevent this, use textures with transparent or identical colors around the edges.
   function Get_Texture_Filter (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.BaseMaterial3D.TextureFilter;

   --  Returns the rectangle representing this sprite.
   function Get_Item_Rect (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.Rect2;

   --  Returns a TriangleMesh with the sprite's vertices following its current configuration (such as its axis
   --  and pixel_size).
   function Generate_Triangle_Mesh
     (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.TriangleMesh.TriangleMesh'Class;

   --  Make Extended, an Ada type derived from SpriteBase3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SpriteBase3D.SpriteBase3D with private;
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
        (Extended, Name, "SpriteBase3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.SpriteBase3D;
