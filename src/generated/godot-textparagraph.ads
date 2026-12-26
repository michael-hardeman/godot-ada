--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.Font;
limited with Godot.TextServer;

package Godot.TextParagraph is

   type TextParagraph is new Godot.RefCounted.RefCounted with null record;

   --  A new TextParagraph, like TextParagraph.new () in GDScript.
   function Create return TextParagraph'Class;

   procedure Clear (Self : Godot.TextParagraph.TextParagraph);

   function Duplicate (Self : Godot.TextParagraph.TextParagraph) return Godot.TextParagraph.TextParagraph'Class;

   procedure Set_Direction (Self : Godot.TextParagraph.TextParagraph; Direction_Value : Godot.TextServer.Direction);

   function Get_Direction (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.Direction;

   function Get_Inferred_Direction (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.Direction;

   procedure Set_Custom_Punctuation (Self : Godot.TextParagraph.TextParagraph; Custom_Punctuation : Godot.GString);

   function Get_Custom_Punctuation (Self : Godot.TextParagraph.TextParagraph) return Godot.GString;

   procedure Set_Orientation
     (Self              : Godot.TextParagraph.TextParagraph;
      Orientation_Value : Godot.TextServer.Orientation);

   function Get_Orientation (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.Orientation;

   procedure Set_Preserve_Invalid (Self : Godot.TextParagraph.TextParagraph; Enabled : Boolean);

   function Get_Preserve_Invalid (Self : Godot.TextParagraph.TextParagraph) return Boolean;

   procedure Set_Preserve_Control (Self : Godot.TextParagraph.TextParagraph; Enabled : Boolean);

   function Get_Preserve_Control (Self : Godot.TextParagraph.TextParagraph) return Boolean;

   procedure Set_Bidi_Override (Self : Godot.TextParagraph.TextParagraph; Override : Godot.GArray);

   function Set_Dropcap
     (Self            : Godot.TextParagraph.TextParagraph;
      Text            : Godot.GString;
      Font_Value      : Godot.Font.Font'Class;
      Font_Size       : Integer;
      Dropcap_Margins : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Language        : Godot.GString := "") return Boolean;

   procedure Clear_Dropcap (Self : Godot.TextParagraph.TextParagraph);

   function Add_String
     (Self       : Godot.TextParagraph.TextParagraph;
      Text       : Godot.GString;
      Font_Value : Godot.Font.Font'Class;
      Font_Size  : Integer;
      Language   : Godot.GString := "";
      Meta       : Godot.Variant := Godot.NIL) return Boolean;

   function Add_Object
     (Self         : Godot.TextParagraph.TextParagraph;
      Key          : Godot.Variant;
      Size         : Godot.Vector2;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Length       : Integer := 1;
      Baseline     : Float := 0.0) return Boolean;

   function Resize_Object
     (Self         : Godot.TextParagraph.TextParagraph;
      Key          : Godot.Variant;
      Size         : Godot.Vector2;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Baseline     : Float := 0.0) return Boolean;

   function Has_Object (Self : Godot.TextParagraph.TextParagraph; Key : Godot.Variant) return Boolean;

   procedure Set_Alignment
     (Self      : Godot.TextParagraph.TextParagraph;
      Alignment : Godot.Global_Scope.HorizontalAlignment);

   function Get_Alignment (Self : Godot.TextParagraph.TextParagraph) return Godot.Global_Scope.HorizontalAlignment;

   procedure Tab_Align (Self : Godot.TextParagraph.TextParagraph; Tab_Stops : Godot.PackedFloat32Array);

   procedure Set_Break_Flags (Self : Godot.TextParagraph.TextParagraph; Flags : Godot.TextServer.LineBreakFlag);

   function Get_Break_Flags (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.LineBreakFlag;

   procedure Set_Justification_Flags
     (Self  : Godot.TextParagraph.TextParagraph;
      Flags : Godot.TextServer.JustificationFlag);

   function Get_Justification_Flags
     (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.JustificationFlag;

   procedure Set_Text_Overrun_Behavior
     (Self             : Godot.TextParagraph.TextParagraph;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior);

   function Get_Text_Overrun_Behavior
     (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.OverrunBehavior;

   procedure Set_Ellipsis_Char (Self : Godot.TextParagraph.TextParagraph; Char : Godot.GString);

   function Get_Ellipsis_Char (Self : Godot.TextParagraph.TextParagraph) return Godot.GString;

   procedure Set_Width (Self : Godot.TextParagraph.TextParagraph; Width : Float);

   function Get_Width (Self : Godot.TextParagraph.TextParagraph) return Float;

   function Get_Non_Wrapped_Size (Self : Godot.TextParagraph.TextParagraph) return Godot.Vector2;

   function Get_Size (Self : Godot.TextParagraph.TextParagraph) return Godot.Vector2;

   function Get_Rid (Self : Godot.TextParagraph.TextParagraph) return Godot.RID;

   function Get_Line_Rid (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Godot.RID;

   function Get_Dropcap_Rid (Self : Godot.TextParagraph.TextParagraph) return Godot.RID;

   function Get_Range (Self : Godot.TextParagraph.TextParagraph) return Godot.Vector2i;

   function Get_Line_Count (Self : Godot.TextParagraph.TextParagraph) return Integer;

   procedure Set_Max_Lines_Visible (Self : Godot.TextParagraph.TextParagraph; Max_Lines_Visible : Integer);

   function Get_Max_Lines_Visible (Self : Godot.TextParagraph.TextParagraph) return Integer;

   procedure Set_Line_Spacing (Self : Godot.TextParagraph.TextParagraph; Line_Spacing : Float);

   function Get_Line_Spacing (Self : Godot.TextParagraph.TextParagraph) return Float;

   function Get_Line_Objects (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Godot.GArray;

   function Get_Line_Object_Rect
     (Self : Godot.TextParagraph.TextParagraph;
      Line : Integer;
      Key  : Godot.Variant) return Godot.Rect2;

   function Get_Line_Size (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Godot.Vector2;

   function Get_Line_Range (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Godot.Vector2i;

   function Get_Line_Ascent (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Float;

   function Get_Line_Descent (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Float;

   function Get_Line_Width (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Float;

   function Get_Line_Underline_Position (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Float;

   function Get_Line_Underline_Thickness (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Float;

   function Get_Dropcap_Size (Self : Godot.TextParagraph.TextParagraph) return Godot.Vector2;

   function Get_Dropcap_Lines (Self : Godot.TextParagraph.TextParagraph) return Integer;

   procedure Draw
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Dc_Color     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   procedure Draw_Outline
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Outline_Size : Integer := 1;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Dc_Color     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   procedure Draw_Line
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Line         : Integer;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   procedure Draw_Line_Outline
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Line         : Integer;
      Outline_Size : Integer := 1;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   procedure Draw_Dropcap
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   procedure Draw_Dropcap_Outline
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Outline_Size : Integer := 1;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   function Hit_Test (Self : Godot.TextParagraph.TextParagraph; Coords : Godot.Vector2) return Integer;

   --  Make Extended, an Ada type derived from TextParagraph, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextParagraph.TextParagraph with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

end Godot.TextParagraph;
