--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.BaseButton;
with Godot.Control;
with Godot.Node;
with Godot.Object;
limited with Godot.InputEvent;
limited with Godot.TextServer;

package Godot.LinkButton is

   type LinkButton is new Godot.BaseButton.BaseButton with null record;

   type UnderlineMode is
     (UNDERLINE_MODE_ALWAYS,
      UNDERLINE_MODE_ON_HOVER,
      UNDERLINE_MODE_NEVER);
   for UnderlineMode use
     (UNDERLINE_MODE_ALWAYS => 0,
      UNDERLINE_MODE_ON_HOVER => 1,
      UNDERLINE_MODE_NEVER => 2);
   for UnderlineMode'Size use 64;

   --  A new LinkButton, like LinkButton.new () in GDScript.
   function Create return LinkButton'Class;

   procedure Set_Text (Self : Godot.LinkButton.LinkButton; Text : Godot.GString);

   function Get_Text (Self : Godot.LinkButton.LinkButton) return Godot.GString;

   procedure Set_Text_Overrun_Behavior
     (Self             : Godot.LinkButton.LinkButton;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior);

   function Get_Text_Overrun_Behavior (Self : Godot.LinkButton.LinkButton) return Godot.TextServer.OverrunBehavior;

   procedure Set_Ellipsis_Char (Self : Godot.LinkButton.LinkButton; Char : Godot.GString);

   function Get_Ellipsis_Char (Self : Godot.LinkButton.LinkButton) return Godot.GString;

   procedure Set_Text_Direction (Self : Godot.LinkButton.LinkButton; Direction : Godot.Control.TextDirection);

   function Get_Text_Direction (Self : Godot.LinkButton.LinkButton) return Godot.Control.TextDirection;

   procedure Set_Language (Self : Godot.LinkButton.LinkButton; Language : Godot.GString);

   function Get_Language (Self : Godot.LinkButton.LinkButton) return Godot.GString;

   procedure Set_Uri (Self : Godot.LinkButton.LinkButton; Uri : Godot.GString);

   function Get_Uri (Self : Godot.LinkButton.LinkButton) return Godot.GString;

   procedure Set_Underline_Mode (Self : Godot.LinkButton.LinkButton; Underline_Mode : Godot.LinkButton.UnderlineMode);

   function Get_Underline_Mode (Self : Godot.LinkButton.LinkButton) return Godot.LinkButton.UnderlineMode;

   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.LinkButton.LinkButton;
      Parser : Godot.TextServer.StructuredTextParser);

   function Get_Structured_Text_Bidi_Override
     (Self : Godot.LinkButton.LinkButton) return Godot.TextServer.StructuredTextParser;

   procedure Set_Structured_Text_Bidi_Override_Options (Self : Godot.LinkButton.LinkButton; Args : Godot.GArray);

   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.LinkButton.LinkButton) return Godot.GArray;

   --  Make Extended, an Ada type derived from LinkButton, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.LinkButton.LinkButton with private;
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

end Godot.LinkButton;
