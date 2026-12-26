--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SpriteBase3D;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.Sprite3D is

   type Sprite3D is new Godot.SpriteBase3D.SpriteBase3D with null record;

   --  A new Sprite3D, like Sprite3D.new () in GDScript.
   function Create return Sprite3D'Class;

   procedure Set_Texture (Self : Godot.Sprite3D.Sprite3D; Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Texture (Self : Godot.Sprite3D.Sprite3D) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Region_Enabled (Self : Godot.Sprite3D.Sprite3D; Enabled : Boolean);

   function Is_Region_Enabled (Self : Godot.Sprite3D.Sprite3D) return Boolean;

   procedure Set_Region_Rect (Self : Godot.Sprite3D.Sprite3D; Rect : Godot.Rect2);

   function Get_Region_Rect (Self : Godot.Sprite3D.Sprite3D) return Godot.Rect2;

   procedure Set_Frame (Self : Godot.Sprite3D.Sprite3D; Frame : Integer);

   function Get_Frame (Self : Godot.Sprite3D.Sprite3D) return Integer;

   procedure Set_Frame_Coords (Self : Godot.Sprite3D.Sprite3D; Coords : Godot.Vector2i);

   function Get_Frame_Coords (Self : Godot.Sprite3D.Sprite3D) return Godot.Vector2i;

   procedure Set_Vframes (Self : Godot.Sprite3D.Sprite3D; Vframes : Integer);

   function Get_Vframes (Self : Godot.Sprite3D.Sprite3D) return Integer;

   procedure Set_Hframes (Self : Godot.Sprite3D.Sprite3D; Hframes : Integer);

   function Get_Hframes (Self : Godot.Sprite3D.Sprite3D) return Integer;

   --  Make Extended, an Ada type derived from Sprite3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Sprite3D.Sprite3D with private;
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

end Godot.Sprite3D;
