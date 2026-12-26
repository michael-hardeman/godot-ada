--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CanvasLayer;
limited with Godot.InputEvent;

package Godot.ParallaxBackground is

   type ParallaxBackground is new Godot.CanvasLayer.CanvasLayer with null record;

   --  A new ParallaxBackground, like ParallaxBackground.new () in GDScript.
   function Create return ParallaxBackground'Class;

   procedure Set_Scroll_Offset (Self : Godot.ParallaxBackground.ParallaxBackground; Offset : Godot.Vector2);

   function Get_Scroll_Offset (Self : Godot.ParallaxBackground.ParallaxBackground) return Godot.Vector2;

   procedure Set_Scroll_Base_Offset (Self : Godot.ParallaxBackground.ParallaxBackground; Offset : Godot.Vector2);

   function Get_Scroll_Base_Offset (Self : Godot.ParallaxBackground.ParallaxBackground) return Godot.Vector2;

   procedure Set_Scroll_Base_Scale (Self : Godot.ParallaxBackground.ParallaxBackground; Scale : Godot.Vector2);

   function Get_Scroll_Base_Scale (Self : Godot.ParallaxBackground.ParallaxBackground) return Godot.Vector2;

   procedure Set_Limit_Begin (Self : Godot.ParallaxBackground.ParallaxBackground; Offset : Godot.Vector2);

   function Get_Limit_Begin (Self : Godot.ParallaxBackground.ParallaxBackground) return Godot.Vector2;

   procedure Set_Limit_End (Self : Godot.ParallaxBackground.ParallaxBackground; Offset : Godot.Vector2);

   function Get_Limit_End (Self : Godot.ParallaxBackground.ParallaxBackground) return Godot.Vector2;

   procedure Set_Ignore_Camera_Zoom (Self : Godot.ParallaxBackground.ParallaxBackground; Ignore : Boolean);

   function Is_Ignore_Camera_Zoom (Self : Godot.ParallaxBackground.ParallaxBackground) return Boolean;

   --  Make Extended, an Ada type derived from ParallaxBackground, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ParallaxBackground.ParallaxBackground with private;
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

end Godot.ParallaxBackground;
