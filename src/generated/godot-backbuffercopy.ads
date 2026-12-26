--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
limited with Godot.InputEvent;

package Godot.BackBufferCopy is

   type BackBufferCopy is new Godot.Node2D.Node2D with null record;

   type CopyMode is
     (COPY_MODE_DISABLED,
      COPY_MODE_RECT,
      COPY_MODE_VIEWPORT);
   for CopyMode use
     (COPY_MODE_DISABLED => 0,
      COPY_MODE_RECT => 1,
      COPY_MODE_VIEWPORT => 2);
   for CopyMode'Size use 64;

   --  A new BackBufferCopy, like BackBufferCopy.new () in GDScript.
   function Create return BackBufferCopy'Class;

   procedure Set_Rect (Self : Godot.BackBufferCopy.BackBufferCopy; Rect : Godot.Rect2);

   function Get_Rect (Self : Godot.BackBufferCopy.BackBufferCopy) return Godot.Rect2;

   procedure Set_Copy_Mode (Self : Godot.BackBufferCopy.BackBufferCopy; Copy_Mode : Godot.BackBufferCopy.CopyMode);

   function Get_Copy_Mode (Self : Godot.BackBufferCopy.BackBufferCopy) return Godot.BackBufferCopy.CopyMode;

   --  Make Extended, an Ada type derived from BackBufferCopy, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.BackBufferCopy.BackBufferCopy with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.BackBufferCopy;
