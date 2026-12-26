--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.LabelSettings;
limited with Godot.TextServer;

package Godot.Label is

   type Label is new Godot.Control.Control with null record;

   --  A new Label, like Label.new () in GDScript.
   function Create return Label'Class;

   procedure Set_Horizontal_Alignment (Self : Godot.Label.Label; Alignment : Godot.Global_Scope.HorizontalAlignment);

   function Get_Horizontal_Alignment (Self : Godot.Label.Label) return Godot.Global_Scope.HorizontalAlignment;

   procedure Set_Vertical_Alignment (Self : Godot.Label.Label; Alignment : Godot.Global_Scope.VerticalAlignment);

   function Get_Vertical_Alignment (Self : Godot.Label.Label) return Godot.Global_Scope.VerticalAlignment;

   procedure Set_Text (Self : Godot.Label.Label; Text : Godot.GString);

   function Get_Text (Self : Godot.Label.Label) return Godot.GString;

   procedure Set_Label_Settings (Self : Godot.Label.Label; Settings : Godot.LabelSettings.LabelSettings'Class);

   function Get_Label_Settings (Self : Godot.Label.Label) return Godot.LabelSettings.LabelSettings'Class;

   procedure Set_Text_Direction (Self : Godot.Label.Label; Direction : Godot.Control.TextDirection);

   function Get_Text_Direction (Self : Godot.Label.Label) return Godot.Control.TextDirection;

   procedure Set_Language (Self : Godot.Label.Label; Language : Godot.GString);

   function Get_Language (Self : Godot.Label.Label) return Godot.GString;

   procedure Set_Paragraph_Separator (Self : Godot.Label.Label; Paragraph_Separator : Godot.GString);

   function Get_Paragraph_Separator (Self : Godot.Label.Label) return Godot.GString;

   procedure Set_Autowrap_Mode (Self : Godot.Label.Label; Autowrap_Mode : Godot.TextServer.AutowrapMode);

   function Get_Autowrap_Mode (Self : Godot.Label.Label) return Godot.TextServer.AutowrapMode;

   procedure Set_Autowrap_Trim_Flags (Self : Godot.Label.Label; Autowrap_Trim_Flags : Godot.TextServer.LineBreakFlag);

   function Get_Autowrap_Trim_Flags (Self : Godot.Label.Label) return Godot.TextServer.LineBreakFlag;

   procedure Set_Justification_Flags
     (Self                : Godot.Label.Label;
      Justification_Flags : Godot.TextServer.JustificationFlag);

   function Get_Justification_Flags (Self : Godot.Label.Label) return Godot.TextServer.JustificationFlag;

   procedure Set_Clip_Text (Self : Godot.Label.Label; Enable : Boolean);

   function Is_Clipping_Text (Self : Godot.Label.Label) return Boolean;

   procedure Set_Tab_Stops (Self : Godot.Label.Label; Tab_Stops : Godot.PackedFloat32Array);

   function Get_Tab_Stops (Self : Godot.Label.Label) return Godot.PackedFloat32Array;

   procedure Set_Text_Overrun_Behavior
     (Self             : Godot.Label.Label;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior);

   function Get_Text_Overrun_Behavior (Self : Godot.Label.Label) return Godot.TextServer.OverrunBehavior;

   procedure Set_Ellipsis_Char (Self : Godot.Label.Label; Char : Godot.GString);

   function Get_Ellipsis_Char (Self : Godot.Label.Label) return Godot.GString;

   procedure Set_Uppercase (Self : Godot.Label.Label; Enable : Boolean);

   function Is_Uppercase (Self : Godot.Label.Label) return Boolean;

   function Get_Line_Height (Self : Godot.Label.Label; Line : Integer := -1) return Integer;

   function Get_Line_Count (Self : Godot.Label.Label) return Integer;

   function Get_Visible_Line_Count (Self : Godot.Label.Label) return Integer;

   function Get_Total_Character_Count (Self : Godot.Label.Label) return Integer;

   procedure Set_Visible_Characters (Self : Godot.Label.Label; Amount : Integer);

   function Get_Visible_Characters (Self : Godot.Label.Label) return Integer;

   function Get_Visible_Characters_Behavior
     (Self : Godot.Label.Label) return Godot.TextServer.VisibleCharactersBehavior;

   procedure Set_Visible_Characters_Behavior
     (Self     : Godot.Label.Label;
      Behavior : Godot.TextServer.VisibleCharactersBehavior);

   procedure Set_Visible_Ratio (Self : Godot.Label.Label; Ratio : Float);

   function Get_Visible_Ratio (Self : Godot.Label.Label) return Float;

   procedure Set_Lines_Skipped (Self : Godot.Label.Label; Lines_Skipped : Integer);

   function Get_Lines_Skipped (Self : Godot.Label.Label) return Integer;

   procedure Set_Max_Lines_Visible (Self : Godot.Label.Label; Lines_Visible : Integer);

   function Get_Max_Lines_Visible (Self : Godot.Label.Label) return Integer;

   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.Label.Label;
      Parser : Godot.TextServer.StructuredTextParser);

   function Get_Structured_Text_Bidi_Override (Self : Godot.Label.Label) return Godot.TextServer.StructuredTextParser;

   procedure Set_Structured_Text_Bidi_Override_Options (Self : Godot.Label.Label; Args : Godot.GArray);

   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.Label.Label) return Godot.GArray;

   procedure Set_Resize_Font_To_Fit (Self : Godot.Label.Label; Enabled : Boolean);

   function Is_Resize_Font_To_Fit_Enabled (Self : Godot.Label.Label) return Boolean;

   procedure Set_Minimum_Font_Size (Self : Godot.Label.Label; Size : Integer);

   function Get_Minimum_Font_Size (Self : Godot.Label.Label) return Integer;

   procedure Set_Maximum_Font_Size (Self : Godot.Label.Label; Size : Integer);

   function Get_Maximum_Font_Size (Self : Godot.Label.Label) return Integer;

   function Get_Rendered_Font_Size (Self : Godot.Label.Label) return Integer;

   function Get_Character_Bounds (Self : Godot.Label.Label; Pos : Integer) return Godot.Rect2;

   --  Make Extended, an Ada type derived from Label, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Label.Label with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Has_Point :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := null;
      Structured_Text_Parser :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := null;
      Get_Maximum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Tooltip :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := null;
      Get_Tooltip_Auto_Translate_Mode_At :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := null;
      Get_Drag_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := null;
      Can_Drop_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := null;
      Drop_Data :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := null;
      Make_Custom_Tooltip :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := null;
      Get_Cursor_Shape :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := null;
      Accessibility_Get_Contextual_Info :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Accessibility_Container_Name :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := null;
      Gui_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Draw :
        access procedure
          (Self : in out Extended) := null;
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

      package Shared is new Godot.Classes (Extended, Name, "Label", Runs_In_Editor, Notification);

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

end Godot.Label;
