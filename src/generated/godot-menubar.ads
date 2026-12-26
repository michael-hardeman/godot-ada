--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Control;
with Godot.Node;
with Godot.Object;
limited with Godot.InputEvent;
limited with Godot.PopupMenu;

package Godot.MenuBar is

   type MenuBar is new Godot.Control.Control with null record;

   --  A new MenuBar, like MenuBar.new () in GDScript.
   function Create return MenuBar'Class;

   procedure Set_Switch_On_Hover (Self : Godot.MenuBar.MenuBar; Enable : Boolean);

   function Is_Switch_On_Hover (Self : Godot.MenuBar.MenuBar) return Boolean;

   procedure Set_Disable_Shortcuts (Self : Godot.MenuBar.MenuBar; Disabled : Boolean);

   procedure Set_Prefer_Global_Menu (Self : Godot.MenuBar.MenuBar; Enabled : Boolean);

   function Is_Prefer_Global_Menu (Self : Godot.MenuBar.MenuBar) return Boolean;

   function Is_Native_Menu (Self : Godot.MenuBar.MenuBar) return Boolean;

   function Get_Menu_Count (Self : Godot.MenuBar.MenuBar) return Integer;

   procedure Set_Text_Direction (Self : Godot.MenuBar.MenuBar; Direction : Godot.Control.TextDirection);

   function Get_Text_Direction (Self : Godot.MenuBar.MenuBar) return Godot.Control.TextDirection;

   procedure Set_Language (Self : Godot.MenuBar.MenuBar; Language : Godot.GString);

   function Get_Language (Self : Godot.MenuBar.MenuBar) return Godot.GString;

   procedure Set_Flat (Self : Godot.MenuBar.MenuBar; Enabled : Boolean);

   function Is_Flat (Self : Godot.MenuBar.MenuBar) return Boolean;

   procedure Set_Start_Index (Self : Godot.MenuBar.MenuBar; Enabled : Integer);

   function Get_Start_Index (Self : Godot.MenuBar.MenuBar) return Integer;

   procedure Set_Menu_Title
     (Self  : Godot.MenuBar.MenuBar;
      Menu  : Integer;
      Title : Godot.GString);

   function Get_Menu_Title (Self : Godot.MenuBar.MenuBar; Menu : Integer) return Godot.GString;

   procedure Set_Menu_Tooltip
     (Self    : Godot.MenuBar.MenuBar;
      Menu    : Integer;
      Tooltip : Godot.GString);

   function Get_Menu_Tooltip (Self : Godot.MenuBar.MenuBar; Menu : Integer) return Godot.GString;

   procedure Set_Menu_Disabled
     (Self     : Godot.MenuBar.MenuBar;
      Menu     : Integer;
      Disabled : Boolean);

   function Is_Menu_Disabled (Self : Godot.MenuBar.MenuBar; Menu : Integer) return Boolean;

   procedure Set_Menu_Hidden
     (Self   : Godot.MenuBar.MenuBar;
      Menu   : Integer;
      Hidden : Boolean);

   function Is_Menu_Hidden (Self : Godot.MenuBar.MenuBar; Menu : Integer) return Boolean;

   function Get_Menu_Popup (Self : Godot.MenuBar.MenuBar; Menu : Integer) return Godot.PopupMenu.PopupMenu'Class;

   --  Make Extended, an Ada type derived from MenuBar, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MenuBar.MenuBar with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.MenuBar;
