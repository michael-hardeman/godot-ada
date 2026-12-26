--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.StatusIndicator is

   type StatusIndicator is new Godot.Node.Node with null record;

   --  A new StatusIndicator, like StatusIndicator.new () in GDScript.
   function Create return StatusIndicator'Class;

   procedure Set_Tooltip (Self : Godot.StatusIndicator.StatusIndicator; Tooltip : Godot.GString);

   function Get_Tooltip (Self : Godot.StatusIndicator.StatusIndicator) return Godot.GString;

   procedure Set_Icon (Self : Godot.StatusIndicator.StatusIndicator; Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Icon (Self : Godot.StatusIndicator.StatusIndicator) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Visible (Self : Godot.StatusIndicator.StatusIndicator; Visible : Boolean);

   function Is_Visible (Self : Godot.StatusIndicator.StatusIndicator) return Boolean;

   procedure Set_Menu (Self : Godot.StatusIndicator.StatusIndicator; Menu : Godot.NodePath);

   function Get_Menu (Self : Godot.StatusIndicator.StatusIndicator) return Godot.NodePath;

   function Get_Rect (Self : Godot.StatusIndicator.StatusIndicator) return Godot.Rect2;

   --  Make Extended, an Ada type derived from StatusIndicator, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StatusIndicator.StatusIndicator with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.StatusIndicator;
