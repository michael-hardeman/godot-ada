--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Texture2D;
limited with Godot.Image;

package Godot.AnimatedTexture is

   type AnimatedTexture is new Godot.Texture2D.Texture2D with null record;

   MAX_FRAMES : constant := 256;

   --  A new AnimatedTexture, like AnimatedTexture.new () in GDScript.
   function Create return AnimatedTexture'Class;

   procedure Set_Frames (Self : Godot.AnimatedTexture.AnimatedTexture; Frames : Integer);

   function Get_Frames (Self : Godot.AnimatedTexture.AnimatedTexture) return Integer;

   procedure Set_Current_Frame (Self : Godot.AnimatedTexture.AnimatedTexture; Frame : Integer);

   function Get_Current_Frame (Self : Godot.AnimatedTexture.AnimatedTexture) return Integer;

   procedure Set_Pause (Self : Godot.AnimatedTexture.AnimatedTexture; Pause : Boolean);

   function Get_Pause (Self : Godot.AnimatedTexture.AnimatedTexture) return Boolean;

   procedure Set_One_Shot (Self : Godot.AnimatedTexture.AnimatedTexture; One_Shot : Boolean);

   function Get_One_Shot (Self : Godot.AnimatedTexture.AnimatedTexture) return Boolean;

   procedure Set_Speed_Scale (Self : Godot.AnimatedTexture.AnimatedTexture; Scale : Float);

   function Get_Speed_Scale (Self : Godot.AnimatedTexture.AnimatedTexture) return Float;

   procedure Set_Frame_Texture
     (Self    : Godot.AnimatedTexture.AnimatedTexture;
      Frame   : Integer;
      Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Frame_Texture
     (Self  : Godot.AnimatedTexture.AnimatedTexture;
      Frame : Integer) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Frame_Duration
     (Self     : Godot.AnimatedTexture.AnimatedTexture;
      Frame    : Integer;
      Duration : Float);

   function Get_Frame_Duration (Self : Godot.AnimatedTexture.AnimatedTexture; Frame : Integer) return Float;

   --  Make Extended, an Ada type derived from AnimatedTexture, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimatedTexture.AnimatedTexture with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Image :
        access function
          (Self : in out Extended)
          return Godot.Image.Image'Class := null;
      Get_Format :
        access function
          (Self : in out Extended)
          return Godot.Image.Format := null;
      Get_Mipmap_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Width :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Height :
        access function
          (Self : in out Extended)
          return Integer := null;
      Is_Pixel_Opaque :
        access function
          (Self : in out Extended;
           X    : Integer;
           Y    : Integer)
          return Boolean := null;
      Has_Alpha :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Has_Mipmaps :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Draw :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Pos            : Godot.Vector2;
           Modulate       : Godot.Color;
           Transpose      : Boolean) := null;
      Draw_Rect :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Tile           : Boolean;
           Modulate       : Godot.Color;
           Transpose      : Boolean) := null;
      Draw_Rect_Region :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Src_Rect       : Godot.Rect2;
           Modulate       : Godot.Color;
           Transpose      : Boolean;
           Clip_Uv        : Boolean) := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AnimatedTexture;
