--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.GeometryInstance3D;
with Godot.Global_Scope;
with Godot.Signals;
limited with Godot.BaseMaterial3D;
limited with Godot.Font;
limited with Godot.InputEvent;
limited with Godot.TextServer;
limited with Godot.TriangleMesh;

package Godot.Label3D is

   type Label3D is new Godot.GeometryInstance3D.GeometryInstance3D with null record;

   type DrawFlags is
     (FLAG_SHADED,
      FLAG_DOUBLE_SIDED,
      FLAG_DISABLE_DEPTH_TEST,
      FLAG_FIXED_SIZE,
      FLAG_MAX);
   for DrawFlags use
     (FLAG_SHADED => 0,
      FLAG_DOUBLE_SIDED => 1,
      FLAG_DISABLE_DEPTH_TEST => 2,
      FLAG_FIXED_SIZE => 3,
      FLAG_MAX => 4);
   for DrawFlags'Size use 64;

   type AlphaCutMode is
     (ALPHA_CUT_DISABLED,
      ALPHA_CUT_DISCARD,
      ALPHA_CUT_OPAQUE_PREPASS,
      ALPHA_CUT_HASH);
   for AlphaCutMode use
     (ALPHA_CUT_DISABLED => 0,
      ALPHA_CUT_DISCARD => 1,
      ALPHA_CUT_OPAQUE_PREPASS => 2,
      ALPHA_CUT_HASH => 3);
   for AlphaCutMode'Size use 64;

   --  A new Label3D, like Label3D.new () in GDScript.
   function Create return Label3D'Class;

   procedure Set_Horizontal_Alignment
     (Self      : Godot.Label3D.Label3D;
      Alignment : Godot.Global_Scope.HorizontalAlignment);

   function Get_Horizontal_Alignment (Self : Godot.Label3D.Label3D) return Godot.Global_Scope.HorizontalAlignment;

   procedure Set_Vertical_Alignment (Self : Godot.Label3D.Label3D; Alignment : Godot.Global_Scope.VerticalAlignment);

   function Get_Vertical_Alignment (Self : Godot.Label3D.Label3D) return Godot.Global_Scope.VerticalAlignment;

   procedure Set_Modulate (Self : Godot.Label3D.Label3D; Modulate : Godot.Color);

   function Get_Modulate (Self : Godot.Label3D.Label3D) return Godot.Color;

   procedure Set_Outline_Modulate (Self : Godot.Label3D.Label3D; Modulate : Godot.Color);

   function Get_Outline_Modulate (Self : Godot.Label3D.Label3D) return Godot.Color;

   procedure Set_Text (Self : Godot.Label3D.Label3D; Text : Godot.GString);

   function Get_Text (Self : Godot.Label3D.Label3D) return Godot.GString;

   procedure Set_Text_Direction (Self : Godot.Label3D.Label3D; Direction_Value : Godot.TextServer.Direction);

   function Get_Text_Direction (Self : Godot.Label3D.Label3D) return Godot.TextServer.Direction;

   procedure Set_Language (Self : Godot.Label3D.Label3D; Language : Godot.GString);

   function Get_Language (Self : Godot.Label3D.Label3D) return Godot.GString;

   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.Label3D.Label3D;
      Parser : Godot.TextServer.StructuredTextParser);

   function Get_Structured_Text_Bidi_Override
     (Self : Godot.Label3D.Label3D) return Godot.TextServer.StructuredTextParser;

   procedure Set_Structured_Text_Bidi_Override_Options (Self : Godot.Label3D.Label3D; Args : Godot.GArray);

   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.Label3D.Label3D) return Godot.GArray;

   procedure Set_Uppercase (Self : Godot.Label3D.Label3D; Enable : Boolean);

   function Is_Uppercase (Self : Godot.Label3D.Label3D) return Boolean;

   procedure Set_Render_Priority (Self : Godot.Label3D.Label3D; Priority : Integer);

   function Get_Render_Priority (Self : Godot.Label3D.Label3D) return Integer;

   procedure Set_Outline_Render_Priority (Self : Godot.Label3D.Label3D; Priority : Integer);

   function Get_Outline_Render_Priority (Self : Godot.Label3D.Label3D) return Integer;

   procedure Set_Font (Self : Godot.Label3D.Label3D; Font_Value : Godot.Font.Font'Class);

   function Get_Font (Self : Godot.Label3D.Label3D) return Godot.Font.Font'Class;

   procedure Set_Font_Size (Self : Godot.Label3D.Label3D; Size : Integer);

   function Get_Font_Size (Self : Godot.Label3D.Label3D) return Integer;

   procedure Set_Outline_Size (Self : Godot.Label3D.Label3D; Outline_Size : Integer);

   function Get_Outline_Size (Self : Godot.Label3D.Label3D) return Integer;

   procedure Set_Line_Spacing (Self : Godot.Label3D.Label3D; Line_Spacing : Float);

   function Get_Line_Spacing (Self : Godot.Label3D.Label3D) return Float;

   procedure Set_Autowrap_Mode (Self : Godot.Label3D.Label3D; Autowrap_Mode : Godot.TextServer.AutowrapMode);

   function Get_Autowrap_Mode (Self : Godot.Label3D.Label3D) return Godot.TextServer.AutowrapMode;

   procedure Set_Autowrap_Trim_Flags
     (Self                : Godot.Label3D.Label3D;
      Autowrap_Trim_Flags : Godot.TextServer.LineBreakFlag);

   function Get_Autowrap_Trim_Flags (Self : Godot.Label3D.Label3D) return Godot.TextServer.LineBreakFlag;

   procedure Set_Justification_Flags
     (Self                : Godot.Label3D.Label3D;
      Justification_Flags : Godot.TextServer.JustificationFlag);

   function Get_Justification_Flags (Self : Godot.Label3D.Label3D) return Godot.TextServer.JustificationFlag;

   procedure Set_Width (Self : Godot.Label3D.Label3D; Width : Float);

   function Get_Width (Self : Godot.Label3D.Label3D) return Float;

   procedure Set_Pixel_Size (Self : Godot.Label3D.Label3D; Pixel_Size : Float);

   function Get_Pixel_Size (Self : Godot.Label3D.Label3D) return Float;

   procedure Set_Offset (Self : Godot.Label3D.Label3D; Offset : Godot.Vector2);

   function Get_Offset (Self : Godot.Label3D.Label3D) return Godot.Vector2;

   procedure Set_Draw_Flag
     (Self    : Godot.Label3D.Label3D;
      Flag    : Godot.Label3D.DrawFlags;
      Enabled : Boolean);

   function Get_Draw_Flag (Self : Godot.Label3D.Label3D; Flag : Godot.Label3D.DrawFlags) return Boolean;

   procedure Set_Billboard_Mode (Self : Godot.Label3D.Label3D; Mode : Godot.BaseMaterial3D.BillboardMode);

   function Get_Billboard_Mode (Self : Godot.Label3D.Label3D) return Godot.BaseMaterial3D.BillboardMode;

   procedure Set_Alpha_Cut_Mode (Self : Godot.Label3D.Label3D; Mode : Godot.Label3D.AlphaCutMode);

   function Get_Alpha_Cut_Mode (Self : Godot.Label3D.Label3D) return Godot.Label3D.AlphaCutMode;

   procedure Set_Alpha_Scissor_Threshold (Self : Godot.Label3D.Label3D; Threshold : Float);

   function Get_Alpha_Scissor_Threshold (Self : Godot.Label3D.Label3D) return Float;

   procedure Set_Alpha_Hash_Scale (Self : Godot.Label3D.Label3D; Threshold : Float);

   function Get_Alpha_Hash_Scale (Self : Godot.Label3D.Label3D) return Float;

   procedure Set_Alpha_Antialiasing (Self : Godot.Label3D.Label3D; Alpha_Aa : Godot.BaseMaterial3D.AlphaAntiAliasing);

   function Get_Alpha_Antialiasing (Self : Godot.Label3D.Label3D) return Godot.BaseMaterial3D.AlphaAntiAliasing;

   procedure Set_Alpha_Antialiasing_Edge (Self : Godot.Label3D.Label3D; Edge : Float);

   function Get_Alpha_Antialiasing_Edge (Self : Godot.Label3D.Label3D) return Float;

   procedure Set_Texture_Filter (Self : Godot.Label3D.Label3D; Mode : Godot.BaseMaterial3D.TextureFilter);

   function Get_Texture_Filter (Self : Godot.Label3D.Label3D) return Godot.BaseMaterial3D.TextureFilter;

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
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "Label3D", Runs_In_Editor, Notification);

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

end Godot.Label3D;
