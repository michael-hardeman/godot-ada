--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Texture2D;
limited with Godot.CanvasItem;
limited with Godot.Image;

package Godot.CanvasTexture is

   type CanvasTexture is new Godot.Texture2D.Texture2D with null record;

   --  A new CanvasTexture, like CanvasTexture.new () in GDScript.
   function Create return CanvasTexture'Class;

   procedure Set_Diffuse_Texture
     (Self    : Godot.CanvasTexture.CanvasTexture;
      Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Diffuse_Texture (Self : Godot.CanvasTexture.CanvasTexture) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Normal_Texture (Self : Godot.CanvasTexture.CanvasTexture; Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Normal_Texture (Self : Godot.CanvasTexture.CanvasTexture) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Specular_Texture
     (Self    : Godot.CanvasTexture.CanvasTexture;
      Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Specular_Texture (Self : Godot.CanvasTexture.CanvasTexture) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Specular_Color (Self : Godot.CanvasTexture.CanvasTexture; Color_Value : Godot.Color);

   function Get_Specular_Color (Self : Godot.CanvasTexture.CanvasTexture) return Godot.Color;

   procedure Set_Specular_Shininess (Self : Godot.CanvasTexture.CanvasTexture; Shininess : Float);

   function Get_Specular_Shininess (Self : Godot.CanvasTexture.CanvasTexture) return Float;

   procedure Set_Texture_Filter (Self : Godot.CanvasTexture.CanvasTexture; Filter : Godot.CanvasItem.TextureFilter);

   function Get_Texture_Filter (Self : Godot.CanvasTexture.CanvasTexture) return Godot.CanvasItem.TextureFilter;

   procedure Set_Texture_Repeat (Self : Godot.CanvasTexture.CanvasTexture; Repeat : Godot.CanvasItem.TextureRepeat);

   function Get_Texture_Repeat (Self : Godot.CanvasTexture.CanvasTexture) return Godot.CanvasItem.TextureRepeat;

   --  Make Extended, an Ada type derived from CanvasTexture, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CanvasTexture.CanvasTexture with private;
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

end Godot.CanvasTexture;
