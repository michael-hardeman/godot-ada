--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.Sprite2D is

   type Sprite2D is new Godot.Node2D.Node2D with null record;

   --  A new Sprite2D, like Sprite2D.new () in GDScript.
   function Create return Sprite2D'Class;

   procedure Set_Texture (Self : Godot.Sprite2D.Sprite2D; Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Texture (Self : Godot.Sprite2D.Sprite2D) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Centered (Self : Godot.Sprite2D.Sprite2D; Centered : Boolean);

   function Is_Centered (Self : Godot.Sprite2D.Sprite2D) return Boolean;

   procedure Set_Offset (Self : Godot.Sprite2D.Sprite2D; Offset : Godot.Vector2);

   function Get_Offset (Self : Godot.Sprite2D.Sprite2D) return Godot.Vector2;

   procedure Set_Flip_H (Self : Godot.Sprite2D.Sprite2D; Flip_H : Boolean);

   function Is_Flipped_H (Self : Godot.Sprite2D.Sprite2D) return Boolean;

   procedure Set_Flip_V (Self : Godot.Sprite2D.Sprite2D; Flip_V : Boolean);

   function Is_Flipped_V (Self : Godot.Sprite2D.Sprite2D) return Boolean;

   procedure Set_Region_Enabled (Self : Godot.Sprite2D.Sprite2D; Enabled : Boolean);

   function Is_Region_Enabled (Self : Godot.Sprite2D.Sprite2D) return Boolean;

   function Is_Pixel_Opaque (Self : Godot.Sprite2D.Sprite2D; Pos : Godot.Vector2) return Boolean;

   procedure Set_Region_Rect (Self : Godot.Sprite2D.Sprite2D; Rect : Godot.Rect2);

   function Get_Region_Rect (Self : Godot.Sprite2D.Sprite2D) return Godot.Rect2;

   procedure Set_Region_Filter_Clip_Enabled (Self : Godot.Sprite2D.Sprite2D; Enabled : Boolean);

   function Is_Region_Filter_Clip_Enabled (Self : Godot.Sprite2D.Sprite2D) return Boolean;

   procedure Set_Frame (Self : Godot.Sprite2D.Sprite2D; Frame : Integer);

   function Get_Frame (Self : Godot.Sprite2D.Sprite2D) return Integer;

   procedure Set_Frame_Coords (Self : Godot.Sprite2D.Sprite2D; Coords : Godot.Vector2i);

   function Get_Frame_Coords (Self : Godot.Sprite2D.Sprite2D) return Godot.Vector2i;

   procedure Set_Vframes (Self : Godot.Sprite2D.Sprite2D; Vframes : Integer);

   function Get_Vframes (Self : Godot.Sprite2D.Sprite2D) return Integer;

   procedure Set_Hframes (Self : Godot.Sprite2D.Sprite2D; Hframes : Integer);

   function Get_Hframes (Self : Godot.Sprite2D.Sprite2D) return Integer;

   function Get_Rect (Self : Godot.Sprite2D.Sprite2D) return Godot.Rect2;

   --  Make Extended, an Ada type derived from Sprite2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Sprite2D.Sprite2D with private;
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

end Godot.Sprite2D;
