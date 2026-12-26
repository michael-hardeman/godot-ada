--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Viewport;
limited with Godot.InputEvent;

package Godot.SubViewport is

   type SubViewport is new Godot.Viewport.Viewport with null record;

   type ClearMode is
     (CLEAR_MODE_ALWAYS,
      CLEAR_MODE_NEVER,
      CLEAR_MODE_ONCE);
   for ClearMode use
     (CLEAR_MODE_ALWAYS => 0,
      CLEAR_MODE_NEVER => 1,
      CLEAR_MODE_ONCE => 2);
   for ClearMode'Size use 64;

   type UpdateMode is
     (UPDATE_DISABLED,
      UPDATE_ONCE,
      UPDATE_WHEN_VISIBLE,
      UPDATE_WHEN_PARENT_VISIBLE,
      UPDATE_ALWAYS);
   for UpdateMode use
     (UPDATE_DISABLED => 0,
      UPDATE_ONCE => 1,
      UPDATE_WHEN_VISIBLE => 2,
      UPDATE_WHEN_PARENT_VISIBLE => 3,
      UPDATE_ALWAYS => 4);
   for UpdateMode'Size use 64;

   --  A new SubViewport, like SubViewport.new () in GDScript.
   function Create return SubViewport'Class;

   procedure Set_Size (Self : Godot.SubViewport.SubViewport; Size : Godot.Vector2i);

   function Get_Size (Self : Godot.SubViewport.SubViewport) return Godot.Vector2i;

   procedure Set_Size_2d_Override (Self : Godot.SubViewport.SubViewport; Size : Godot.Vector2i);

   function Get_Size_2d_Override (Self : Godot.SubViewport.SubViewport) return Godot.Vector2i;

   procedure Set_Size_2d_Override_Stretch (Self : Godot.SubViewport.SubViewport; Enable : Boolean);

   function Is_Size_2d_Override_Stretch_Enabled (Self : Godot.SubViewport.SubViewport) return Boolean;

   procedure Set_View_Count (Self : Godot.SubViewport.SubViewport; View_Count : Integer);

   function Get_View_Count (Self : Godot.SubViewport.SubViewport) return Integer;

   procedure Set_Update_Mode (Self : Godot.SubViewport.SubViewport; Mode : Godot.SubViewport.UpdateMode);

   function Get_Update_Mode (Self : Godot.SubViewport.SubViewport) return Godot.SubViewport.UpdateMode;

   procedure Set_Clear_Mode (Self : Godot.SubViewport.SubViewport; Mode : Godot.SubViewport.ClearMode);

   function Get_Clear_Mode (Self : Godot.SubViewport.SubViewport) return Godot.SubViewport.ClearMode;

   --  Make Extended, an Ada type derived from SubViewport, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SubViewport.SubViewport with private;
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

end Godot.SubViewport;
