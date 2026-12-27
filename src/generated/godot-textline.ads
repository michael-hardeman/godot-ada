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

package Godot.TextLine is

   --  Holds a line of text.
   --
   --  Abstraction over TextServer for handling a single line of text.
   type TextLine is new Godot.RefCounted.RefCounted with null record;

   --  A new TextLine, like TextLine.new () in GDScript.
   function Create return TextLine'Class;

   --  Clears text line (removes text and inline objects).
   procedure Clear (Self : Godot.TextLine.TextLine);

   --  Duplicates this TextLine.
   function Duplicate (Self : Godot.TextLine.TextLine) return Godot.TextLine.TextLine'Class;

   --  Text writing direction.
   procedure Set_Direction (Self : Godot.TextLine.TextLine; Direction_Value : Godot.TextServer.Direction);

   --  Text writing direction.
   function Get_Direction (Self : Godot.TextLine.TextLine) return Godot.TextServer.Direction;

   --  Returns the text writing direction inferred by the BiDi algorithm.
   function Get_Inferred_Direction (Self : Godot.TextLine.TextLine) return Godot.TextServer.Direction;

   --  Text orientation.
   procedure Set_Orientation (Self : Godot.TextLine.TextLine; Orientation_Value : Godot.TextServer.Orientation);

   --  Text orientation.
   function Get_Orientation (Self : Godot.TextLine.TextLine) return Godot.TextServer.Orientation;

   --  If set to true text will display invalid characters.
   procedure Set_Preserve_Invalid (Self : Godot.TextLine.TextLine; Enabled : Boolean);

   --  If set to true text will display invalid characters.
   function Get_Preserve_Invalid (Self : Godot.TextLine.TextLine) return Boolean;

   --  If set to true text will display control characters.
   procedure Set_Preserve_Control (Self : Godot.TextLine.TextLine; Enabled : Boolean);

   --  If set to true text will display control characters.
   function Get_Preserve_Control (Self : Godot.TextLine.TextLine) return Boolean;

   --  Overrides BiDi for the structured text.
   --  Override ranges should cover full source text without overlaps. BiDi algorithm will be used on each range
   --  separately.
   procedure Set_Bidi_Override (Self : Godot.TextLine.TextLine; Override : Godot.GArray);

   --  Adds text span and font to draw it.
   function Add_String
     (Self       : Godot.TextLine.TextLine;
      Text       : Godot.GString;
      Font_Value : Godot.Font.Font'Class;
      Font_Size  : Integer;
      Language   : Godot.GString := "";
      Meta       : Godot.Variant := Godot.NIL) return Boolean;

   --  Adds inline object to the text buffer, Key must be unique. In the text, object is represented as Length
   --  object replacement characters.
   function Add_Object
     (Self         : Godot.TextLine.TextLine;
      Key          : Godot.Variant;
      Size         : Godot.Vector2;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Length       : Integer := 1;
      Baseline     : Float := 0.0) return Boolean;

   --  Sets new size and alignment of embedded object.
   function Resize_Object
     (Self         : Godot.TextLine.TextLine;
      Key          : Godot.Variant;
      Size         : Godot.Vector2;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Baseline     : Float := 0.0) return Boolean;

   --  Returns true if an object with Key is embedded in this line.
   function Has_Object (Self : Godot.TextLine.TextLine; Key : Godot.Variant) return Boolean;

   --  Text line width.
   procedure Set_Width (Self : Godot.TextLine.TextLine; Width : Float);

   --  Text line width.
   function Get_Width (Self : Godot.TextLine.TextLine) return Float;

   --  Sets text alignment within the line as if the line was horizontal.
   procedure Set_Horizontal_Alignment
     (Self      : Godot.TextLine.TextLine;
      Alignment : Godot.Global_Scope.HorizontalAlignment);

   --  Sets text alignment within the line as if the line was horizontal.
   function Get_Horizontal_Alignment (Self : Godot.TextLine.TextLine) return Godot.Global_Scope.HorizontalAlignment;

   --  Aligns text to the given tab-stops.
   procedure Tab_Align (Self : Godot.TextLine.TextLine; Tab_Stops : Godot.PackedFloat32Array);

   --  Line alignment rules. For more info see TextServer.
   procedure Set_Flags (Self : Godot.TextLine.TextLine; Flags : Godot.TextServer.JustificationFlag);

   --  Line alignment rules. For more info see TextServer.
   function Get_Flags (Self : Godot.TextLine.TextLine) return Godot.TextServer.JustificationFlag;

   --  The clipping behavior when the text exceeds the text line's set width.
   procedure Set_Text_Overrun_Behavior
     (Self             : Godot.TextLine.TextLine;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior);

   --  The clipping behavior when the text exceeds the text line's set width.
   function Get_Text_Overrun_Behavior (Self : Godot.TextLine.TextLine) return Godot.TextServer.OverrunBehavior;

   --  Ellipsis character used for text clipping.
   procedure Set_Ellipsis_Char (Self : Godot.TextLine.TextLine; Char : Godot.GString);

   --  Ellipsis character used for text clipping.
   function Get_Ellipsis_Char (Self : Godot.TextLine.TextLine) return Godot.GString;

   --  Returns array of inline objects.
   function Get_Objects (Self : Godot.TextLine.TextLine) return Godot.GArray;

   --  Returns bounding rectangle of the inline object.
   function Get_Object_Rect (Self : Godot.TextLine.TextLine; Key : Godot.Variant) return Godot.Rect2;

   --  Returns size of the bounding box of the text.
   function Get_Size (Self : Godot.TextLine.TextLine) return Godot.Vector2;

   --  Returns TextServer buffer RID.
   function Get_Rid (Self : Godot.TextLine.TextLine) return Godot.RID;

   --  Returns the text ascent (number of pixels above the baseline for horizontal layout or to the left of
   --  baseline for vertical).
   function Get_Line_Ascent (Self : Godot.TextLine.TextLine) return Float;

   --  Returns the text descent (number of pixels below the baseline for horizontal layout or to the right of
   --  baseline for vertical).
   function Get_Line_Descent (Self : Godot.TextLine.TextLine) return Float;

   --  Returns width (for horizontal layout) or height (for vertical) of the text.
   function Get_Line_Width (Self : Godot.TextLine.TextLine) return Float;

   --  Returns pixel offset of the underline below the baseline.
   function Get_Line_Underline_Position (Self : Godot.TextLine.TextLine) return Float;

   --  Returns thickness of the underline.
   function Get_Line_Underline_Thickness (Self : Godot.TextLine.TextLine) return Float;

   --  Draw text into a canvas item at a given position, with Color. Pos specifies the top left corner of the
   --  bounding box. If Oversampling is greater than zero, it is used as font oversampling factor, otherwise
   --  viewport oversampling settings are used.
   procedure Draw
     (Self         : Godot.TextLine.TextLine;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Draw text into a canvas item at a given position, with Color. Pos specifies the top left corner of the
   --  bounding box. If Oversampling is greater than zero, it is used as font oversampling factor, otherwise
   --  viewport oversampling settings are used.
   procedure Draw_Outline
     (Self         : Godot.TextLine.TextLine;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Outline_Size : Integer := 1;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Returns caret character offset at the specified pixel offset at the baseline. This function always returns
   --  a valid position.
   function Hit_Test (Self : Godot.TextLine.TextLine; Coords : Float) return Integer;

   --  Make Extended, an Ada type derived from TextLine, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextLine.TextLine with private;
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
        (Extended, Name, "TextLine", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.TextLine;
