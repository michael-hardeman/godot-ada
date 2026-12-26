--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GRange;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
limited with Godot.InputEvent;
limited with Godot.LineEdit;

package Godot.SpinBox is

   type SpinBox is new Godot.GRange.GRange with null record;

   --  A new SpinBox, like SpinBox.new () in GDScript.
   function Create return SpinBox'Class;

   procedure Set_Horizontal_Alignment
     (Self      : Godot.SpinBox.SpinBox;
      Alignment : Godot.Global_Scope.HorizontalAlignment);

   function Get_Horizontal_Alignment (Self : Godot.SpinBox.SpinBox) return Godot.Global_Scope.HorizontalAlignment;

   procedure Set_Format (Self : Godot.SpinBox.SpinBox; Format : Godot.GString);

   function Get_Format (Self : Godot.SpinBox.SpinBox) return Godot.GString;

   procedure Set_Plural_Format (Self : Godot.SpinBox.SpinBox; Format : Godot.GString);

   function Get_Plural_Format (Self : Godot.SpinBox.SpinBox) return Godot.GString;

   procedure Set_Format_Auto_Translate_Mode (Self : Godot.SpinBox.SpinBox; Mode : Godot.Node.AutoTranslateMode);

   function Get_Format_Auto_Translate_Mode (Self : Godot.SpinBox.SpinBox) return Godot.Node.AutoTranslateMode;

   procedure Set_Suffix (Self : Godot.SpinBox.SpinBox; Suffix : Godot.GString);

   function Get_Suffix (Self : Godot.SpinBox.SpinBox) return Godot.GString;

   procedure Set_Prefix (Self : Godot.SpinBox.SpinBox; Prefix : Godot.GString);

   function Get_Prefix (Self : Godot.SpinBox.SpinBox) return Godot.GString;

   procedure Set_Editable (Self : Godot.SpinBox.SpinBox; Enabled : Boolean);

   procedure Set_Custom_Arrow_Step (Self : Godot.SpinBox.SpinBox; Arrow_Step : Long_Float);

   function Get_Custom_Arrow_Step (Self : Godot.SpinBox.SpinBox) return Long_Float;

   procedure Set_Custom_Arrow_Round (Self : Godot.SpinBox.SpinBox; Round : Boolean);

   function Is_Custom_Arrow_Rounding (Self : Godot.SpinBox.SpinBox) return Boolean;

   function Is_Editable (Self : Godot.SpinBox.SpinBox) return Boolean;

   procedure Set_Update_On_Text_Changed (Self : Godot.SpinBox.SpinBox; Enabled : Boolean);

   function Get_Update_On_Text_Changed (Self : Godot.SpinBox.SpinBox) return Boolean;

   procedure Set_Select_All_On_Focus (Self : Godot.SpinBox.SpinBox; Enabled : Boolean);

   function Is_Select_All_On_Focus (Self : Godot.SpinBox.SpinBox) return Boolean;

   procedure Apply (Self : Godot.SpinBox.SpinBox);

   function Get_Line_Edit (Self : Godot.SpinBox.SpinBox) return Godot.LineEdit.LineEdit'Class;

   --  Make Extended, an Ada type derived from SpinBox, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SpinBox.SpinBox with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Value_Changed :
        access procedure
          (Self      : in out Extended;
           New_Value : Long_Float) := null;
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

end Godot.SpinBox;
