--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
limited with Godot.InputEvent;

package Godot.Parallax2D is

   type Parallax2D is new Godot.Node2D.Node2D with null record;

   --  A new Parallax2D, like Parallax2D.new () in GDScript.
   function Create return Parallax2D'Class;

   procedure Set_Scroll_Scale (Self : Godot.Parallax2D.Parallax2D; Scale : Godot.Vector2);

   function Get_Scroll_Scale (Self : Godot.Parallax2D.Parallax2D) return Godot.Vector2;

   procedure Set_Repeat_Size (Self : Godot.Parallax2D.Parallax2D; Repeat_Size : Godot.Vector2);

   function Get_Repeat_Size (Self : Godot.Parallax2D.Parallax2D) return Godot.Vector2;

   procedure Set_Repeat_Times (Self : Godot.Parallax2D.Parallax2D; Repeat_Times : Integer);

   function Get_Repeat_Times (Self : Godot.Parallax2D.Parallax2D) return Integer;

   procedure Set_Autoscroll (Self : Godot.Parallax2D.Parallax2D; Autoscroll : Godot.Vector2);

   function Get_Autoscroll (Self : Godot.Parallax2D.Parallax2D) return Godot.Vector2;

   procedure Set_Scroll_Offset (Self : Godot.Parallax2D.Parallax2D; Offset : Godot.Vector2);

   function Get_Scroll_Offset (Self : Godot.Parallax2D.Parallax2D) return Godot.Vector2;

   procedure Set_Screen_Offset (Self : Godot.Parallax2D.Parallax2D; Offset : Godot.Vector2);

   function Get_Screen_Offset (Self : Godot.Parallax2D.Parallax2D) return Godot.Vector2;

   procedure Set_Limit_Begin (Self : Godot.Parallax2D.Parallax2D; Offset : Godot.Vector2);

   function Get_Limit_Begin (Self : Godot.Parallax2D.Parallax2D) return Godot.Vector2;

   procedure Set_Limit_End (Self : Godot.Parallax2D.Parallax2D; Offset : Godot.Vector2);

   function Get_Limit_End (Self : Godot.Parallax2D.Parallax2D) return Godot.Vector2;

   procedure Set_Follow_Viewport (Self : Godot.Parallax2D.Parallax2D; Follow : Boolean);

   function Get_Follow_Viewport (Self : Godot.Parallax2D.Parallax2D) return Boolean;

   procedure Set_Ignore_Camera_Scroll (Self : Godot.Parallax2D.Parallax2D; Ignore : Boolean);

   function Is_Ignore_Camera_Scroll (Self : Godot.Parallax2D.Parallax2D) return Boolean;

   --  Make Extended, an Ada type derived from Parallax2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Parallax2D.Parallax2D with private;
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

end Godot.Parallax2D;
