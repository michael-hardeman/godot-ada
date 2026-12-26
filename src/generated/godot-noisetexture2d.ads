--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Texture2D;
limited with Godot.Gradient;
limited with Godot.Image;
limited with Godot.Noise;

package Godot.NoiseTexture2D is

   type NoiseTexture2D is new Godot.Texture2D.Texture2D with null record;

   --  A new NoiseTexture2D, like NoiseTexture2D.new () in GDScript.
   function Create return NoiseTexture2D'Class;

   procedure Set_Width (Self : Godot.NoiseTexture2D.NoiseTexture2D; Width : Integer);

   procedure Set_Height (Self : Godot.NoiseTexture2D.NoiseTexture2D; Height : Integer);

   procedure Set_Generate_Mipmaps (Self : Godot.NoiseTexture2D.NoiseTexture2D; Invert : Boolean);

   function Is_Generating_Mipmaps (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean;

   procedure Set_Noise (Self : Godot.NoiseTexture2D.NoiseTexture2D; Noise_Value : Godot.Noise.Noise'Class);

   function Get_Noise (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Godot.Noise.Noise'Class;

   procedure Set_Color_Ramp
     (Self           : Godot.NoiseTexture2D.NoiseTexture2D;
      Gradient_Value : Godot.Gradient.Gradient'Class);

   function Get_Color_Ramp (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Godot.Gradient.Gradient'Class;

   procedure Set_Seamless (Self : Godot.NoiseTexture2D.NoiseTexture2D; Seamless : Boolean);

   function Get_Seamless (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean;

   procedure Set_Invert (Self : Godot.NoiseTexture2D.NoiseTexture2D; Invert : Boolean);

   function Get_Invert (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean;

   procedure Set_In_3d_Space (Self : Godot.NoiseTexture2D.NoiseTexture2D; Enable : Boolean);

   function Is_In_3d_Space (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean;

   procedure Set_As_Normal_Map (Self : Godot.NoiseTexture2D.NoiseTexture2D; As_Normal_Map : Boolean);

   function Is_Normal_Map (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean;

   procedure Set_Normalize (Self : Godot.NoiseTexture2D.NoiseTexture2D; Normalize : Boolean);

   function Is_Normalized (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean;

   procedure Set_Seamless_Blend_Skirt (Self : Godot.NoiseTexture2D.NoiseTexture2D; Seamless_Blend_Skirt : Float);

   function Get_Seamless_Blend_Skirt (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Float;

   procedure Set_Bump_Strength (Self : Godot.NoiseTexture2D.NoiseTexture2D; Bump_Strength : Float);

   function Get_Bump_Strength (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Float;

   --  Make Extended, an Ada type derived from NoiseTexture2D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NoiseTexture2D.NoiseTexture2D with private;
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

end Godot.NoiseTexture2D;
