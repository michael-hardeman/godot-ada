--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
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

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TreeItem;
