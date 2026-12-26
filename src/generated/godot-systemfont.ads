--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Font;
limited with Godot.TextServer;

package Godot.SystemFont is

   type SystemFont is new Godot.Font.Font with null record;

   --  A new SystemFont, like SystemFont.new () in GDScript.
   function Create return SystemFont'Class;

   procedure Set_Antialiasing (Self : Godot.SystemFont.SystemFont; Antialiasing : Godot.TextServer.FontAntialiasing);

   function Get_Antialiasing (Self : Godot.SystemFont.SystemFont) return Godot.TextServer.FontAntialiasing;

   procedure Set_Disable_Embedded_Bitmaps (Self : Godot.SystemFont.SystemFont; Disable_Embedded_Bitmaps : Boolean);

   function Get_Disable_Embedded_Bitmaps (Self : Godot.SystemFont.SystemFont) return Boolean;

   procedure Set_Generate_Mipmaps (Self : Godot.SystemFont.SystemFont; Generate_Mipmaps : Boolean);

   function Get_Generate_Mipmaps (Self : Godot.SystemFont.SystemFont) return Boolean;

   procedure Set_Allow_System_Fallback (Self : Godot.SystemFont.SystemFont; Allow_System_Fallback : Boolean);

   function Is_Allow_System_Fallback (Self : Godot.SystemFont.SystemFont) return Boolean;

   procedure Set_Force_Autohinter (Self : Godot.SystemFont.SystemFont; Force_Autohinter : Boolean);

   function Is_Force_Autohinter (Self : Godot.SystemFont.SystemFont) return Boolean;

   procedure Set_Modulate_Color_Glyphs (Self : Godot.SystemFont.SystemFont; Modulate : Boolean);

   function Is_Modulate_Color_Glyphs (Self : Godot.SystemFont.SystemFont) return Boolean;

   procedure Set_Hinting (Self : Godot.SystemFont.SystemFont; Hinting_Value : Godot.TextServer.Hinting);

   function Get_Hinting (Self : Godot.SystemFont.SystemFont) return Godot.TextServer.Hinting;

   procedure Set_Subpixel_Positioning
     (Self                 : Godot.SystemFont.SystemFont;
      Subpixel_Positioning : Godot.TextServer.SubpixelPositioning);

   function Get_Subpixel_Positioning (Self : Godot.SystemFont.SystemFont) return Godot.TextServer.SubpixelPositioning;

   procedure Set_Keep_Rounding_Remainders (Self : Godot.SystemFont.SystemFont; Keep_Rounding_Remainders : Boolean);

   function Get_Keep_Rounding_Remainders (Self : Godot.SystemFont.SystemFont) return Boolean;

   procedure Set_Multichannel_Signed_Distance_Field (Self : Godot.SystemFont.SystemFont; Msdf : Boolean);

   function Is_Multichannel_Signed_Distance_Field (Self : Godot.SystemFont.SystemFont) return Boolean;

   procedure Set_Msdf_Pixel_Range (Self : Godot.SystemFont.SystemFont; Msdf_Pixel_Range : Integer);

   function Get_Msdf_Pixel_Range (Self : Godot.SystemFont.SystemFont) return Integer;

   procedure Set_Msdf_Size (Self : Godot.SystemFont.SystemFont; Msdf_Size : Integer);

   function Get_Msdf_Size (Self : Godot.SystemFont.SystemFont) return Integer;

   procedure Set_Oversampling (Self : Godot.SystemFont.SystemFont; Oversampling : Float);

   function Get_Oversampling (Self : Godot.SystemFont.SystemFont) return Float;

   function Get_Font_Names (Self : Godot.SystemFont.SystemFont) return Godot.PackedStringArray;

   procedure Set_Font_Names (Self : Godot.SystemFont.SystemFont; Names : Godot.PackedStringArray);

   function Get_Font_Italic (Self : Godot.SystemFont.SystemFont) return Boolean;

   procedure Set_Font_Italic (Self : Godot.SystemFont.SystemFont; Italic : Boolean);

   procedure Set_Font_Weight (Self : Godot.SystemFont.SystemFont; Weight : Integer);

   procedure Set_Font_Stretch (Self : Godot.SystemFont.SystemFont; Stretch : Integer);

   --  Make Extended, an Ada type derived from SystemFont, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SystemFont.SystemFont with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.SystemFont;
