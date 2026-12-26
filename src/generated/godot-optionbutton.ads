--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Button;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.PopupMenu;
limited with Godot.Texture2D;

package Godot.OptionButton is

   type OptionButton is new Godot.Button.Button with null record;

   --  A new OptionButton, like OptionButton.new () in GDScript.
   function Create return OptionButton'Class;

   procedure Add_Item
     (Self  : Godot.OptionButton.OptionButton;
      Label : Godot.GString;
      Id    : Integer := -1);

   procedure Add_Icon_Item
     (Self    : Godot.OptionButton.OptionButton;
      Texture : Godot.Texture2D.Texture2D'Class;
      Label   : Godot.GString;
      Id      : Integer := -1);

   procedure Set_Item_Text
     (Self : Godot.OptionButton.OptionButton;
      Idx  : Integer;
      Text : Godot.GString);

   procedure Set_Item_Icon
     (Self    : Godot.OptionButton.OptionButton;
      Idx     : Integer;
      Texture : Godot.Texture2D.Texture2D'Class);

   procedure Set_Item_Disabled
     (Self     : Godot.OptionButton.OptionButton;
      Idx      : Integer;
      Disabled : Boolean);

   procedure Set_Item_Id
     (Self : Godot.OptionButton.OptionButton;
      Idx  : Integer;
      Id   : Integer);

   procedure Set_Item_Metadata
     (Self     : Godot.OptionButton.OptionButton;
      Idx      : Integer;
      Metadata : Godot.Variant);

   procedure Set_Item_Tooltip
     (Self    : Godot.OptionButton.OptionButton;
      Idx     : Integer;
      Tooltip : Godot.GString);

   procedure Set_Item_Auto_Translate_Mode
     (Self : Godot.OptionButton.OptionButton;
      Idx  : Integer;
      Mode : Godot.Node.AutoTranslateMode);

   procedure Set_Search_Bar_Enabled (Self : Godot.OptionButton.OptionButton; Enabled : Boolean);

   procedure Set_Search_Bar_Min_Item_Count (Self : Godot.OptionButton.OptionButton; Count : Integer);

   function Get_Search_Bar_Min_Item_Count (Self : Godot.OptionButton.OptionButton) return Integer;

   procedure Set_Search_Bar_Fuzzy_Search_Enabled (Self : Godot.OptionButton.OptionButton; Enabled : Boolean);

   function Is_Search_Bar_Fuzzy_Search_Enabled (Self : Godot.OptionButton.OptionButton) return Boolean;

   procedure Set_Search_Bar_Fuzzy_Search_Max_Misses (Self : Godot.OptionButton.OptionButton; Max_Misses : Integer);

   function Get_Search_Bar_Fuzzy_Search_Max_Misses (Self : Godot.OptionButton.OptionButton) return Integer;

   function Get_Item_Text (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Godot.GString;

   function Get_Item_Icon
     (Self : Godot.OptionButton.OptionButton;
      Idx  : Integer) return Godot.Texture2D.Texture2D'Class;

   function Get_Item_Id (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Integer;

   function Get_Item_Index (Self : Godot.OptionButton.OptionButton; Id : Integer) return Integer;

   function Get_Item_Metadata (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Godot.Variant;

   function Get_Item_Tooltip (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Godot.GString;

   function Get_Item_Auto_Translate_Mode
     (Self : Godot.OptionButton.OptionButton;
      Idx  : Integer) return Godot.Node.AutoTranslateMode;

   function Is_Item_Disabled (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Boolean;

   function Is_Item_Separator (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Boolean;

   function Is_Search_Bar_Enabled (Self : Godot.OptionButton.OptionButton) return Boolean;

   procedure Add_Separator (Self : Godot.OptionButton.OptionButton; Text : Godot.GString := "");

   procedure Clear (Self : Godot.OptionButton.OptionButton);

   procedure Select_Value (Self : Godot.OptionButton.OptionButton; Idx : Integer);

   function Get_Selected (Self : Godot.OptionButton.OptionButton) return Integer;

   function Get_Selected_Id (Self : Godot.OptionButton.OptionButton) return Integer;

   function Get_Selected_Metadata (Self : Godot.OptionButton.OptionButton) return Godot.Variant;

   procedure Remove_Item (Self : Godot.OptionButton.OptionButton; Idx : Integer);

   function Get_Popup (Self : Godot.OptionButton.OptionButton) return Godot.PopupMenu.PopupMenu'Class;

   procedure Show_Popup (Self : Godot.OptionButton.OptionButton);

   procedure Set_Item_Count (Self : Godot.OptionButton.OptionButton; Count : Integer);

   function Get_Item_Count (Self : Godot.OptionButton.OptionButton) return Integer;

   function Has_Selectable_Items (Self : Godot.OptionButton.OptionButton) return Boolean;

   function Get_Selectable_Item (Self : Godot.OptionButton.OptionButton; From_Last : Boolean := False) return Integer;

   procedure Set_Fit_To_Longest_Item (Self : Godot.OptionButton.OptionButton; Fit : Boolean);

   function Is_Fit_To_Longest_Item (Self : Godot.OptionButton.OptionButton) return Boolean;

   procedure Set_Allow_Reselect (Self : Godot.OptionButton.OptionButton; Allow : Boolean);

   function Get_Allow_Reselect (Self : Godot.OptionButton.OptionButton) return Boolean;

   procedure Set_Disable_Shortcuts (Self : Godot.OptionButton.OptionButton; Disabled : Boolean);

   --  Make Extended, an Ada type derived from OptionButton, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OptionButton.OptionButton with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Pressed :
        access procedure
          (Self : in out Extended) := null;
      Toggled :
        access procedure
          (Self       : in out Extended;
           Toggled_On : Boolean) := null;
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

      package Shared is new Godot.Classes (Extended, Name, "OptionButton", Runs_In_Editor, Notification);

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

end Godot.OptionButton;
