--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Popup;
with Godot.Signals;
limited with Godot.Control;
limited with Godot.InputEvent;
limited with Godot.NativeMenu;
limited with Godot.Shortcut;
limited with Godot.Texture2D;

package Godot.PopupMenu is

   type PopupMenu is new Godot.Popup.Popup with null record;

   --  A new PopupMenu, like PopupMenu.new () in GDScript.
   function Create return PopupMenu'Class;

   function Activate_Item_By_Event
     (Self            : Godot.PopupMenu.PopupMenu;
      Event           : Godot.InputEvent.InputEvent'Class;
      For_Global_Only : Boolean := False) return Boolean;

   procedure Set_Prefer_Native_Menu (Self : Godot.PopupMenu.PopupMenu; Enabled : Boolean);

   function Is_Prefer_Native_Menu (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   function Is_Native_Menu (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   procedure Add_Item
     (Self  : Godot.PopupMenu.PopupMenu;
      Label : Godot.GString;
      Id    : Integer := -1;
      Accel : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE);

   procedure Add_Icon_Item
     (Self    : Godot.PopupMenu.PopupMenu;
      Texture : Godot.Texture2D.Texture2D'Class;
      Label   : Godot.GString;
      Id      : Integer := -1;
      Accel   : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE);

   procedure Add_Check_Item
     (Self  : Godot.PopupMenu.PopupMenu;
      Label : Godot.GString;
      Id    : Integer := -1;
      Accel : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE);

   procedure Add_Icon_Check_Item
     (Self    : Godot.PopupMenu.PopupMenu;
      Texture : Godot.Texture2D.Texture2D'Class;
      Label   : Godot.GString;
      Id      : Integer := -1;
      Accel   : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE);

   procedure Add_Radio_Check_Item
     (Self  : Godot.PopupMenu.PopupMenu;
      Label : Godot.GString;
      Id    : Integer := -1;
      Accel : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE);

   procedure Add_Icon_Radio_Check_Item
     (Self    : Godot.PopupMenu.PopupMenu;
      Texture : Godot.Texture2D.Texture2D'Class;
      Label   : Godot.GString;
      Id      : Integer := -1;
      Accel   : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE);

   procedure Add_Multistate_Item
     (Self          : Godot.PopupMenu.PopupMenu;
      Label         : Godot.GString;
      Max_States    : Integer;
      Default_State : Integer := 0;
      Id            : Integer := -1;
      Accel         : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE);

   procedure Add_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False;
      Allow_Echo     : Boolean := False);

   procedure Add_Icon_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Texture        : Godot.Texture2D.Texture2D'Class;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False;
      Allow_Echo     : Boolean := False);

   procedure Add_Check_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False);

   procedure Add_Icon_Check_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Texture        : Godot.Texture2D.Texture2D'Class;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False);

   procedure Add_Radio_Check_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False);

   procedure Add_Icon_Radio_Check_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Texture        : Godot.Texture2D.Texture2D'Class;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False);

   procedure Add_Submenu_Item
     (Self    : Godot.PopupMenu.PopupMenu;
      Label   : Godot.GString;
      Submenu : Godot.GString;
      Id      : Integer := -1);

   procedure Add_Submenu_Node_Item
     (Self    : Godot.PopupMenu.PopupMenu;
      Label   : Godot.GString;
      Submenu : Godot.PopupMenu.PopupMenu'Class;
      Id      : Integer := -1);

   procedure Set_Item_Text
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Text  : Godot.GString);

   procedure Set_Item_Text_Direction
     (Self      : Godot.PopupMenu.PopupMenu;
      Index     : Integer;
      Direction : Godot.Control.TextDirection);

   procedure Set_Item_Language
     (Self     : Godot.PopupMenu.PopupMenu;
      Index    : Integer;
      Language : Godot.GString);

   procedure Set_Item_Auto_Translate_Mode
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Mode  : Godot.Node.AutoTranslateMode);

   procedure Set_Item_Icon
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Icon  : Godot.Texture2D.Texture2D'Class);

   procedure Set_Item_Icon_Max_Width
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Width : Integer);

   procedure Set_Item_Icon_Modulate
     (Self     : Godot.PopupMenu.PopupMenu;
      Index    : Integer;
      Modulate : Godot.Color);

   procedure Set_Item_Checked
     (Self    : Godot.PopupMenu.PopupMenu;
      Index   : Integer;
      Checked : Boolean);

   procedure Set_Item_Indeterminate
     (Self          : Godot.PopupMenu.PopupMenu;
      Index         : Integer;
      Indeterminate : Boolean);

   procedure Set_Item_Id
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Id    : Integer);

   procedure Set_Item_Accelerator
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Accel : Godot.Global_Scope.Key);

   procedure Set_Item_Metadata
     (Self     : Godot.PopupMenu.PopupMenu;
      Index    : Integer;
      Metadata : Godot.Variant);

   procedure Set_Item_Disabled
     (Self     : Godot.PopupMenu.PopupMenu;
      Index    : Integer;
      Disabled : Boolean);

   procedure Set_Item_Submenu
     (Self    : Godot.PopupMenu.PopupMenu;
      Index   : Integer;
      Submenu : Godot.GString);

   procedure Set_Item_Submenu_Node
     (Self    : Godot.PopupMenu.PopupMenu;
      Index   : Integer;
      Submenu : Godot.PopupMenu.PopupMenu'Class);

   procedure Set_Item_As_Separator
     (Self   : Godot.PopupMenu.PopupMenu;
      Index  : Integer;
      Enable : Boolean);

   procedure Set_Item_As_Checkable
     (Self   : Godot.PopupMenu.PopupMenu;
      Index  : Integer;
      Enable : Boolean);

   procedure Set_Item_As_Radio_Checkable
     (Self   : Godot.PopupMenu.PopupMenu;
      Index  : Integer;
      Enable : Boolean);

   procedure Set_Item_Tooltip
     (Self    : Godot.PopupMenu.PopupMenu;
      Index   : Integer;
      Tooltip : Godot.GString);

   procedure Set_Item_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Index          : Integer;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Global         : Boolean := False);

   procedure Set_Item_Indent
     (Self   : Godot.PopupMenu.PopupMenu;
      Index  : Integer;
      Indent : Integer);

   procedure Set_Item_Multistate
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      State : Integer);

   procedure Set_Item_Multistate_Max
     (Self       : Godot.PopupMenu.PopupMenu;
      Index      : Integer;
      Max_States : Integer);

   procedure Set_Item_Shortcut_Disabled
     (Self     : Godot.PopupMenu.PopupMenu;
      Index    : Integer;
      Disabled : Boolean);

   procedure Set_Item_Index
     (Self         : Godot.PopupMenu.PopupMenu;
      Index        : Integer;
      Target_Index : Integer);

   procedure Toggle_Item_Checked (Self : Godot.PopupMenu.PopupMenu; Index : Integer);

   procedure Toggle_Item_Multistate (Self : Godot.PopupMenu.PopupMenu; Index : Integer);

   function Get_Item_Text (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.GString;

   function Get_Item_Text_Direction
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer) return Godot.Control.TextDirection;

   function Get_Item_Language (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.GString;

   function Get_Item_Auto_Translate_Mode
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer) return Godot.Node.AutoTranslateMode;

   function Get_Item_Icon (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.Texture2D.Texture2D'Class;

   function Get_Item_Icon_Max_Width (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Integer;

   function Get_Item_Icon_Modulate (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.Color;

   function Is_Item_Checked (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean;

   function Is_Item_Indeterminate (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean;

   function Get_Item_Id (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Integer;

   function Get_Item_Index (Self : Godot.PopupMenu.PopupMenu; Id : Integer) return Integer;

   function Get_Item_Accelerator (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.Global_Scope.Key;

   function Get_Item_Metadata (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.Variant;

   function Is_Item_Disabled (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean;

   function Get_Item_Submenu (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.GString;

   function Get_Item_Submenu_Node
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer) return Godot.PopupMenu.PopupMenu'Class;

   function Is_Item_Separator (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean;

   function Is_Item_Checkable (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean;

   function Is_Item_Radio_Checkable (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean;

   function Is_Item_Shortcut_Disabled (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean;

   function Get_Item_Tooltip (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.GString;

   function Get_Item_Shortcut
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer) return Godot.Shortcut.Shortcut'Class;

   function Get_Item_Indent (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Integer;

   function Get_Item_Multistate_Max (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Integer;

   function Get_Item_Multistate (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Integer;

   procedure Set_Focused_Item (Self : Godot.PopupMenu.PopupMenu; Index : Integer);

   function Get_Focused_Item (Self : Godot.PopupMenu.PopupMenu) return Integer;

   procedure Set_Item_Count (Self : Godot.PopupMenu.PopupMenu; Count : Integer);

   function Get_Item_Count (Self : Godot.PopupMenu.PopupMenu) return Integer;

   procedure Scroll_To_Item (Self : Godot.PopupMenu.PopupMenu; Index : Integer);

   procedure Remove_Item (Self : Godot.PopupMenu.PopupMenu; Index : Integer);

   procedure Add_Separator
     (Self  : Godot.PopupMenu.PopupMenu;
      Label : Godot.GString := "";
      Id    : Integer := -1);

   procedure Clear (Self : Godot.PopupMenu.PopupMenu; Free_Submenus : Boolean := False);

   procedure Set_Hide_On_Item_Selection (Self : Godot.PopupMenu.PopupMenu; Enable : Boolean);

   function Is_Hide_On_Item_Selection (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   procedure Set_Hide_On_Checkable_Item_Selection (Self : Godot.PopupMenu.PopupMenu; Enable : Boolean);

   function Is_Hide_On_Checkable_Item_Selection (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   procedure Set_Hide_On_State_Item_Selection (Self : Godot.PopupMenu.PopupMenu; Enable : Boolean);

   function Is_Hide_On_State_Item_Selection (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   procedure Set_Submenu_Popup_Delay (Self : Godot.PopupMenu.PopupMenu; Seconds : Float);

   function Get_Submenu_Popup_Delay (Self : Godot.PopupMenu.PopupMenu) return Float;

   procedure Set_Allow_Search (Self : Godot.PopupMenu.PopupMenu; Allow : Boolean);

   function Get_Allow_Search (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   function Is_System_Menu (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   procedure Set_System_Menu (Self : Godot.PopupMenu.PopupMenu; System_Menu_Id : Godot.NativeMenu.SystemMenus);

   function Get_System_Menu (Self : Godot.PopupMenu.PopupMenu) return Godot.NativeMenu.SystemMenus;

   procedure Set_Search_Bar_Enabled (Self : Godot.PopupMenu.PopupMenu; Enabled : Boolean);

   function Is_Search_Bar_Enabled (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   procedure Set_Search_Bar_Min_Item_Count (Self : Godot.PopupMenu.PopupMenu; Count : Integer);

   function Get_Search_Bar_Min_Item_Count (Self : Godot.PopupMenu.PopupMenu) return Integer;

   procedure Set_Search_Bar_Fuzzy_Search_Enabled (Self : Godot.PopupMenu.PopupMenu; Enabled : Boolean);

   function Is_Search_Bar_Fuzzy_Search_Enabled (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   procedure Set_Search_Bar_Fuzzy_Search_Max_Misses (Self : Godot.PopupMenu.PopupMenu; Max_Misses : Integer);

   function Get_Search_Bar_Fuzzy_Search_Max_Misses (Self : Godot.PopupMenu.PopupMenu) return Integer;

   procedure Set_Shrink_Height (Self : Godot.PopupMenu.PopupMenu; Shrink : Boolean);

   function Get_Shrink_Height (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   procedure Set_Shrink_Width (Self : Godot.PopupMenu.PopupMenu; Shrink : Boolean);

   function Get_Shrink_Width (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   --  Make Extended, an Ada type derived from PopupMenu, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PopupMenu.PopupMenu with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Contents_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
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

      package Shared is new Godot.Classes (Extended, Name, "PopupMenu", Runs_In_Editor, Notification);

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

end Godot.PopupMenu;
