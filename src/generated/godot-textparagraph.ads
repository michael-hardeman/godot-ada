--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.Font;
limited with Godot.TextServer;

package Godot.TextParagraph is

   --  Holds a paragraph of text.
   --
   --  Abstraction over TextServer for handling a single paragraph of text.
   type TextParagraph is new Godot.RefCounted.RefCounted with null record;

   --  A new TextParagraph, like TextParagraph.new () in GDScript.
   function Create return TextParagraph'Class;

   --  Clears text paragraph (removes text and inline objects).
   procedure Clear (Self : Godot.TextParagraph.TextParagraph);

   --  Duplicates this TextParagraph.
   function Duplicate (Self : Godot.TextParagraph.TextParagraph) return Godot.TextParagraph.TextParagraph'Class;

   --  Text writing direction.
   procedure Set_Direction (Self : Godot.TextParagraph.TextParagraph; Direction_Value : Godot.TextServer.Direction);

   --  Text writing direction.
   function Get_Direction (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.Direction;

   --  Returns the text writing direction inferred by the BiDi algorithm.
   function Get_Inferred_Direction (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.Direction;

   --  Custom punctuation character list, used for word breaking. If set to empty string, server defaults are
   --  used.
   procedure Set_Custom_Punctuation (Self : Godot.TextParagraph.TextParagraph; Custom_Punctuation : Godot.GString);

   --  Custom punctuation character list, used for word breaking. If set to empty string, server defaults are
   --  used.
   function Get_Custom_Punctuation (Self : Godot.TextParagraph.TextParagraph) return Godot.GString;

   --  Text orientation.
   procedure Set_Orientation
     (Self              : Godot.TextParagraph.TextParagraph;
      Orientation_Value : Godot.TextServer.Orientation);

   --  Text orientation.
   function Get_Orientation (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.Orientation;

   --  If set to true text will display invalid characters.
   procedure Set_Preserve_Invalid (Self : Godot.TextParagraph.TextParagraph; Enabled : Boolean);

   --  If set to true text will display invalid characters.
   function Get_Preserve_Invalid (Self : Godot.TextParagraph.TextParagraph) return Boolean;

   --  If set to true text will display control characters.
   procedure Set_Preserve_Control (Self : Godot.TextParagraph.TextParagraph; Enabled : Boolean);

   --  If set to true text will display control characters.
   function Get_Preserve_Control (Self : Godot.TextParagraph.TextParagraph) return Boolean;

   --  Overrides BiDi for the structured text.
   --  Override ranges should cover full source text without overlaps. BiDi algorithm will be used on each range
   --  separately.
   procedure Set_Bidi_Override (Self : Godot.TextParagraph.TextParagraph; Override : Godot.GArray);

   --  Sets drop cap, overrides previously set drop cap. Drop cap (dropped capital) is a decorative element at
   --  the beginning of a paragraph that is larger than the rest of the text.
   function Set_Dropcap
     (Self            : Godot.TextParagraph.TextParagraph;
      Text            : Godot.GString;
      Font_Value      : Godot.Font.Font'Class;
      Font_Size       : Integer;
      Dropcap_Margins : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Language        : Godot.GString := "") return Boolean;

   --  Removes dropcap.
   procedure Clear_Dropcap (Self : Godot.TextParagraph.TextParagraph);

   --  Adds text span and font to draw it.
   function Add_String
     (Self       : Godot.TextParagraph.TextParagraph;
      Text       : Godot.GString;
      Font_Value : Godot.Font.Font'Class;
      Font_Size  : Integer;
      Language   : Godot.GString := "";
      Meta       : Godot.Variant := Godot.NIL) return Boolean;

   --  Adds inline object to the text buffer, Key must be unique. In the text, object is represented as Length
   --  object replacement characters.
   function Add_Object
     (Self         : Godot.TextParagraph.TextParagraph;
      Key          : Godot.Variant;
      Size         : Godot.Vector2;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Length       : Integer := 1;
      Baseline     : Float := 0.0) return Boolean;

   --  Sets new size and alignment of embedded object.
   function Resize_Object
     (Self         : Godot.TextParagraph.TextParagraph;
      Key          : Godot.Variant;
      Size         : Godot.Vector2;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Baseline     : Float := 0.0) return Boolean;

   --  Returns true if an object with Key is embedded in this shaped text buffer.
   function Has_Object (Self : Godot.TextParagraph.TextParagraph; Key : Godot.Variant) return Boolean;

   --  Paragraph horizontal alignment.
   procedure Set_Alignment
     (Self      : Godot.TextParagraph.TextParagraph;
      Alignment : Godot.Global_Scope.HorizontalAlignment);

   --  Paragraph horizontal alignment.
   function Get_Alignment (Self : Godot.TextParagraph.TextParagraph) return Godot.Global_Scope.HorizontalAlignment;

   --  Aligns paragraph to the given tab-stops.
   procedure Tab_Align (Self : Godot.TextParagraph.TextParagraph; Tab_Stops : Godot.PackedFloat32Array);

   --  Line breaking rules. For more info see TextServer.
   procedure Set_Break_Flags (Self : Godot.TextParagraph.TextParagraph; Flags : Godot.TextServer.LineBreakFlag);

   --  Line breaking rules. For more info see TextServer.
   function Get_Break_Flags (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.LineBreakFlag;

   --  Line fill alignment rules.
   procedure Set_Justification_Flags
     (Self  : Godot.TextParagraph.TextParagraph;
      Flags : Godot.TextServer.JustificationFlag);

   --  Line fill alignment rules.
   function Get_Justification_Flags
     (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.JustificationFlag;

   --  The clipping behavior when the text exceeds the paragraph's set width.
   procedure Set_Text_Overrun_Behavior
     (Self             : Godot.TextParagraph.TextParagraph;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior);

   --  The clipping behavior when the text exceeds the paragraph's set width.
   function Get_Text_Overrun_Behavior
     (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.OverrunBehavior;

   --  Ellipsis character used for text clipping.
   procedure Set_Ellipsis_Char (Self : Godot.TextParagraph.TextParagraph; Char : Godot.GString);

   --  Ellipsis character used for text clipping.
   function Get_Ellipsis_Char (Self : Godot.TextParagraph.TextParagraph) return Godot.GString;

   --  Paragraph width.
   procedure Set_Width (Self : Godot.TextParagraph.TextParagraph; Width : Float);

   --  Paragraph width.
   function Get_Width (Self : Godot.TextParagraph.TextParagraph) return Float;

   --  Returns the size of the bounding box of the paragraph, without line breaks.
   function Get_Non_Wrapped_Size (Self : Godot.TextParagraph.TextParagraph) return Godot.Vector2;

   --  Returns the size of the bounding box of the paragraph.
   function Get_Size (Self : Godot.TextParagraph.TextParagraph) return Godot.Vector2;

   --  Returns TextServer full string buffer RID.
   function Get_Rid (Self : Godot.TextParagraph.TextParagraph) return Godot.RID;

   --  Returns TextServer line buffer RID.
   function Get_Line_Rid (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Godot.RID;

   --  Returns drop cap text buffer RID.
   function Get_Dropcap_Rid (Self : Godot.TextParagraph.TextParagraph) return Godot.RID;

   --  Returns the character range of the paragraph.
   function Get_Range (Self : Godot.TextParagraph.TextParagraph) return Godot.Vector2i;

   --  Returns number of lines in the paragraph.
   function Get_Line_Count (Self : Godot.TextParagraph.TextParagraph) return Integer;

   --  Limits the lines of text shown.
   procedure Set_Max_Lines_Visible (Self : Godot.TextParagraph.TextParagraph; Max_Lines_Visible : Integer);

   --  Limits the lines of text shown.
   function Get_Max_Lines_Visible (Self : Godot.TextParagraph.TextParagraph) return Integer;

   --  Additional vertical spacing between lines (in pixels), spacing is added to line descent. This value can be
   --  negative.
   procedure Set_Line_Spacing (Self : Godot.TextParagraph.TextParagraph; Line_Spacing : Float);

   --  Additional vertical spacing between lines (in pixels), spacing is added to line descent. This value can be
   --  negative.
   function Get_Line_Spacing (Self : Godot.TextParagraph.TextParagraph) return Float;

   --  Returns array of inline objects in the line.
   function Get_Line_Objects (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Godot.GArray;

   --  Returns bounding rectangle of the inline object.
   function Get_Line_Object_Rect
     (Self : Godot.TextParagraph.TextParagraph;
      Line : Integer;
      Key  : Godot.Variant) return Godot.Rect2;

   --  Returns size of the bounding box of the line of text. Returned size is rounded up.
   function Get_Line_Size (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Godot.Vector2;

   --  Returns character range of the line.
   function Get_Line_Range (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Godot.Vector2i;

   --  Returns the text line ascent (number of pixels above the baseline for horizontal layout or to the left of
   --  baseline for vertical).
   function Get_Line_Ascent (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Float;

   --  Returns the text line descent (number of pixels below the baseline for horizontal layout or to the right
   --  of baseline for vertical).
   function Get_Line_Descent (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Float;

   --  Returns width (for horizontal layout) or height (for vertical) of the line of text.
   function Get_Line_Width (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Float;

   --  Returns pixel offset of the underline below the baseline.
   function Get_Line_Underline_Position (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Float;

   --  Returns thickness of the underline.
   function Get_Line_Underline_Thickness (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Float;

   --  Returns drop cap bounding box size.
   function Get_Dropcap_Size (Self : Godot.TextParagraph.TextParagraph) return Godot.Vector2;

   --  Returns number of lines used by dropcap.
   function Get_Dropcap_Lines (Self : Godot.TextParagraph.TextParagraph) return Integer;

   --  Draw all lines of the text and drop cap into a canvas item at a given position, with Color. Pos specifies
   --  the top left corner of the bounding box. If Oversampling is greater than zero, it is used as font
   --  oversampling factor, otherwise viewport oversampling settings are used.
   procedure Draw
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Dc_Color     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Draw outlines of all lines of the text and drop cap into a canvas item at a given position, with Color.
   --  Pos specifies the top left corner of the bounding box. If Oversampling is greater than zero, it is used as
   --  font oversampling factor, otherwise viewport oversampling settings are used.
   procedure Draw_Outline
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Outline_Size : Integer := 1;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Dc_Color     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Draw single line of text into a canvas item at a given position, with Color. Pos specifies the top left
   --  corner of the bounding box. If Oversampling is greater than zero, it is used as font oversampling factor,
   --  otherwise viewport oversampling settings are used.
   procedure Draw_Line
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Line         : Integer;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Draw outline of the single line of text into a canvas item at a given position, with Color. Pos specifies
   --  the top left corner of the bounding box. If Oversampling is greater than zero, it is used as font
   --  oversampling factor, otherwise viewport oversampling settings are used.
   procedure Draw_Line_Outline
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Line         : Integer;
      Outline_Size : Integer := 1;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Draw drop cap into a canvas item at a given position, with Color. Pos specifies the top left corner of the
   --  bounding box. If Oversampling is greater than zero, it is used as font oversampling factor, otherwise
   --  viewport oversampling settings are used.
   procedure Draw_Dropcap
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Draw drop cap outline into a canvas item at a given position, with Color. Pos specifies the top left
   --  corner of the bounding box. If Oversampling is greater than zero, it is used as font oversampling factor,
   --  otherwise viewport oversampling settings are used.
   procedure Draw_Dropcap_Outline
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Outline_Size : Integer := 1;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Returns caret character offset at the specified coordinates. This function always returns a valid
   --  position.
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
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "TextParagraph", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.TextParagraph;
