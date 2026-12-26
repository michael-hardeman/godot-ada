--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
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

      package Shared is new Godot.Classes (Extended, Name, "TextParagraph", Runs_In_Editor, Notification);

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

end Godot.TextParagraph;
