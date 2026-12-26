--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
with Godot.Texture;
limited with Godot.Image;

package Godot.Texture2D is

   type Texture2D is new Godot.Texture.Texture with null record;

   --  A new Texture2D, like Texture2D.new () in GDScript.
   function Create return Texture2D'Class;

   function Get_Format (Self : Godot.Texture2D.Texture2D) return Godot.Image.Format;

   function Get_Mipmap_Count (Self : Godot.Texture2D.Texture2D) return Integer;

   function Get_Width (Self : Godot.Texture2D.Texture2D) return Integer;

   function Get_Height (Self : Godot.Texture2D.Texture2D) return Integer;

   function Get_Size (Self : Godot.Texture2D.Texture2D) return Godot.Vector2;

   function Has_Alpha (Self : Godot.Texture2D.Texture2D) return Boolean;

   function Has_Mipmaps (Self : Godot.Texture2D.Texture2D) return Boolean;

   procedure Draw
     (Self        : Godot.Texture2D.Texture2D;
      Canvas_Item : Godot.RID;
      Position    : Godot.Vector2;
      Modulate    : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose   : Boolean := False);

   procedure Draw_Rect
     (Self        : Godot.Texture2D.Texture2D;
      Canvas_Item : Godot.RID;
      Rect        : Godot.Rect2;
      Tile        : Boolean;
      Modulate    : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose   : Boolean := False);

   procedure Draw_Rect_Region
     (Self        : Godot.Texture2D.Texture2D;
      Canvas_Item : Godot.RID;
      Rect        : Godot.Rect2;
      Src_Rect    : Godot.Rect2;
      Modulate    : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose   : Boolean := False;
      Clip_Uv     : Boolean := True);

   function Get_Image (Self : Godot.Texture2D.Texture2D) return Godot.Image.Image'Class;

   function Create_Placeholder (Self : Godot.Texture2D.Texture2D) return Godot.Resource.Resource'Class;

   --  Make Extended, an Ada type derived from Texture2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Texture2D.Texture2D with private;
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

end Godot.Texture2D;
