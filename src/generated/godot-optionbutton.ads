--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Button;
with Godot.Node;
with Godot.Object;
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

   procedure Add_Separator (Self : Godot.OptionButton.OptionButton; Text : Godot.GString := +"");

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
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OptionButton.OptionButton with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.OptionButton;
