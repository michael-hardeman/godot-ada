--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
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

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Label3D;
