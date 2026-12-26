--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SpriteBase3D;
limited with Godot.InputEvent;
limited with Godot.SpriteFrames;

package Godot.AnimatedSprite3D is

   type AnimatedSprite3D is new Godot.SpriteBase3D.SpriteBase3D with null record;

   --  A new AnimatedSprite3D, like AnimatedSprite3D.new () in GDScript.
   function Create return AnimatedSprite3D'Class;

   procedure Set_Sprite_Frames
     (Self          : Godot.AnimatedSprite3D.AnimatedSprite3D;
      Sprite_Frames : Godot.SpriteFrames.SpriteFrames'Class);

   function Get_Sprite_Frames
     (Self : Godot.AnimatedSprite3D.AnimatedSprite3D) return Godot.SpriteFrames.SpriteFrames'Class;

   procedure Set_Animation (Self : Godot.AnimatedSprite3D.AnimatedSprite3D; Name : Godot.StringName);

   function Get_Animation (Self : Godot.AnimatedSprite3D.AnimatedSprite3D) return Godot.StringName;

   procedure Set_Autoplay (Self : Godot.AnimatedSprite3D.AnimatedSprite3D; Name : Godot.GString);

   function Get_Autoplay (Self : Godot.AnimatedSprite3D.AnimatedSprite3D) return Godot.GString;

   function Is_Playing (Self : Godot.AnimatedSprite3D.AnimatedSprite3D) return Boolean;

   procedure Play
     (Self         : Godot.AnimatedSprite3D.AnimatedSprite3D;
      Name         : Godot.StringName := +"";
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False);

   procedure Play_Backwards (Self : Godot.AnimatedSprite3D.AnimatedSprite3D; Name : Godot.StringName := +"");

   procedure Pause (Self : Godot.AnimatedSprite3D.AnimatedSprite3D);

   procedure Stop (Self : Godot.AnimatedSprite3D.AnimatedSprite3D);

   procedure Set_Frame (Self : Godot.AnimatedSprite3D.AnimatedSprite3D; Frame : Integer);

   function Get_Frame (Self : Godot.AnimatedSprite3D.AnimatedSprite3D) return Integer;

   procedure Set_Frame_Progress (Self : Godot.AnimatedSprite3D.AnimatedSprite3D; Progress : Float);

   function Get_Frame_Progress (Self : Godot.AnimatedSprite3D.AnimatedSprite3D) return Float;

   procedure Set_Frame_And_Progress
     (Self     : Godot.AnimatedSprite3D.AnimatedSprite3D;
      Frame    : Integer;
      Progress : Float);

   procedure Set_Speed_Scale (Self : Godot.AnimatedSprite3D.AnimatedSprite3D; Speed_Scale : Float);

   function Get_Speed_Scale (Self : Godot.AnimatedSprite3D.AnimatedSprite3D) return Float;

   function Get_Playing_Speed (Self : Godot.AnimatedSprite3D.AnimatedSprite3D) return Float;

   --  Make Extended, an Ada type derived from AnimatedSprite3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimatedSprite3D.AnimatedSprite3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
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

end Godot.AnimatedSprite3D;
