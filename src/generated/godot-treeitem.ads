--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
limited with Godot.Control;
limited with Godot.Font;
limited with Godot.Node;
limited with Godot.StyleBox;
limited with Godot.TextServer;
limited with Godot.Texture2D;
limited with Godot.Tree;

package Godot.TreeItem is

   type TreeItem is new Godot.Object.Object with null record;

   type TreeCellMode is
     (CELL_MODE_STRING,
      CELL_MODE_CHECK,
      CELL_MODE_RANGE,
      CELL_MODE_ICON,
      CELL_MODE_CUSTOM);
   for TreeCellMode use
     (CELL_MODE_STRING => 0,
      CELL_MODE_CHECK => 1,
      CELL_MODE_RANGE => 2,
      CELL_MODE_ICON => 3,
      CELL_MODE_CUSTOM => 4);
   for TreeCellMode'Size use 64;

   procedure Set_Cell_Mode
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Mode   : Godot.TreeItem.TreeCellMode);

   function Get_Cell_Mode (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.TreeItem.TreeCellMode;

   procedure Set_Auto_Translate_Mode
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Mode   : Godot.Node.AutoTranslateMode);

   function Get_Auto_Translate_Mode
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.Node.AutoTranslateMode;

   procedure Set_Edit_Multiline
     (Self      : Godot.TreeItem.TreeItem;
      Column    : Integer;
      Multiline : Boolean);

   function Is_Edit_Multiline (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean;

   procedure Set_Checked
     (Self    : Godot.TreeItem.TreeItem;
      Column  : Integer;
      Checked : Boolean);

   procedure Set_Indeterminate
     (Self          : Godot.TreeItem.TreeItem;
      Column        : Integer;
      Indeterminate : Boolean);

   function Is_Checked (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean;

   function Is_Indeterminate (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean;

   procedure Propagate_Check
     (Self        : Godot.TreeItem.TreeItem;
      Column      : Integer;
      Emit_Signal : Boolean := True);

   procedure Set_Text
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Text   : Godot.GString);

   function Get_Text (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.GString;

   procedure Set_Description
     (Self        : Godot.TreeItem.TreeItem;
      Column      : Integer;
      Description : Godot.GString);

   function Get_Description (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.GString;

   procedure Set_Text_Direction
     (Self      : Godot.TreeItem.TreeItem;
      Column    : Integer;
      Direction : Godot.Control.TextDirection);

   function Get_Text_Direction (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Control.TextDirection;

   procedure Set_Autowrap_Mode
     (Self          : Godot.TreeItem.TreeItem;
      Column        : Integer;
      Autowrap_Mode : Godot.TextServer.AutowrapMode);

   function Get_Autowrap_Mode (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.TextServer.AutowrapMode;

   procedure Set_Autowrap_Trim_Flags
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Flags  : Godot.TextServer.LineBreakFlag);

   function Get_Autowrap_Trim_Flags
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.TextServer.LineBreakFlag;

   procedure Set_Text_Overrun_Behavior
     (Self             : Godot.TreeItem.TreeItem;
      Column           : Integer;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior);

   function Get_Text_Overrun_Behavior
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.TextServer.OverrunBehavior;

   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Parser : Godot.TextServer.StructuredTextParser);

   function Get_Structured_Text_Bidi_Override
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.TextServer.StructuredTextParser;

   procedure Set_Structured_Text_Bidi_Override_Options
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Args   : Godot.GArray);

   function Get_Structured_Text_Bidi_Override_Options
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.GArray;

   procedure Set_Language
     (Self     : Godot.TreeItem.TreeItem;
      Column   : Integer;
      Language : Godot.GString);

   function Get_Language (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.GString;

   procedure Set_Suffix
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Text   : Godot.GString);

   function Get_Suffix (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.GString;

   procedure Set_Icon
     (Self    : Godot.TreeItem.TreeItem;
      Column  : Integer;
      Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Icon (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Icon_Overlay
     (Self    : Godot.TreeItem.TreeItem;
      Column  : Integer;
      Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Icon_Overlay
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Icon_Region
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Region : Godot.Rect2);

   function Get_Icon_Region (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Rect2;

   procedure Set_Icon_Max_Width
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Width  : Integer);

   function Get_Icon_Max_Width (Self : Godot.TreeItem.TreeItem; Column : Integer) return Integer;

   procedure Set_Icon_Modulate
     (Self     : Godot.TreeItem.TreeItem;
      Column   : Integer;
      Modulate : Godot.Color);

   function Get_Icon_Modulate (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Color;

   procedure Set_Range
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Value  : Long_Float);

   function Get_Range (Self : Godot.TreeItem.TreeItem; Column : Integer) return Long_Float;

   procedure Set_Range_Config
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Min    : Long_Float;
      Max    : Long_Float;
      Step   : Long_Float;
      Expr   : Boolean := False);

   function Get_Range_Config (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Dictionary;

   procedure Set_Metadata
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Meta   : Godot.Variant);

   function Get_Metadata (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Variant;

   procedure Set_Custom_Draw
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Object_Value : Godot.Object.Object'Class;
      Callback     : Godot.StringName);

   procedure Set_Custom_Draw_Callback
     (Self     : Godot.TreeItem.TreeItem;
      Column   : Integer;
      Callback : Godot.Callable);

   function Get_Custom_Draw_Callback (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Callable;

   procedure Set_Custom_Stylebox
     (Self           : Godot.TreeItem.TreeItem;
      Column         : Integer;
      Stylebox_Value : Godot.StyleBox.StyleBox'Class);

   function Get_Custom_Stylebox
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.StyleBox.StyleBox'Class;

   procedure Set_Collapsed (Self : Godot.TreeItem.TreeItem; Enable : Boolean);

   function Is_Collapsed (Self : Godot.TreeItem.TreeItem) return Boolean;

   procedure Set_Collapsed_Recursive (Self : Godot.TreeItem.TreeItem; Enable : Boolean);

   function Is_Any_Collapsed (Self : Godot.TreeItem.TreeItem; Only_Visible : Boolean := False) return Boolean;

   procedure Set_Visible (Self : Godot.TreeItem.TreeItem; Enable : Boolean);

   function Is_Visible (Self : Godot.TreeItem.TreeItem) return Boolean;

   function Is_Visible_In_Tree (Self : Godot.TreeItem.TreeItem) return Boolean;

   procedure Uncollapse_Tree (Self : Godot.TreeItem.TreeItem);

   procedure Set_Custom_Minimum_Height (Self : Godot.TreeItem.TreeItem; Height : Integer);

   function Get_Custom_Minimum_Height (Self : Godot.TreeItem.TreeItem) return Integer;

   procedure Set_Selectable
     (Self       : Godot.TreeItem.TreeItem;
      Column     : Integer;
      Selectable : Boolean);

   function Is_Selectable (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean;

   function Is_Selected (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean;

   procedure Select_Value
     (Self          : Godot.TreeItem.TreeItem;
      Column        : Integer;
      Set_As_Cursor : Boolean := True);

   procedure Deselect (Self : Godot.TreeItem.TreeItem; Column : Integer);

   procedure Set_Editable
     (Self    : Godot.TreeItem.TreeItem;
      Column  : Integer;
      Enabled : Boolean);

   function Is_Editable (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean;

   procedure Set_Custom_Color
     (Self        : Godot.TreeItem.TreeItem;
      Column      : Integer;
      Color_Value : Godot.Color);

   function Get_Custom_Color (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Color;

   procedure Clear_Custom_Color (Self : Godot.TreeItem.TreeItem; Column : Integer);

   procedure Set_Custom_Font
     (Self       : Godot.TreeItem.TreeItem;
      Column     : Integer;
      Font_Value : Godot.Font.Font'Class);

   function Get_Custom_Font (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Font.Font'Class;

   procedure Set_Custom_Font_Size
     (Self      : Godot.TreeItem.TreeItem;
      Column    : Integer;
      Font_Size : Integer);

   function Get_Custom_Font_Size (Self : Godot.TreeItem.TreeItem; Column : Integer) return Integer;

   procedure Set_Custom_Bg_Color
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Color_Value  : Godot.Color;
      Just_Outline : Boolean := False);

   procedure Clear_Custom_Bg_Color (Self : Godot.TreeItem.TreeItem; Column : Integer);

   function Get_Custom_Bg_Color (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Color;

   procedure Set_Custom_As_Button
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Enable : Boolean);

   function Is_Custom_Set_As_Button (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean;

   procedure Clear_Buttons (Self : Godot.TreeItem.TreeItem);

   procedure Add_Button
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button       : Godot.Texture2D.Texture2D'Class;
      Id           : Integer := -1;
      Disabled     : Boolean := False;
      Tooltip_Text : Godot.GString := "";
      Description  : Godot.GString := "");

   function Get_Button_Count (Self : Godot.TreeItem.TreeItem; Column : Integer) return Integer;

   function Get_Button_Tooltip_Text
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer) return Godot.GString;

   function Get_Button_Id
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer) return Integer;

   function Get_Button_By_Id
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Id     : Integer) return Integer;

   function Get_Button_Color
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Id     : Integer) return Godot.Color;

   function Get_Button
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Button_Tooltip_Text
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer;
      Tooltip      : Godot.GString);

   procedure Set_Button
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer;
      Button       : Godot.Texture2D.Texture2D'Class);

   procedure Erase_Button
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer);

   procedure Set_Button_Description
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer;
      Description  : Godot.GString);

   procedure Set_Button_Disabled
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer;
      Disabled     : Boolean);

   procedure Set_Button_Color
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer;
      Color_Value  : Godot.Color);

   function Is_Button_Disabled
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer) return Boolean;

   procedure Set_Tooltip_Text
     (Self    : Godot.TreeItem.TreeItem;
      Column  : Integer;
      Tooltip : Godot.GString);

   function Get_Tooltip_Text (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.GString;

   procedure Set_Text_Alignment
     (Self           : Godot.TreeItem.TreeItem;
      Column         : Integer;
      Text_Alignment : Godot.Global_Scope.HorizontalAlignment);

   function Get_Text_Alignment
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.Global_Scope.HorizontalAlignment;

   procedure Set_Expand_Right
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Enable : Boolean);

   function Get_Expand_Right (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean;

   procedure Set_Disable_Folding (Self : Godot.TreeItem.TreeItem; Disable : Boolean);

   function Is_Folding_Disabled (Self : Godot.TreeItem.TreeItem) return Boolean;

   procedure Set_Accept_Children (Self : Godot.TreeItem.TreeItem; Allowed : Boolean);

   function Is_Accepting_Children (Self : Godot.TreeItem.TreeItem) return Boolean;

   function Create_Child (Self : Godot.TreeItem.TreeItem; Index : Integer := -1) return Godot.TreeItem.TreeItem'Class;

   procedure Add_Child (Self : Godot.TreeItem.TreeItem; Child : Godot.TreeItem.TreeItem'Class);

   procedure Remove_Child (Self : Godot.TreeItem.TreeItem; Child : Godot.TreeItem.TreeItem'Class);

   function Get_Tree (Self : Godot.TreeItem.TreeItem) return Godot.Tree.Tree'Class;

   function Get_Next (Self : Godot.TreeItem.TreeItem) return Godot.TreeItem.TreeItem'Class;

   function Get_Prev (Self : Godot.TreeItem.TreeItem) return Godot.TreeItem.TreeItem'Class;

   function Get_Parent (Self : Godot.TreeItem.TreeItem) return Godot.TreeItem.TreeItem'Class;

   function Get_First_Child (Self : Godot.TreeItem.TreeItem) return Godot.TreeItem.TreeItem'Class;

   function Get_Next_In_Tree
     (Self : Godot.TreeItem.TreeItem;
      Wrap : Boolean := False) return Godot.TreeItem.TreeItem'Class;

   function Get_Prev_In_Tree
     (Self : Godot.TreeItem.TreeItem;
      Wrap : Boolean := False) return Godot.TreeItem.TreeItem'Class;

   function Get_Next_Visible
     (Self : Godot.TreeItem.TreeItem;
      Wrap : Boolean := False) return Godot.TreeItem.TreeItem'Class;

   function Get_Prev_Visible
     (Self : Godot.TreeItem.TreeItem;
      Wrap : Boolean := False) return Godot.TreeItem.TreeItem'Class;

   function Get_Child (Self : Godot.TreeItem.TreeItem; Index : Integer) return Godot.TreeItem.TreeItem'Class;

   function Get_Child_Count (Self : Godot.TreeItem.TreeItem) return Integer;

   --  Godot types: the result is Array[TreeItem].
   function Get_Children (Self : Godot.TreeItem.TreeItem) return Godot.GArray;

   function Get_Index (Self : Godot.TreeItem.TreeItem) return Integer;

   procedure Move_Before (Self : Godot.TreeItem.TreeItem; Item : Godot.TreeItem.TreeItem'Class);

   procedure Move_After (Self : Godot.TreeItem.TreeItem; Item : Godot.TreeItem.TreeItem'Class);

   procedure Call_Recursive
     (Self      : Godot.TreeItem.TreeItem;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   --  Make Extended, an Ada type derived from TreeItem, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TreeItem.TreeItem with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "TreeItem", Runs_In_Editor, Notification);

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

end Godot.TreeItem;
