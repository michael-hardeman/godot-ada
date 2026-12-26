--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
limited with Godot.ButtonGroup;
limited with Godot.InputEvent;
limited with Godot.Shortcut;

package Godot.BaseButton is

   type BaseButton is new Godot.Control.Control with null record;

   type DrawMode is
     (DRAW_NORMAL,
      DRAW_PRESSED,
      DRAW_HOVER,
      DRAW_DISABLED,
      DRAW_HOVER_PRESSED);
   for DrawMode use
     (DRAW_NORMAL => 0,
      DRAW_PRESSED => 1,
      DRAW_HOVER => 2,
      DRAW_DISABLED => 3,
      DRAW_HOVER_PRESSED => 4);
   for DrawMode'Size use 64;

   type ActionMode is
     (ACTION_MODE_BUTTON_PRESS,
      ACTION_MODE_BUTTON_RELEASE);
   for ActionMode use
     (ACTION_MODE_BUTTON_PRESS => 0,
      ACTION_MODE_BUTTON_RELEASE => 1);
   for ActionMode'Size use 64;

   --  A new BaseButton, like BaseButton.new () in GDScript.
   function Create return BaseButton'Class;

   procedure Press (Self : Godot.BaseButton.BaseButton);

   procedure Set_Pressed (Self : Godot.BaseButton.BaseButton; Pressed : Boolean);

   procedure Set_Pressed_No_Signal (Self : Godot.BaseButton.BaseButton; Pressed : Boolean);

   function Is_Pressed (Self : Godot.BaseButton.BaseButton) return Boolean;

   function Is_Hovered (Self : Godot.BaseButton.BaseButton) return Boolean;

   procedure Set_Toggle_Mode (Self : Godot.BaseButton.BaseButton; Enabled : Boolean);

   function Is_Toggle_Mode (Self : Godot.BaseButton.BaseButton) return Boolean;

   procedure Set_Shortcut_In_Tooltip (Self : Godot.BaseButton.BaseButton; Enabled : Boolean);

   function Is_Shortcut_In_Tooltip_Enabled (Self : Godot.BaseButton.BaseButton) return Boolean;

   procedure Set_Disabled (Self : Godot.BaseButton.BaseButton; Disabled : Boolean);

   function Is_Disabled (Self : Godot.BaseButton.BaseButton) return Boolean;

   procedure Set_Action_Mode (Self : Godot.BaseButton.BaseButton; Mode : Godot.BaseButton.ActionMode);

   function Get_Action_Mode (Self : Godot.BaseButton.BaseButton) return Godot.BaseButton.ActionMode;

   procedure Set_Button_Mask (Self : Godot.BaseButton.BaseButton; Mask : Godot.Global_Scope.MouseButtonMask);

   function Get_Button_Mask (Self : Godot.BaseButton.BaseButton) return Godot.Global_Scope.MouseButtonMask;

   function Get_Draw_Mode (Self : Godot.BaseButton.BaseButton) return Godot.BaseButton.DrawMode;

   procedure Set_Keep_Pressed_Outside (Self : Godot.BaseButton.BaseButton; Enabled : Boolean);

   function Is_Keep_Pressed_Outside (Self : Godot.BaseButton.BaseButton) return Boolean;

   procedure Set_Shortcut_Feedback (Self : Godot.BaseButton.BaseButton; Enabled : Boolean);

   function Is_Shortcut_Feedback (Self : Godot.BaseButton.BaseButton) return Boolean;

   procedure Set_Shortcut (Self : Godot.BaseButton.BaseButton; Shortcut_Value : Godot.Shortcut.Shortcut'Class);

   function Get_Shortcut (Self : Godot.BaseButton.BaseButton) return Godot.Shortcut.Shortcut'Class;

   procedure Set_Button_Group
     (Self         : Godot.BaseButton.BaseButton;
      Button_Group : Godot.ButtonGroup.ButtonGroup'Class);

   function Get_Button_Group (Self : Godot.BaseButton.BaseButton) return Godot.ButtonGroup.ButtonGroup'Class;

   --  Make Extended, an Ada type derived from BaseButton, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.BaseButton.BaseButton with private;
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

end Godot.BaseButton;
