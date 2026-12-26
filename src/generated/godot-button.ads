--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.BaseButton;
with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
limited with Godot.InputEvent;
limited with Godot.TextServer;
limited with Godot.Texture2D;

package Godot.Button is

   type Button is new Godot.BaseButton.BaseButton with null record;

   --  A new Button, like Button.new () in GDScript.
   function Create return Button'Class;

   procedure Set_Text (Self : Godot.Button.Button; Text : Godot.GString);

   function Get_Text (Self : Godot.Button.Button) return Godot.GString;

   procedure Set_Text_Overrun_Behavior
     (Self             : Godot.Button.Button;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior);

   function Get_Text_Overrun_Behavior (Self : Godot.Button.Button) return Godot.TextServer.OverrunBehavior;

   procedure Set_Autowrap_Mode (Self : Godot.Button.Button; Autowrap_Mode : Godot.TextServer.AutowrapMode);

   function Get_Autowrap_Mode (Self : Godot.Button.Button) return Godot.TextServer.AutowrapMode;

   procedure Set_Autowrap_Trim_Flags
     (Self                : Godot.Button.Button;
      Autowrap_Trim_Flags : Godot.TextServer.LineBreakFlag);

   function Get_Autowrap_Trim_Flags (Self : Godot.Button.Button) return Godot.TextServer.LineBreakFlag;

   procedure Set_Text_Direction (Self : Godot.Button.Button; Direction : Godot.Control.TextDirection);

   function Get_Text_Direction (Self : Godot.Button.Button) return Godot.Control.TextDirection;

   procedure Set_Language (Self : Godot.Button.Button; Language : Godot.GString);

   function Get_Language (Self : Godot.Button.Button) return Godot.GString;

   procedure Set_Button_Icon (Self : Godot.Button.Button; Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Button_Icon (Self : Godot.Button.Button) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Flat (Self : Godot.Button.Button; Enabled : Boolean);

   function Is_Flat (Self : Godot.Button.Button) return Boolean;

   procedure Set_Clip_Text (Self : Godot.Button.Button; Enabled : Boolean);

   function Get_Clip_Text (Self : Godot.Button.Button) return Boolean;

   procedure Set_Text_Alignment (Self : Godot.Button.Button; Alignment : Godot.Global_Scope.HorizontalAlignment);

   function Get_Text_Alignment (Self : Godot.Button.Button) return Godot.Global_Scope.HorizontalAlignment;

   procedure Set_Icon_Alignment (Self : Godot.Button.Button; Icon_Alignment : Godot.Global_Scope.HorizontalAlignment);

   function Get_Icon_Alignment (Self : Godot.Button.Button) return Godot.Global_Scope.HorizontalAlignment;

   procedure Set_Vertical_Icon_Alignment
     (Self                    : Godot.Button.Button;
      Vertical_Icon_Alignment : Godot.Global_Scope.VerticalAlignment);

   function Get_Vertical_Icon_Alignment (Self : Godot.Button.Button) return Godot.Global_Scope.VerticalAlignment;

   procedure Set_Expand_Icon (Self : Godot.Button.Button; Enabled : Boolean);

   function Is_Expand_Icon (Self : Godot.Button.Button) return Boolean;

   --  Make Extended, an Ada type derived from Button, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Button.Button with private;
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

end Godot.Button;
