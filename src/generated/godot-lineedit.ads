--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.PopupMenu;
limited with Godot.TextServer;
limited with Godot.Texture2D;

package Godot.LineEdit is

   type LineEdit is new Godot.Control.Control with null record;

   type MenuItems is
     (MENU_CUT,
      MENU_COPY,
      MENU_PASTE,
      MENU_CLEAR,
      MENU_SELECT_ALL,
      MENU_UNDO,
      MENU_REDO,
      MENU_SUBMENU_TEXT_DIR,
      MENU_DIR_INHERITED,
      MENU_DIR_AUTO,
      MENU_DIR_LTR,
      MENU_DIR_RTL,
      MENU_DISPLAY_UCC,
      MENU_SUBMENU_INSERT_UCC,
      MENU_INSERT_LRM,
      MENU_INSERT_RLM,
      MENU_INSERT_LRE,
      MENU_INSERT_RLE,
      MENU_INSERT_LRO,
      MENU_INSERT_RLO,
      MENU_INSERT_PDF,
      MENU_INSERT_ALM,
      MENU_INSERT_LRI,
      MENU_INSERT_RLI,
      MENU_INSERT_FSI,
      MENU_INSERT_PDI,
      MENU_INSERT_ZWJ,
      MENU_INSERT_ZWNJ,
      MENU_INSERT_WJ,
      MENU_INSERT_SHY,
      MENU_EMOJI_AND_SYMBOL,
      MENU_MAX);
   for MenuItems use
     (MENU_CUT => 0,
      MENU_COPY => 1,
      MENU_PASTE => 2,
      MENU_CLEAR => 3,
      MENU_SELECT_ALL => 4,
      MENU_UNDO => 5,
      MENU_REDO => 6,
      MENU_SUBMENU_TEXT_DIR => 7,
      MENU_DIR_INHERITED => 8,
      MENU_DIR_AUTO => 9,
      MENU_DIR_LTR => 10,
      MENU_DIR_RTL => 11,
      MENU_DISPLAY_UCC => 12,
      MENU_SUBMENU_INSERT_UCC => 13,
      MENU_INSERT_LRM => 14,
      MENU_INSERT_RLM => 15,
      MENU_INSERT_LRE => 16,
      MENU_INSERT_RLE => 17,
      MENU_INSERT_LRO => 18,
      MENU_INSERT_RLO => 19,
      MENU_INSERT_PDF => 20,
      MENU_INSERT_ALM => 21,
      MENU_INSERT_LRI => 22,
      MENU_INSERT_RLI => 23,
      MENU_INSERT_FSI => 24,
      MENU_INSERT_PDI => 25,
      MENU_INSERT_ZWJ => 26,
      MENU_INSERT_ZWNJ => 27,
      MENU_INSERT_WJ => 28,
      MENU_INSERT_SHY => 29,
      MENU_EMOJI_AND_SYMBOL => 30,
      MENU_MAX => 31);
   for MenuItems'Size use 64;

   type VirtualKeyboardType is
     (KEYBOARD_TYPE_DEFAULT,
      KEYBOARD_TYPE_MULTILINE,
      KEYBOARD_TYPE_NUMBER,
      KEYBOARD_TYPE_NUMBER_DECIMAL,
      KEYBOARD_TYPE_PHONE,
      KEYBOARD_TYPE_EMAIL_ADDRESS,
      KEYBOARD_TYPE_PASSWORD,
      KEYBOARD_TYPE_URL);
   for VirtualKeyboardType use
     (KEYBOARD_TYPE_DEFAULT => 0,
      KEYBOARD_TYPE_MULTILINE => 1,
      KEYBOARD_TYPE_NUMBER => 2,
      KEYBOARD_TYPE_NUMBER_DECIMAL => 3,
      KEYBOARD_TYPE_PHONE => 4,
      KEYBOARD_TYPE_EMAIL_ADDRESS => 5,
      KEYBOARD_TYPE_PASSWORD => 6,
      KEYBOARD_TYPE_URL => 7);
   for VirtualKeyboardType'Size use 64;

   type ExpandMode is
     (EXPAND_MODE_ORIGINAL_SIZE,
      EXPAND_MODE_FIT_TO_TEXT,
      EXPAND_MODE_FIT_TO_LINE_EDIT);
   for ExpandMode use
     (EXPAND_MODE_ORIGINAL_SIZE => 0,
      EXPAND_MODE_FIT_TO_TEXT => 1,
      EXPAND_MODE_FIT_TO_LINE_EDIT => 2);
   for ExpandMode'Size use 64;

   --  A new LineEdit, like LineEdit.new () in GDScript.
   function Create return LineEdit'Class;

   function Has_Ime_Text (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Cancel_Ime (Self : Godot.LineEdit.LineEdit);

   procedure Apply_Ime (Self : Godot.LineEdit.LineEdit);

   procedure Set_Horizontal_Alignment
     (Self      : Godot.LineEdit.LineEdit;
      Alignment : Godot.Global_Scope.HorizontalAlignment);

   function Get_Horizontal_Alignment (Self : Godot.LineEdit.LineEdit) return Godot.Global_Scope.HorizontalAlignment;

   procedure Edit (Self : Godot.LineEdit.LineEdit; Hide_Focus : Boolean := False);

   procedure Unedit (Self : Godot.LineEdit.LineEdit);

   function Is_Editing (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Keep_Editing_On_Text_Submit (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   function Is_Editing_Kept_On_Text_Submit (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Clear (Self : Godot.LineEdit.LineEdit);

   procedure Select_Value
     (Self : Godot.LineEdit.LineEdit;
      From : Integer := 0;
      To   : Integer := -1);

   procedure Select_All (Self : Godot.LineEdit.LineEdit);

   procedure Deselect (Self : Godot.LineEdit.LineEdit);

   function Has_Undo (Self : Godot.LineEdit.LineEdit) return Boolean;

   function Has_Redo (Self : Godot.LineEdit.LineEdit) return Boolean;

   function Has_Selection (Self : Godot.LineEdit.LineEdit) return Boolean;

   function Get_Selected_Text (Self : Godot.LineEdit.LineEdit) return Godot.GString;

   function Get_Selection_From_Column (Self : Godot.LineEdit.LineEdit) return Integer;

   function Get_Selection_To_Column (Self : Godot.LineEdit.LineEdit) return Integer;

   procedure Set_Text (Self : Godot.LineEdit.LineEdit; Text : Godot.GString);

   function Get_Text (Self : Godot.LineEdit.LineEdit) return Godot.GString;

   function Get_Draw_Control_Chars (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Draw_Control_Chars (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   procedure Set_Text_Direction (Self : Godot.LineEdit.LineEdit; Direction : Godot.Control.TextDirection);

   function Get_Text_Direction (Self : Godot.LineEdit.LineEdit) return Godot.Control.TextDirection;

   procedure Set_Language (Self : Godot.LineEdit.LineEdit; Language : Godot.GString);

   function Get_Language (Self : Godot.LineEdit.LineEdit) return Godot.GString;

   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.LineEdit.LineEdit;
      Parser : Godot.TextServer.StructuredTextParser);

   function Get_Structured_Text_Bidi_Override
     (Self : Godot.LineEdit.LineEdit) return Godot.TextServer.StructuredTextParser;

   procedure Set_Structured_Text_Bidi_Override_Options (Self : Godot.LineEdit.LineEdit; Args : Godot.GArray);

   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.LineEdit.LineEdit) return Godot.GArray;

   procedure Set_Placeholder (Self : Godot.LineEdit.LineEdit; Text : Godot.GString);

   function Get_Placeholder (Self : Godot.LineEdit.LineEdit) return Godot.GString;

   procedure Set_Caret_Column (Self : Godot.LineEdit.LineEdit; Position : Integer);

   function Get_Caret_Column (Self : Godot.LineEdit.LineEdit) return Integer;

   function Get_Next_Composite_Character_Column (Self : Godot.LineEdit.LineEdit; Column : Integer) return Integer;

   function Get_Previous_Composite_Character_Column (Self : Godot.LineEdit.LineEdit; Column : Integer) return Integer;

   function Get_Scroll_Offset (Self : Godot.LineEdit.LineEdit) return Float;

   procedure Set_Expand_To_Text_Length_Enabled (Self : Godot.LineEdit.LineEdit; Enabled : Boolean);

   function Is_Expand_To_Text_Length_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Caret_Blink_Enabled (Self : Godot.LineEdit.LineEdit; Enabled : Boolean);

   function Is_Caret_Blink_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Caret_Mid_Grapheme_Enabled (Self : Godot.LineEdit.LineEdit; Enabled : Boolean);

   function Is_Caret_Mid_Grapheme_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Caret_Force_Displayed (Self : Godot.LineEdit.LineEdit; Enabled : Boolean);

   function Is_Caret_Force_Displayed (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Caret_Blink_Interval (Self : Godot.LineEdit.LineEdit; Interval : Float);

   function Get_Caret_Blink_Interval (Self : Godot.LineEdit.LineEdit) return Float;

   procedure Set_Max_Length (Self : Godot.LineEdit.LineEdit; Chars : Integer);

   function Get_Max_Length (Self : Godot.LineEdit.LineEdit) return Integer;

   procedure Insert_Text_At_Caret (Self : Godot.LineEdit.LineEdit; Text : Godot.GString);

   procedure Delete_Char_At_Caret (Self : Godot.LineEdit.LineEdit);

   procedure Delete_Text
     (Self        : Godot.LineEdit.LineEdit;
      From_Column : Integer;
      To_Column   : Integer);

   procedure Set_Editable (Self : Godot.LineEdit.LineEdit; Enabled : Boolean);

   function Is_Editable (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Secret (Self : Godot.LineEdit.LineEdit; Enabled : Boolean);

   function Is_Secret (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Secret_Character (Self : Godot.LineEdit.LineEdit; Character : Godot.GString);

   function Get_Secret_Character (Self : Godot.LineEdit.LineEdit) return Godot.GString;

   procedure Menu_Option (Self : Godot.LineEdit.LineEdit; Option : Integer);

   function Get_Menu (Self : Godot.LineEdit.LineEdit) return Godot.PopupMenu.PopupMenu'Class;

   function Is_Menu_Visible (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Context_Menu_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   function Is_Context_Menu_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Emoji_Menu_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   function Is_Emoji_Menu_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Backspace_Deletes_Composite_Character_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   function Is_Backspace_Deletes_Composite_Character_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Virtual_Keyboard_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   function Is_Virtual_Keyboard_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Virtual_Keyboard_Show_On_Focus (Self : Godot.LineEdit.LineEdit; Show_On_Focus : Boolean);

   function Get_Virtual_Keyboard_Show_On_Focus (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Virtual_Keyboard_Type
     (Self       : Godot.LineEdit.LineEdit;
      Type_Value : Godot.LineEdit.VirtualKeyboardType);

   function Get_Virtual_Keyboard_Type (Self : Godot.LineEdit.LineEdit) return Godot.LineEdit.VirtualKeyboardType;

   procedure Set_Clear_Button_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   function Is_Clear_Button_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Shortcut_Keys_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   function Is_Shortcut_Keys_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Middle_Mouse_Paste_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   function Is_Middle_Mouse_Paste_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Selecting_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   function Is_Selecting_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Deselect_On_Focus_Loss_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   function Is_Deselect_On_Focus_Loss_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Drag_And_Drop_Selection_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   function Is_Drag_And_Drop_Selection_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Right_Icon (Self : Godot.LineEdit.LineEdit; Icon : Godot.Texture2D.Texture2D'Class);

   function Get_Right_Icon (Self : Godot.LineEdit.LineEdit) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Icon_Expand_Mode (Self : Godot.LineEdit.LineEdit; Mode : Godot.LineEdit.ExpandMode);

   function Get_Icon_Expand_Mode (Self : Godot.LineEdit.LineEdit) return Godot.LineEdit.ExpandMode;

   procedure Set_Right_Icon_Scale (Self : Godot.LineEdit.LineEdit; Scale : Float);

   function Get_Right_Icon_Scale (Self : Godot.LineEdit.LineEdit) return Float;

   procedure Set_Flat (Self : Godot.LineEdit.LineEdit; Enabled : Boolean);

   function Is_Flat (Self : Godot.LineEdit.LineEdit) return Boolean;

   procedure Set_Select_All_On_Focus (Self : Godot.LineEdit.LineEdit; Enabled : Boolean);

   function Is_Select_All_On_Focus (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  Make Extended, an Ada type derived from LineEdit, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.LineEdit.LineEdit with private;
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

end Godot.LineEdit;
