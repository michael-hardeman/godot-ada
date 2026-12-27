--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.GeometryInstance3D;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.BaseMaterial3D;
limited with Godot.Font;
limited with Godot.InputEvent;
limited with Godot.TextServer;
limited with Godot.TriangleMesh;

package Godot.Label3D is

   --  A node for displaying plain text in 3D space.
   --
   --  A node for displaying plain text in 3D space. By adjusting various properties of this node, you can
   --  configure things such as the text's appearance and whether it always faces the camera.
   type Label3D is new Godot.GeometryInstance3D.GeometryInstance3D with null record;

   type DrawFlags is
      --  If set, lights in the environment affect the label.
     (FLAG_SHADED,
      --  If set, text can be seen from the back as well. If not, the text is invisible when looking at it
      --  from behind.
      FLAG_DOUBLE_SIDED,
      --  Disables the depth test, so this object is drawn on top of all others. However, objects drawn after
      --  it in the draw order may cover it.
      FLAG_DISABLE_DEPTH_TEST,
      --  Label is scaled by depth so that it always appears the same size on screen.
      FLAG_FIXED_SIZE,
      --  Represents the size of the DrawFlags enum.
      FLAG_MAX);
   for DrawFlags use
     (FLAG_SHADED => 0,
      FLAG_DOUBLE_SIDED => 1,
      FLAG_DISABLE_DEPTH_TEST => 2,
      FLAG_FIXED_SIZE => 3,
      FLAG_MAX => 4);
   for DrawFlags'Size use 64;

   type AlphaCutMode is
      --  This mode performs standard alpha blending. It can display translucent areas, but transparency
      --  sorting issues may be visible when multiple transparent materials are overlapping.
      --  GeometryInstance3D.cast_shadow has no effect when this transparency mode is used; the Label3D will
      --  never cast shadows.
     (ALPHA_CUT_DISABLED,
      --  This mode only allows fully transparent or fully opaque pixels. Harsh edges will be visible unless
      --  some form of screen-space antialiasing is enabled (see
      --  ProjectSettings.rendering/anti_aliasing/quality/screen_space_aa). This mode is also known as alpha
      --  testing or 1-bit transparency.
      --  Note: This mode might have issues with anti-aliased fonts and outlines, try adjusting
      --  alpha_scissor_threshold or using MSDF font.
      --  Note: When using text with overlapping glyphs (e.g., cursive scripts), this mode might have
      --  transparency sorting issues between the main text and the outline.
      ALPHA_CUT_DISCARD,
      --  This mode draws fully opaque pixels in the depth prepass. This is slower than ALPHA_CUT_DISABLED or
      --  ALPHA_CUT_DISCARD, but it allows displaying translucent areas and smooth edges while using proper
      --  sorting.
      --  Note: When using text with overlapping glyphs (e.g., cursive scripts), this mode might have
      --  transparency sorting issues between the main text and the outline.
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

   --  A new Label3D, like Label3D.new () in GDScript.
   function Create return Label3D'Class;

   --  Controls the text's horizontal alignment. Supports left, center, right, and fill (also known as justify).
   procedure Set_Horizontal_Alignment
     (Self      : Godot.Label3D.Label3D;
      Alignment : Godot.Global_Scope.HorizontalAlignment);

   --  Controls the text's horizontal alignment. Supports left, center, right, and fill (also known as justify).
   function Get_Horizontal_Alignment (Self : Godot.Label3D.Label3D) return Godot.Global_Scope.HorizontalAlignment;

   --  Controls the text's vertical alignment. Supports top, center, and bottom.
   procedure Set_Vertical_Alignment (Self : Godot.Label3D.Label3D; Alignment : Godot.Global_Scope.VerticalAlignment);

   --  Controls the text's vertical alignment. Supports top, center, and bottom.
   function Get_Vertical_Alignment (Self : Godot.Label3D.Label3D) return Godot.Global_Scope.VerticalAlignment;

   --  Text Color of the Label3D.
   procedure Set_Modulate (Self : Godot.Label3D.Label3D; Modulate : Godot.Color);

   --  Text Color of the Label3D.
   function Get_Modulate (Self : Godot.Label3D.Label3D) return Godot.Color;

   --  The tint of text outline.
   procedure Set_Outline_Modulate (Self : Godot.Label3D.Label3D; Modulate : Godot.Color);

   --  The tint of text outline.
   function Get_Outline_Modulate (Self : Godot.Label3D.Label3D) return Godot.Color;

   --  The text to display on screen.
   procedure Set_Text (Self : Godot.Label3D.Label3D; Text : Godot.GString);

   --  The text to display on screen.
   function Get_Text (Self : Godot.Label3D.Label3D) return Godot.GString;

   --  Base text writing direction.
   procedure Set_Text_Direction (Self : Godot.Label3D.Label3D; Direction_Value : Godot.TextServer.Direction);

   --  Base text writing direction.
   function Get_Text_Direction (Self : Godot.Label3D.Label3D) return Godot.TextServer.Direction;

   --  Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is
   --  used instead.
   procedure Set_Language (Self : Godot.Label3D.Label3D; Language : Godot.GString);

   --  Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is
   --  used instead.
   function Get_Language (Self : Godot.Label3D.Label3D) return Godot.GString;

   --  Set BiDi algorithm override for the structured text.
   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.Label3D.Label3D;
      Parser : Godot.TextServer.StructuredTextParser);

   --  Set BiDi algorithm override for the structured text.
   function Get_Structured_Text_Bidi_Override
     (Self : Godot.Label3D.Label3D) return Godot.TextServer.StructuredTextParser;

   --  Set additional options for BiDi override.
   procedure Set_Structured_Text_Bidi_Override_Options (Self : Godot.Label3D.Label3D; Args : Godot.GArray);

   --  Set additional options for BiDi override.
   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.Label3D.Label3D) return Godot.GArray;

   --  If true, all the text displays as UPPERCASE.
   procedure Set_Uppercase (Self : Godot.Label3D.Label3D; Enable : Boolean);

   --  If true, all the text displays as UPPERCASE.
   function Is_Uppercase (Self : Godot.Label3D.Label3D) return Boolean;

   --  Sets the render priority for the text. Higher priority objects will be sorted in front of lower priority
   --  objects.
   --  Note: This only applies if alpha_cut is set to ALPHA_CUT_DISABLED (default value).
   --  Note: This only applies to sorting of transparent objects. This will not impact how transparent objects
   --  are sorted relative to opaque objects. This is because opaque objects are not sorted, while transparent
   --  objects are sorted from back to front (subject to priority).
   procedure Set_Render_Priority (Self : Godot.Label3D.Label3D; Priority : Integer);

   --  Sets the render priority for the text. Higher priority objects will be sorted in front of lower priority
   --  objects.
   --  Note: This only applies if alpha_cut is set to ALPHA_CUT_DISABLED (default value).
   --  Note: This only applies to sorting of transparent objects. This will not impact how transparent objects
   --  are sorted relative to opaque objects. This is because opaque objects are not sorted, while transparent
   --  objects are sorted from back to front (subject to priority).
   function Get_Render_Priority (Self : Godot.Label3D.Label3D) return Integer;

   --  Sets the render priority for the text outline. Higher priority objects will be sorted in front of lower
   --  priority objects.
   --  Note: This only applies if alpha_cut is set to ALPHA_CUT_DISABLED (default value).
   --  Note: This only applies to sorting of transparent objects. This will not impact how transparent objects
   --  are sorted relative to opaque objects. This is because opaque objects are not sorted, while transparent
   --  objects are sorted from back to front (subject to priority).
   procedure Set_Outline_Render_Priority (Self : Godot.Label3D.Label3D; Priority : Integer);

   --  Sets the render priority for the text outline. Higher priority objects will be sorted in front of lower
   --  priority objects.
   --  Note: This only applies if alpha_cut is set to ALPHA_CUT_DISABLED (default value).
   --  Note: This only applies to sorting of transparent objects. This will not impact how transparent objects
   --  are sorted relative to opaque objects. This is because opaque objects are not sorted, while transparent
   --  objects are sorted from back to front (subject to priority).
   function Get_Outline_Render_Priority (Self : Godot.Label3D.Label3D) return Integer;

   --  Font configuration used to display text.
   procedure Set_Font (Self : Godot.Label3D.Label3D; Font_Value : Godot.Font.Font'Class);

   --  Font configuration used to display text.
   function Get_Font (Self : Godot.Label3D.Label3D) return Godot.Font.Font'Class;

   --  Font size of the Label3D's text. To make the font look more detailed when up close, increase font_size
   --  while decreasing pixel_size at the same time.
   --  Higher font sizes require more time to render new characters, which can cause stuttering during gameplay.
   procedure Set_Font_Size (Self : Godot.Label3D.Label3D; Size : Integer);

   --  Font size of the Label3D's text. To make the font look more detailed when up close, increase font_size
   --  while decreasing pixel_size at the same time.
   --  Higher font sizes require more time to render new characters, which can cause stuttering during gameplay.
   function Get_Font_Size (Self : Godot.Label3D.Label3D) return Integer;

   --  Text outline size.
   procedure Set_Outline_Size (Self : Godot.Label3D.Label3D; Outline_Size : Integer);

   --  Text outline size.
   function Get_Outline_Size (Self : Godot.Label3D.Label3D) return Integer;

   --  Additional vertical spacing between lines (in pixels), spacing is added to line descent. This value can be
   --  negative.
   procedure Set_Line_Spacing (Self : Godot.Label3D.Label3D; Line_Spacing : Float);

   --  Additional vertical spacing between lines (in pixels), spacing is added to line descent. This value can be
   --  negative.
   function Get_Line_Spacing (Self : Godot.Label3D.Label3D) return Float;

   --  If set to something other than TextServer.AUTOWRAP_OFF, the text gets wrapped inside the node's bounding
   --  rectangle. If you resize the node, it will change its height automatically to show all the text.
   procedure Set_Autowrap_Mode (Self : Godot.Label3D.Label3D; Autowrap_Mode : Godot.TextServer.AutowrapMode);

   --  If set to something other than TextServer.AUTOWRAP_OFF, the text gets wrapped inside the node's bounding
   --  rectangle. If you resize the node, it will change its height automatically to show all the text.
   function Get_Autowrap_Mode (Self : Godot.Label3D.Label3D) return Godot.TextServer.AutowrapMode;

   --  Autowrap space trimming flags. See TextServer.BREAK_TRIM_START_EDGE_SPACES and
   --  TextServer.BREAK_TRIM_END_EDGE_SPACES for more info.
   procedure Set_Autowrap_Trim_Flags
     (Self                : Godot.Label3D.Label3D;
      Autowrap_Trim_Flags : Godot.TextServer.LineBreakFlag);

   --  Autowrap space trimming flags. See TextServer.BREAK_TRIM_START_EDGE_SPACES and
   --  TextServer.BREAK_TRIM_END_EDGE_SPACES for more info.
   function Get_Autowrap_Trim_Flags (Self : Godot.Label3D.Label3D) return Godot.TextServer.LineBreakFlag;

   --  Line fill alignment rules.
   procedure Set_Justification_Flags
     (Self                : Godot.Label3D.Label3D;
      Justification_Flags : Godot.TextServer.JustificationFlag);

   --  Line fill alignment rules.
   function Get_Justification_Flags (Self : Godot.Label3D.Label3D) return Godot.TextServer.JustificationFlag;

   --  Text width (in pixels), used for autowrap and fill alignment.
   procedure Set_Width (Self : Godot.Label3D.Label3D; Width : Float);

   --  Text width (in pixels), used for autowrap and fill alignment.
   function Get_Width (Self : Godot.Label3D.Label3D) return Float;

   --  The size of one pixel's width on the label to scale it in 3D. To make the font look more detailed when up
   --  close, increase font_size while decreasing pixel_size at the same time.
   procedure Set_Pixel_Size (Self : Godot.Label3D.Label3D; Pixel_Size : Float);

   --  The size of one pixel's width on the label to scale it in 3D. To make the font look more detailed when up
   --  close, increase font_size while decreasing pixel_size at the same time.
   function Get_Pixel_Size (Self : Godot.Label3D.Label3D) return Float;

   --  The text drawing offset (in pixels).
   procedure Set_Offset (Self : Godot.Label3D.Label3D; Offset : Godot.Vector2);

   --  The text drawing offset (in pixels).
   function Get_Offset (Self : Godot.Label3D.Label3D) return Godot.Vector2;

   --  If true, the specified Flag will be enabled.
   procedure Set_Draw_Flag
     (Self    : Godot.Label3D.Label3D;
      Flag    : Godot.Label3D.DrawFlags;
      Enabled : Boolean);

   --  Returns the value of the specified flag.
   function Get_Draw_Flag (Self : Godot.Label3D.Label3D; Flag : Godot.Label3D.DrawFlags) return Boolean;

   --  The billboard mode to use for the label.
   procedure Set_Billboard_Mode (Self : Godot.Label3D.Label3D; Mode : Godot.BaseMaterial3D.BillboardMode);

   --  The billboard mode to use for the label.
   function Get_Billboard_Mode (Self : Godot.Label3D.Label3D) return Godot.BaseMaterial3D.BillboardMode;

   --  The alpha cutting mode to use for the sprite.
   procedure Set_Alpha_Cut_Mode (Self : Godot.Label3D.Label3D; Mode : Godot.Label3D.AlphaCutMode);

   --  The alpha cutting mode to use for the sprite.
   function Get_Alpha_Cut_Mode (Self : Godot.Label3D.Label3D) return Godot.Label3D.AlphaCutMode;

   --  Threshold at which the alpha scissor will discard values.
   procedure Set_Alpha_Scissor_Threshold (Self : Godot.Label3D.Label3D; Threshold : Float);

   --  Threshold at which the alpha scissor will discard values.
   function Get_Alpha_Scissor_Threshold (Self : Godot.Label3D.Label3D) return Float;

   --  The hashing scale for Alpha Hash. Recommended values between 0 and 2.
   procedure Set_Alpha_Hash_Scale (Self : Godot.Label3D.Label3D; Threshold : Float);

   --  The hashing scale for Alpha Hash. Recommended values between 0 and 2.
   function Get_Alpha_Hash_Scale (Self : Godot.Label3D.Label3D) return Float;

   --  The type of alpha antialiasing to apply.
   procedure Set_Alpha_Antialiasing (Self : Godot.Label3D.Label3D; Alpha_Aa : Godot.BaseMaterial3D.AlphaAntiAliasing);

   --  The type of alpha antialiasing to apply.
   function Get_Alpha_Antialiasing (Self : Godot.Label3D.Label3D) return Godot.BaseMaterial3D.AlphaAntiAliasing;

   --  Threshold at which antialiasing will be applied on the alpha channel.
   procedure Set_Alpha_Antialiasing_Edge (Self : Godot.Label3D.Label3D; Edge : Float);

   --  Threshold at which antialiasing will be applied on the alpha channel.
   function Get_Alpha_Antialiasing_Edge (Self : Godot.Label3D.Label3D) return Float;

   --  Filter flags for the texture.
   procedure Set_Texture_Filter (Self : Godot.Label3D.Label3D; Mode : Godot.BaseMaterial3D.TextureFilter);

   --  Filter flags for the texture.
   function Get_Texture_Filter (Self : Godot.Label3D.Label3D) return Godot.BaseMaterial3D.TextureFilter;

   --  Returns a TriangleMesh with the label's vertices following its current configuration (such as its
   --  pixel_size).
   function Generate_Triangle_Mesh (Self : Godot.Label3D.Label3D) return Godot.TriangleMesh.TriangleMesh'Class;

   --  Make Extended, an Ada type derived from Label3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Label3D.Label3D with private;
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
        (Extended, Name, "Label3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Label3D;
