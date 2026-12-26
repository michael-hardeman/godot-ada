--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Texture2D;
limited with Godot.Gradient;
limited with Godot.Image;

package Godot.GradientTexture2D is

   type GradientTexture2D is new Godot.Texture2D.Texture2D with null record;

   type Fill is
     (FILL_LINEAR,
      FILL_RADIAL,
      FILL_SQUARE,
      FILL_CONIC);
   for Fill use
     (FILL_LINEAR => 0,
      FILL_RADIAL => 1,
      FILL_SQUARE => 2,
      FILL_CONIC => 3);
   for Fill'Size use 64;

   type Repeat_Kind is
     (REPEAT_NONE,
      REPEAT,
      REPEAT_MIRROR);
   for Repeat_Kind use
     (REPEAT_NONE => 0,
      REPEAT => 1,
      REPEAT_MIRROR => 2);
   for Repeat_Kind'Size use 64;

   --  A new GradientTexture2D, like GradientTexture2D.new () in GDScript.
   function Create return GradientTexture2D'Class;

   procedure Set_Gradient
     (Self           : Godot.GradientTexture2D.GradientTexture2D;
      Gradient_Value : Godot.Gradient.Gradient'Class);

   function Get_Gradient (Self : Godot.GradientTexture2D.GradientTexture2D) return Godot.Gradient.Gradient'Class;

   procedure Set_Width (Self : Godot.GradientTexture2D.GradientTexture2D; Width : Integer);

   procedure Set_Height (Self : Godot.GradientTexture2D.GradientTexture2D; Height : Integer);

   procedure Set_Use_Hdr (Self : Godot.GradientTexture2D.GradientTexture2D; Enabled : Boolean);

   function Is_Using_Hdr (Self : Godot.GradientTexture2D.GradientTexture2D) return Boolean;

   procedure Set_Fill (Self : Godot.GradientTexture2D.GradientTexture2D; Fill_Value : Godot.GradientTexture2D.Fill);

   function Get_Fill (Self : Godot.GradientTexture2D.GradientTexture2D) return Godot.GradientTexture2D.Fill;

   procedure Set_Fill_From (Self : Godot.GradientTexture2D.GradientTexture2D; Fill_From : Godot.Vector2);

   function Get_Fill_From (Self : Godot.GradientTexture2D.GradientTexture2D) return Godot.Vector2;

   procedure Set_Fill_To (Self : Godot.GradientTexture2D.GradientTexture2D; Fill_To : Godot.Vector2);

   function Get_Fill_To (Self : Godot.GradientTexture2D.GradientTexture2D) return Godot.Vector2;

   procedure Set_Repeat
     (Self   : Godot.GradientTexture2D.GradientTexture2D;
      Repeat : Godot.GradientTexture2D.Repeat_Kind);

   function Get_Repeat (Self : Godot.GradientTexture2D.GradientTexture2D) return Godot.GradientTexture2D.Repeat_Kind;

   --  Make Extended, an Ada type derived from GradientTexture2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GradientTexture2D.GradientTexture2D with private;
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

end Godot.GradientTexture2D;
