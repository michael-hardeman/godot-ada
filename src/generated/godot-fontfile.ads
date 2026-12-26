--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Font;
with Godot.Global_Scope;
with Godot.Signals;
limited with Godot.Image;
limited with Godot.TextServer;

package Godot.FontFile is

   type FontFile is new Godot.Font.Font with null record;

   --  A new FontFile, like FontFile.new () in GDScript.
   function Create return FontFile'Class;

   function Load_Bitmap_Font (Self : Godot.FontFile.FontFile; Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Load_Bitmap_Font, raising Godot_Error unless the result is OK.
   procedure Load_Bitmap_Font (Self : Godot.FontFile.FontFile; Path : Godot.GString);

   function Load_Dynamic_Font (Self : Godot.FontFile.FontFile; Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Load_Dynamic_Font, raising Godot_Error unless the result is OK.
   procedure Load_Dynamic_Font (Self : Godot.FontFile.FontFile; Path : Godot.GString);

   procedure Set_Data (Self : Godot.FontFile.FontFile; Data : Godot.PackedByteArray);

   function Get_Data (Self : Godot.FontFile.FontFile) return Godot.PackedByteArray;

   procedure Set_Font_Name (Self : Godot.FontFile.FontFile; Name : Godot.GString);

   procedure Set_Font_Style_Name (Self : Godot.FontFile.FontFile; Name : Godot.GString);

   procedure Set_Font_Style (Self : Godot.FontFile.FontFile; Style : Godot.TextServer.FontStyle);

   procedure Set_Font_Weight (Self : Godot.FontFile.FontFile; Weight : Integer);

   procedure Set_Font_Stretch (Self : Godot.FontFile.FontFile; Stretch : Integer);

   procedure Set_Antialiasing (Self : Godot.FontFile.FontFile; Antialiasing : Godot.TextServer.FontAntialiasing);

   function Get_Antialiasing (Self : Godot.FontFile.FontFile) return Godot.TextServer.FontAntialiasing;

   procedure Set_Disable_Embedded_Bitmaps (Self : Godot.FontFile.FontFile; Disable_Embedded_Bitmaps : Boolean);

   function Get_Disable_Embedded_Bitmaps (Self : Godot.FontFile.FontFile) return Boolean;

   procedure Set_Generate_Mipmaps (Self : Godot.FontFile.FontFile; Generate_Mipmaps : Boolean);

   function Get_Generate_Mipmaps (Self : Godot.FontFile.FontFile) return Boolean;

   procedure Set_Multichannel_Signed_Distance_Field (Self : Godot.FontFile.FontFile; Msdf : Boolean);

   function Is_Multichannel_Signed_Distance_Field (Self : Godot.FontFile.FontFile) return Boolean;

   procedure Set_Msdf_Pixel_Range (Self : Godot.FontFile.FontFile; Msdf_Pixel_Range : Integer);

   function Get_Msdf_Pixel_Range (Self : Godot.FontFile.FontFile) return Integer;

   procedure Set_Msdf_Size (Self : Godot.FontFile.FontFile; Msdf_Size : Integer);

   function Get_Msdf_Size (Self : Godot.FontFile.FontFile) return Integer;

   procedure Set_Fixed_Size (Self : Godot.FontFile.FontFile; Fixed_Size : Integer);

   function Get_Fixed_Size (Self : Godot.FontFile.FontFile) return Integer;

   procedure Set_Fixed_Size_Scale_Mode
     (Self                  : Godot.FontFile.FontFile;
      Fixed_Size_Scale_Mode : Godot.TextServer.FixedSizeScaleMode);

   function Get_Fixed_Size_Scale_Mode (Self : Godot.FontFile.FontFile) return Godot.TextServer.FixedSizeScaleMode;

   procedure Set_Allow_System_Fallback (Self : Godot.FontFile.FontFile; Allow_System_Fallback : Boolean);

   function Is_Allow_System_Fallback (Self : Godot.FontFile.FontFile) return Boolean;

   procedure Set_Force_Autohinter (Self : Godot.FontFile.FontFile; Force_Autohinter : Boolean);

   function Is_Force_Autohinter (Self : Godot.FontFile.FontFile) return Boolean;

   procedure Set_Modulate_Color_Glyphs (Self : Godot.FontFile.FontFile; Modulate : Boolean);

   function Is_Modulate_Color_Glyphs (Self : Godot.FontFile.FontFile) return Boolean;

   procedure Set_Hinting (Self : Godot.FontFile.FontFile; Hinting_Value : Godot.TextServer.Hinting);

   function Get_Hinting (Self : Godot.FontFile.FontFile) return Godot.TextServer.Hinting;

   procedure Set_Subpixel_Positioning
     (Self                 : Godot.FontFile.FontFile;
      Subpixel_Positioning : Godot.TextServer.SubpixelPositioning);

   function Get_Subpixel_Positioning (Self : Godot.FontFile.FontFile) return Godot.TextServer.SubpixelPositioning;

   procedure Set_Keep_Rounding_Remainders (Self : Godot.FontFile.FontFile; Keep_Rounding_Remainders : Boolean);

   function Get_Keep_Rounding_Remainders (Self : Godot.FontFile.FontFile) return Boolean;

   procedure Set_Oversampling (Self : Godot.FontFile.FontFile; Oversampling : Float);

   function Get_Oversampling (Self : Godot.FontFile.FontFile) return Float;

   function Get_Cache_Count (Self : Godot.FontFile.FontFile) return Integer;

   procedure Clear_Cache (Self : Godot.FontFile.FontFile);

   procedure Remove_Cache (Self : Godot.FontFile.FontFile; Cache_Index : Integer);

   --  Godot types: the result is Array[Vector2i].
   function Get_Size_Cache_List (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Godot.GArray;

   procedure Clear_Size_Cache (Self : Godot.FontFile.FontFile; Cache_Index : Integer);

   procedure Remove_Size_Cache
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i);

   procedure Set_Variation_Coordinates
     (Self                  : Godot.FontFile.FontFile;
      Cache_Index           : Integer;
      Variation_Coordinates : Godot.Dictionary);

   function Get_Variation_Coordinates (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Godot.Dictionary;

   procedure Set_Embolden
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Strength    : Float);

   function Get_Embolden (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Float;

   procedure Set_Transform
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Transform   : Godot.Transform2D);

   function Get_Transform (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Godot.Transform2D;

   procedure Set_Extra_Spacing
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Spacing     : Godot.TextServer.SpacingType;
      Value       : Long_Long_Integer);

   function Get_Extra_Spacing
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Spacing     : Godot.TextServer.SpacingType) return Long_Long_Integer;

   procedure Set_Extra_Baseline_Offset
     (Self            : Godot.FontFile.FontFile;
      Cache_Index     : Integer;
      Baseline_Offset : Float);

   function Get_Extra_Baseline_Offset (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Float;

   procedure Set_Face_Index
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Face_Index  : Long_Long_Integer);

   function Get_Face_Index (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Long_Long_Integer;

   procedure Set_Cache_Ascent
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Ascent      : Float);

   function Get_Cache_Ascent
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Float;

   procedure Set_Cache_Descent
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Descent     : Float);

   function Get_Cache_Descent
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Float;

   procedure Set_Cache_Underline_Position
     (Self               : Godot.FontFile.FontFile;
      Cache_Index        : Integer;
      Size               : Integer;
      Underline_Position : Float);

   function Get_Cache_Underline_Position
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Float;

   procedure Set_Cache_Underline_Thickness
     (Self                : Godot.FontFile.FontFile;
      Cache_Index         : Integer;
      Size                : Integer;
      Underline_Thickness : Float);

   function Get_Cache_Underline_Thickness
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Float;

   procedure Set_Cache_Scale
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Scale       : Float);

   function Get_Cache_Scale
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Float;

   function Get_Texture_Count
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i) return Integer;

   procedure Clear_Textures
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i);

   procedure Remove_Texture
     (Self          : Godot.FontFile.FontFile;
      Cache_Index   : Integer;
      Size          : Godot.Vector2i;
      Texture_Index : Integer);

   procedure Set_Texture_Image
     (Self          : Godot.FontFile.FontFile;
      Cache_Index   : Integer;
      Size          : Godot.Vector2i;
      Texture_Index : Integer;
      Image_Value   : Godot.Image.Image'Class);

   function Get_Texture_Image
     (Self          : Godot.FontFile.FontFile;
      Cache_Index   : Integer;
      Size          : Godot.Vector2i;
      Texture_Index : Integer) return Godot.Image.Image'Class;

   procedure Set_Texture_Offsets
     (Self          : Godot.FontFile.FontFile;
      Cache_Index   : Integer;
      Size          : Godot.Vector2i;
      Texture_Index : Integer;
      Offset        : Godot.PackedInt32Array);

   function Get_Texture_Offsets
     (Self          : Godot.FontFile.FontFile;
      Cache_Index   : Integer;
      Size          : Godot.Vector2i;
      Texture_Index : Integer) return Godot.PackedInt32Array;

   function Get_Glyph_List
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i) return Godot.PackedInt32Array;

   procedure Clear_Glyphs
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i);

   procedure Remove_Glyph
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer);

   procedure Set_Glyph_Advance
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Glyph       : Integer;
      Advance     : Godot.Vector2);

   function Get_Glyph_Advance
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Glyph       : Integer) return Godot.Vector2;

   procedure Set_Glyph_Offset
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer;
      Offset      : Godot.Vector2);

   function Get_Glyph_Offset
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer) return Godot.Vector2;

   procedure Set_Glyph_Size
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer;
      Gl_Size     : Godot.Vector2);

   function Get_Glyph_Size
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer) return Godot.Vector2;

   procedure Set_Glyph_Uv_Rect
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer;
      Uv_Rect     : Godot.Rect2);

   function Get_Glyph_Uv_Rect
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer) return Godot.Rect2;

   procedure Set_Glyph_Texture_Idx
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer;
      Texture_Idx : Integer);

   function Get_Glyph_Texture_Idx
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer) return Integer;

   --  Godot types: the result is Array[Vector2i].
   function Get_Kerning_List
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Godot.GArray;

   procedure Clear_Kerning_Map
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer);

   procedure Remove_Kerning
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Glyph_Pair  : Godot.Vector2i);

   procedure Set_Kerning
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Glyph_Pair  : Godot.Vector2i;
      Kerning     : Godot.Vector2);

   function Get_Kerning
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Glyph_Pair  : Godot.Vector2i) return Godot.Vector2;

   procedure Render_Range
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Start       : Wide_Wide_Character;
      End_Value   : Wide_Wide_Character);

   procedure Render_Glyph
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Index       : Integer);

   procedure Set_Language_Support_Override
     (Self      : Godot.FontFile.FontFile;
      Language  : Godot.GString;
      Supported : Boolean);

   function Get_Language_Support_Override (Self : Godot.FontFile.FontFile; Language : Godot.GString) return Boolean;

   procedure Remove_Language_Support_Override (Self : Godot.FontFile.FontFile; Language : Godot.GString);

   function Get_Language_Support_Overrides (Self : Godot.FontFile.FontFile) return Godot.PackedStringArray;

   procedure Set_Script_Support_Override
     (Self      : Godot.FontFile.FontFile;
      Script    : Godot.GString;
      Supported : Boolean);

   function Get_Script_Support_Override (Self : Godot.FontFile.FontFile; Script : Godot.GString) return Boolean;

   procedure Remove_Script_Support_Override (Self : Godot.FontFile.FontFile; Script : Godot.GString);

   function Get_Script_Support_Overrides (Self : Godot.FontFile.FontFile) return Godot.PackedStringArray;

   procedure Set_Opentype_Feature_Overrides (Self : Godot.FontFile.FontFile; Overrides : Godot.Dictionary);

   function Get_Opentype_Feature_Overrides (Self : Godot.FontFile.FontFile) return Godot.Dictionary;

   function Get_Glyph_Index
     (Self               : Godot.FontFile.FontFile;
      Size               : Integer;
      Char               : Wide_Wide_Character;
      Variation_Selector : Wide_Wide_Character) return Integer;

   function Get_Char_From_Glyph_Index
     (Self        : Godot.FontFile.FontFile;
      Size        : Integer;
      Glyph_Index : Integer) return Wide_Wide_Character;

   --  Make Extended, an Ada type derived from FontFile, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.FontFile.FontFile with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.FontFile;
