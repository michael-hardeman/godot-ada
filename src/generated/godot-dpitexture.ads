--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Texture2D;
limited with Godot.Image;

package Godot.DPITexture is

   type DPITexture is new Godot.Texture2D.Texture2D with null record;

   --  A new DPITexture, like DPITexture.new () in GDScript.
   function Create return DPITexture'Class;

   function Create_From_String
     (Source     : Godot.GString;
      Scale      : Float := 1.0;
      Saturation : Float := 1.0;
      Color_Map  : Godot.Dictionary := Godot.Empty) return Godot.DPITexture.DPITexture'Class;

   procedure Set_Source (Self : Godot.DPITexture.DPITexture; Source : Godot.GString);

   function Get_Source (Self : Godot.DPITexture.DPITexture) return Godot.GString;

   procedure Set_Fix_Alpha_Border (Self : Godot.DPITexture.DPITexture; Fix_Alpha_Border : Boolean);

   function Get_Fix_Alpha_Border (Self : Godot.DPITexture.DPITexture) return Boolean;

   procedure Set_Premult_Alpha (Self : Godot.DPITexture.DPITexture; Premult_Alpha : Boolean);

   function Get_Premult_Alpha (Self : Godot.DPITexture.DPITexture) return Boolean;

   procedure Set_Base_Scale (Self : Godot.DPITexture.DPITexture; Base_Scale : Float);

   function Get_Base_Scale (Self : Godot.DPITexture.DPITexture) return Float;

   procedure Set_Saturation (Self : Godot.DPITexture.DPITexture; Saturation : Float);

   function Get_Saturation (Self : Godot.DPITexture.DPITexture) return Float;

   procedure Set_Color_Map (Self : Godot.DPITexture.DPITexture; Color_Map : Godot.Dictionary);

   function Get_Color_Map (Self : Godot.DPITexture.DPITexture) return Godot.Dictionary;

   procedure Set_Size_Override (Self : Godot.DPITexture.DPITexture; Size : Godot.Vector2i);

   function Get_Scaled_Rid (Self : Godot.DPITexture.DPITexture) return Godot.RID;

   --  Make Extended, an Ada type derived from DPITexture, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.DPITexture.DPITexture with private;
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

end Godot.DPITexture;
