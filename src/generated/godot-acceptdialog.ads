--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Window;
limited with Godot.Button;
limited with Godot.InputEvent;
limited with Godot.Label;
limited with Godot.LineEdit;

package Godot.AcceptDialog is

   type AcceptDialog is new Godot.Window.Window with null record;

   --  A new AcceptDialog, like AcceptDialog.new () in GDScript.
   function Create return AcceptDialog'Class;

   function Get_Ok_Button (Self : Godot.AcceptDialog.AcceptDialog) return Godot.Button.Button'Class;

   function Get_Label (Self : Godot.AcceptDialog.AcceptDialog) return Godot.Label.Label'Class;

   procedure Set_Hide_On_Ok (Self : Godot.AcceptDialog.AcceptDialog; Enabled : Boolean);

   function Get_Hide_On_Ok (Self : Godot.AcceptDialog.AcceptDialog) return Boolean;

   procedure Set_Close_On_Escape (Self : Godot.AcceptDialog.AcceptDialog; Enabled : Boolean);

   function Get_Close_On_Escape (Self : Godot.AcceptDialog.AcceptDialog) return Boolean;

   function Add_Button
     (Self   : Godot.AcceptDialog.AcceptDialog;
      Text   : Godot.GString;
      Right  : Boolean := False;
      Action : Godot.GString := +"") return Godot.Button.Button'Class;

   function Add_Cancel_Button
     (Self : Godot.AcceptDialog.AcceptDialog;
      Name : Godot.GString) return Godot.Button.Button'Class;

   procedure Remove_Button (Self : Godot.AcceptDialog.AcceptDialog; Button_Value : Godot.Button.Button'Class);

   procedure Register_Text_Enter (Self : Godot.AcceptDialog.AcceptDialog; Line_Edit : Godot.LineEdit.LineEdit'Class);

   procedure Set_Text (Self : Godot.AcceptDialog.AcceptDialog; Text : Godot.GString);

   function Get_Text (Self : Godot.AcceptDialog.AcceptDialog) return Godot.GString;

   procedure Set_Autowrap (Self : Godot.AcceptDialog.AcceptDialog; Autowrap : Boolean);

   function Has_Autowrap (Self : Godot.AcceptDialog.AcceptDialog) return Boolean;

   procedure Set_Ok_Button_Text (Self : Godot.AcceptDialog.AcceptDialog; Text : Godot.GString);

   function Get_Ok_Button_Text (Self : Godot.AcceptDialog.AcceptDialog) return Godot.GString;

   --  Make Extended, an Ada type derived from AcceptDialog, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AcceptDialog.AcceptDialog with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AcceptDialog;
