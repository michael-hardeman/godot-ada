--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Font;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.Image;
limited with Godot.TextServer;

package Godot.FontFile is

   --  Holds font source data and prerendered glyph cache, imported from a dynamic or a bitmap font.
   --
   --  FontFile contains a set of glyphs to represent Unicode characters imported from a font file, as well as a
   --  cache of rasterized glyphs, and a set of fallback Fonts to use.
   --  Use FontVariation to access specific OpenType variation of the font, create simulated bold / slanted
   --  version, and draw lines of text.
   --  For more complex text processing, use FontVariation in conjunction with TextLine or TextParagraph.
   --  Supported font formats:
   --  - Dynamic font importer: TrueType (.ttf), TrueType collection (.ttc), OpenType (.otf), OpenType collection
   --  (.otc), WOFF (.woff), WOFF2 (.woff2), Type 1 (.pfb, .pfm).
   --  - Bitmap font importer: AngelCode BMFont (.fnt, .font), text and binary (version 3) format variants.
   --  - Monospace image font importer: All supported image formats.
   --  Note: A character is a symbol that represents an item (letter, digit etc.) in an abstract way.
   --  Note: A glyph is a bitmap or a shape used to draw one or more characters in a context-dependent manner.
   --  Glyph indices are bound to the specific font data source.
   --  Note: If none of the font data sources contain glyphs for a character used in a string, the character in
   --  question will be replaced with a box displaying its hexadecimal code.
   --
   --    var f = load("res://BarlowCondensed-Bold.ttf")
   --    $Label.add_theme_font_override("font", f)
   --    $Label.add_theme_font_size_override("font_size", 64)
   type FontFile is new Godot.Font.Font with null record;

   --  A new FontFile, like FontFile.new () in GDScript.
   function Create return FontFile'Class;

   --  Loads an AngelCode BMFont (.fnt, .font) bitmap font from file Path.
   --  Warning: This method should only be used in the editor or in cases when you need to load external fonts at
   --  run-time, such as fonts located at the user:// directory.
   function Load_Bitmap_Font (Self : Godot.FontFile.FontFile; Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Load_Bitmap_Font, raising Godot_Error unless the result is OK.
   procedure Load_Bitmap_Font (Self : Godot.FontFile.FontFile; Path : Godot.GString);

   --  Loads a TrueType (.ttf), OpenType (.otf), WOFF (.woff), WOFF2 (.woff2) or Type 1 (.pfb, .pfm) dynamic font
   --  from file Path.
   --  Warning: This method should only be used in the editor or in cases when you need to load external fonts at
   --  run-time, such as fonts located at the user:// directory.
   function Load_Dynamic_Font (Self : Godot.FontFile.FontFile; Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Load_Dynamic_Font, raising Godot_Error unless the result is OK.
   procedure Load_Dynamic_Font (Self : Godot.FontFile.FontFile; Path : Godot.GString);

   --  Contents of the dynamic font source file.
   procedure Set_Data (Self : Godot.FontFile.FontFile; Data : Godot.PackedByteArray);

   --  Contents of the dynamic font source file.
   function Get_Data (Self : Godot.FontFile.FontFile) return Godot.PackedByteArray;

   --  Font family name.
   procedure Set_Font_Name (Self : Godot.FontFile.FontFile; Name : Godot.GString);

   --  Font style name.
   procedure Set_Font_Style_Name (Self : Godot.FontFile.FontFile; Name : Godot.GString);

   --  Font style flags.
   procedure Set_Font_Style (Self : Godot.FontFile.FontFile; Style : Godot.TextServer.FontStyle);

   --  Weight (boldness) of the font. A value in the 100...999 range, normal font weight is 400, bold font weight
   --  is 700.
   procedure Set_Font_Weight (Self : Godot.FontFile.FontFile; Weight : Integer);

   --  Font stretch amount, compared to a normal width. A percentage value between 50% and 200%.
   procedure Set_Font_Stretch (Self : Godot.FontFile.FontFile; Stretch : Integer);

   --  Font anti-aliasing mode.
   procedure Set_Antialiasing (Self : Godot.FontFile.FontFile; Antialiasing : Godot.TextServer.FontAntialiasing);

   --  Font anti-aliasing mode.
   function Get_Antialiasing (Self : Godot.FontFile.FontFile) return Godot.TextServer.FontAntialiasing;

   --  If set to true, embedded font bitmap loading is disabled (bitmap-only and color fonts ignore this
   --  property).
   procedure Set_Disable_Embedded_Bitmaps (Self : Godot.FontFile.FontFile; Disable_Embedded_Bitmaps : Boolean);

   --  If set to true, embedded font bitmap loading is disabled (bitmap-only and color fonts ignore this
   --  property).
   function Get_Disable_Embedded_Bitmaps (Self : Godot.FontFile.FontFile) return Boolean;

   --  If set to true, generate mipmaps for the font textures.
   procedure Set_Generate_Mipmaps (Self : Godot.FontFile.FontFile; Generate_Mipmaps : Boolean);

   --  If set to true, generate mipmaps for the font textures.
   function Get_Generate_Mipmaps (Self : Godot.FontFile.FontFile) return Boolean;

   --  If set to true, glyphs of all sizes are rendered using single multichannel signed distance field (MSDF)
   --  generated from the dynamic font vector data. Since this approach does not rely on rasterizing the font
   --  every time its size changes, this allows for resizing the font in real-time without any performance
   --  penalty. Text will also not look grainy for Controls that are scaled down (or for Label3Ds viewed from a
   --  long distance). As a downside, font hinting is not available with MSDF. The lack of font hinting may
   --  result in less crisp and less readable fonts at small sizes.
   --  Note: If using font outlines, msdf_pixel_range must be set to at least twice the size of the largest font
   --  outline.
   --  Note: MSDF font rendering does not render glyphs with overlapping shapes correctly. Overlapping shapes are
   --  not valid per the OpenType standard, but are still commonly found in many font files, especially those
   --  converted by Google Fonts. To avoid issues with overlapping glyphs, consider downloading the font file
   --  directly from the type foundry instead of relying on Google Fonts.
   procedure Set_Multichannel_Signed_Distance_Field (Self : Godot.FontFile.FontFile; Msdf : Boolean);

   --  If set to true, glyphs of all sizes are rendered using single multichannel signed distance field (MSDF)
   --  generated from the dynamic font vector data. Since this approach does not rely on rasterizing the font
   --  every time its size changes, this allows for resizing the font in real-time without any performance
   --  penalty. Text will also not look grainy for Controls that are scaled down (or for Label3Ds viewed from a
   --  long distance). As a downside, font hinting is not available with MSDF. The lack of font hinting may
   --  result in less crisp and less readable fonts at small sizes.
   --  Note: If using font outlines, msdf_pixel_range must be set to at least twice the size of the largest font
   --  outline.
   --  Note: MSDF font rendering does not render glyphs with overlapping shapes correctly. Overlapping shapes are
   --  not valid per the OpenType standard, but are still commonly found in many font files, especially those
   --  converted by Google Fonts. To avoid issues with overlapping glyphs, consider downloading the font file
   --  directly from the type foundry instead of relying on Google Fonts.
   function Is_Multichannel_Signed_Distance_Field (Self : Godot.FontFile.FontFile) return Boolean;

   --  The width of the range around the shape between the minimum and maximum representable signed distance. If
   --  using font outlines, msdf_pixel_range must be set to at least twice the size of the largest font outline.
   --  The default msdf_pixel_range value of 16 allows outline sizes up to 8 to look correct.
   procedure Set_Msdf_Pixel_Range (Self : Godot.FontFile.FontFile; Msdf_Pixel_Range : Integer);

   --  The width of the range around the shape between the minimum and maximum representable signed distance. If
   --  using font outlines, msdf_pixel_range must be set to at least twice the size of the largest font outline.
   --  The default msdf_pixel_range value of 16 allows outline sizes up to 8 to look correct.
   function Get_Msdf_Pixel_Range (Self : Godot.FontFile.FontFile) return Integer;

   --  Source font size used to generate MSDF textures. Higher values allow for more precision, but are slower to
   --  render and require more memory. Only increase this value if you notice a visible lack of precision in
   --  glyph rendering.
   procedure Set_Msdf_Size (Self : Godot.FontFile.FontFile; Msdf_Size : Integer);

   --  Source font size used to generate MSDF textures. Higher values allow for more precision, but are slower to
   --  render and require more memory. Only increase this value if you notice a visible lack of precision in
   --  glyph rendering.
   function Get_Msdf_Size (Self : Godot.FontFile.FontFile) return Integer;

   --  Font size, used only for the bitmap fonts.
   procedure Set_Fixed_Size (Self : Godot.FontFile.FontFile; Fixed_Size : Integer);

   --  Font size, used only for the bitmap fonts.
   function Get_Fixed_Size (Self : Godot.FontFile.FontFile) return Integer;

   --  Scaling mode, used only for the bitmap fonts with fixed_size greater than zero.
   procedure Set_Fixed_Size_Scale_Mode
     (Self                  : Godot.FontFile.FontFile;
      Fixed_Size_Scale_Mode : Godot.TextServer.FixedSizeScaleMode);

   --  Scaling mode, used only for the bitmap fonts with fixed_size greater than zero.
   function Get_Fixed_Size_Scale_Mode (Self : Godot.FontFile.FontFile) return Godot.TextServer.FixedSizeScaleMode;

   --  If set to true, system fonts can be automatically used as fallbacks.
   procedure Set_Allow_System_Fallback (Self : Godot.FontFile.FontFile; Allow_System_Fallback : Boolean);

   --  If set to true, system fonts can be automatically used as fallbacks.
   function Is_Allow_System_Fallback (Self : Godot.FontFile.FontFile) return Boolean;

   --  If set to true, auto-hinting is supported and preferred over font built-in hinting. Used by dynamic fonts
   --  only (MSDF fonts don't support hinting).
   procedure Set_Force_Autohinter (Self : Godot.FontFile.FontFile; Force_Autohinter : Boolean);

   --  If set to true, auto-hinting is supported and preferred over font built-in hinting. Used by dynamic fonts
   --  only (MSDF fonts don't support hinting).
   function Is_Force_Autohinter (Self : Godot.FontFile.FontFile) return Boolean;

   --  If set to true, color modulation is applied when drawing colored glyphs, otherwise it's applied to the
   --  monochrome glyphs only.
   procedure Set_Modulate_Color_Glyphs (Self : Godot.FontFile.FontFile; Modulate : Boolean);

   --  If set to true, color modulation is applied when drawing colored glyphs, otherwise it's applied to the
   --  monochrome glyphs only.
   function Is_Modulate_Color_Glyphs (Self : Godot.FontFile.FontFile) return Boolean;

   --  Font hinting mode. Used by dynamic fonts only.
   procedure Set_Hinting (Self : Godot.FontFile.FontFile; Hinting_Value : Godot.TextServer.Hinting);

   --  Font hinting mode. Used by dynamic fonts only.
   function Get_Hinting (Self : Godot.FontFile.FontFile) return Godot.TextServer.Hinting;

   --  Font glyph subpixel positioning mode. Subpixel positioning provides shaper text and better kerning for
   --  smaller font sizes, at the cost of higher memory usage and lower font rasterization speed. Use
   --  TextServer.SUBPIXEL_POSITIONING_AUTO to automatically enable it based on the font size.
   procedure Set_Subpixel_Positioning
     (Self                 : Godot.FontFile.FontFile;
      Subpixel_Positioning : Godot.TextServer.SubpixelPositioning);

   --  Font glyph subpixel positioning mode. Subpixel positioning provides shaper text and better kerning for
   --  smaller font sizes, at the cost of higher memory usage and lower font rasterization speed. Use
   --  TextServer.SUBPIXEL_POSITIONING_AUTO to automatically enable it based on the font size.
   function Get_Subpixel_Positioning (Self : Godot.FontFile.FontFile) return Godot.TextServer.SubpixelPositioning;

   --  If set to true, when aligning glyphs to the pixel boundaries rounding remainders are accumulated to ensure
   --  more uniform glyph distribution. This setting has no effect if subpixel positioning is enabled.
   procedure Set_Keep_Rounding_Remainders (Self : Godot.FontFile.FontFile; Keep_Rounding_Remainders : Boolean);

   --  If set to true, when aligning glyphs to the pixel boundaries rounding remainders are accumulated to ensure
   --  more uniform glyph distribution. This setting has no effect if subpixel positioning is enabled.
   function Get_Keep_Rounding_Remainders (Self : Godot.FontFile.FontFile) return Boolean;

   --  If set to a positive value, overrides the oversampling factor of the viewport this font is used in. See
   --  Viewport.oversampling. This value doesn't override the [code skip-lint]oversampling[/code] parameter of
   --  [code skip-lint]draw_*[/code] methods.
   procedure Set_Oversampling (Self : Godot.FontFile.FontFile; Oversampling : Float);

   --  If set to a positive value, overrides the oversampling factor of the viewport this font is used in. See
   --  Viewport.oversampling. This value doesn't override the [code skip-lint]oversampling[/code] parameter of
   --  [code skip-lint]draw_*[/code] methods.
   function Get_Oversampling (Self : Godot.FontFile.FontFile) return Float;

   --  Returns number of the font cache entries.
   function Get_Cache_Count (Self : Godot.FontFile.FontFile) return Integer;

   --  Removes all font cache entries.
   procedure Clear_Cache (Self : Godot.FontFile.FontFile);

   --  Removes specified font cache entry.
   procedure Remove_Cache (Self : Godot.FontFile.FontFile; Cache_Index : Integer);

   --  Returns list of the font sizes in the cache. Each size is Vector2i with font size and outline size.
   --  Godot types: the result is Array[Vector2i].
   function Get_Size_Cache_List (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Godot.GArray;

   --  Removes all font sizes from the cache entry.
   procedure Clear_Size_Cache (Self : Godot.FontFile.FontFile; Cache_Index : Integer);

   --  Removes specified font size from the cache entry.
   procedure Remove_Size_Cache
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i);

   --  Sets variation coordinates for the specified font cache entry. See Font.Get_Supported_Variation_List for
   --  more info.
   procedure Set_Variation_Coordinates
     (Self                  : Godot.FontFile.FontFile;
      Cache_Index           : Integer;
      Variation_Coordinates : Godot.Dictionary);

   --  Returns variation coordinates for the specified font cache entry. See Font.Get_Supported_Variation_List
   --  for more info.
   function Get_Variation_Coordinates (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Godot.Dictionary;

   --  Sets embolden strength, if is not equal to zero, emboldens the font outlines. Negative values reduce the
   --  outline thickness.
   procedure Set_Embolden
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Strength    : Float);

   --  Returns embolden strength, if is not equal to zero, emboldens the font outlines. Negative values reduce
   --  the outline thickness.
   function Get_Embolden (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Float;

   --  Sets 2D transform, applied to the font outlines, can be used for slanting, flipping, and rotating glyphs.
   procedure Set_Transform
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Transform   : Godot.Transform2D);

   --  Returns 2D transform, applied to the font outlines, can be used for slanting, flipping and rotating
   --  glyphs.
   function Get_Transform (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Godot.Transform2D;

   --  Sets the spacing for Spacing to Value in pixels (not relative to the font size).
   procedure Set_Extra_Spacing
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Spacing     : Godot.TextServer.SpacingType;
      Value       : Long_Long_Integer);

   --  Returns spacing for Spacing in pixels (not relative to the font size).
   function Get_Extra_Spacing
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Spacing     : Godot.TextServer.SpacingType) return Long_Long_Integer;

   --  Sets extra baseline offset (as a fraction of font height).
   procedure Set_Extra_Baseline_Offset
     (Self            : Godot.FontFile.FontFile;
      Cache_Index     : Integer;
      Baseline_Offset : Float);

   --  Returns extra baseline offset (as a fraction of font height).
   function Get_Extra_Baseline_Offset (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Float;

   --  Sets an active face index in the TrueType / OpenType collection.
   procedure Set_Face_Index
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Face_Index  : Long_Long_Integer);

   --  Returns an active face index in the TrueType / OpenType collection.
   function Get_Face_Index (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Long_Long_Integer;

   --  Sets the font ascent (number of pixels above the baseline).
   procedure Set_Cache_Ascent
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Ascent      : Float);

   --  Returns the font ascent (number of pixels above the baseline).
   function Get_Cache_Ascent
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Float;

   --  Sets the font descent (number of pixels below the baseline).
   procedure Set_Cache_Descent
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Descent     : Float);

   --  Returns the font descent (number of pixels below the baseline).
   function Get_Cache_Descent
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Float;

   --  Sets pixel offset of the underline below the baseline.
   procedure Set_Cache_Underline_Position
     (Self               : Godot.FontFile.FontFile;
      Cache_Index        : Integer;
      Size               : Integer;
      Underline_Position : Float);

   --  Returns pixel offset of the underline below the baseline.
   function Get_Cache_Underline_Position
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Float;

   --  Sets thickness of the underline in pixels.
   procedure Set_Cache_Underline_Thickness
     (Self                : Godot.FontFile.FontFile;
      Cache_Index         : Integer;
      Size                : Integer;
      Underline_Thickness : Float);

   --  Returns thickness of the underline in pixels.
   function Get_Cache_Underline_Thickness
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Float;

   --  Sets scaling factor of the color bitmap font.
   procedure Set_Cache_Scale
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Scale       : Float);

   --  Returns scaling factor of the color bitmap font.
   function Get_Cache_Scale
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Float;

   --  Returns number of textures used by font cache entry.
   function Get_Texture_Count
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i) return Integer;

   --  Removes all textures from font cache entry.
   --  Note: This function will not remove glyphs associated with the texture, use Remove_Glyph to remove them
   --  manually.
   procedure Clear_Textures
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i);

   --  Removes specified texture from the cache entry.
   --  Note: This function will not remove glyphs associated with the texture. Remove them manually using
   --  Remove_Glyph.
   procedure Remove_Texture
     (Self          : Godot.FontFile.FontFile;
      Cache_Index   : Integer;
      Size          : Godot.Vector2i;
      Texture_Index : Integer);

   --  Sets font cache texture image.
   procedure Set_Texture_Image
     (Self          : Godot.FontFile.FontFile;
      Cache_Index   : Integer;
      Size          : Godot.Vector2i;
      Texture_Index : Integer;
      Image_Value   : Godot.Image.Image'Class);

   --  Returns a copy of the font cache texture image.
   function Get_Texture_Image
     (Self          : Godot.FontFile.FontFile;
      Cache_Index   : Integer;
      Size          : Godot.Vector2i;
      Texture_Index : Integer) return Godot.Image.Image'Class;

   --  Sets array containing glyph packing data.
   procedure Set_Texture_Offsets
     (Self          : Godot.FontFile.FontFile;
      Cache_Index   : Integer;
      Size          : Godot.Vector2i;
      Texture_Index : Integer;
      Offset        : Godot.PackedInt32Array);

   --  Returns a copy of the array containing glyph packing data.
   function Get_Texture_Offsets
     (Self          : Godot.FontFile.FontFile;
      Cache_Index   : Integer;
      Size          : Godot.Vector2i;
      Texture_Index : Integer) return Godot.PackedInt32Array;

   --  Returns list of rendered glyphs in the cache entry.
   function Get_Glyph_List
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i) return Godot.PackedInt32Array;

   --  Removes all rendered glyph information from the cache entry.
   --  Note: This function will not remove textures associated with the glyphs, use Remove_Texture to remove them
   --  manually.
   procedure Clear_Glyphs
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i);

   --  Removes specified rendered glyph information from the cache entry.
   --  Note: This function will not remove textures associated with the glyphs, use Remove_Texture to remove them
   --  manually.
   procedure Remove_Glyph
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer);

   --  Sets glyph advance (offset of the next glyph).
   --  Note: Advance for glyphs outlines is the same as the base glyph advance and is not saved.
   procedure Set_Glyph_Advance
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Glyph       : Integer;
      Advance     : Godot.Vector2);

   --  Returns glyph advance (offset of the next glyph).
   --  Note: Advance for glyphs outlines is the same as the base glyph advance and is not saved.
   function Get_Glyph_Advance
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Glyph       : Integer) return Godot.Vector2;

   --  Sets glyph offset from the baseline.
   procedure Set_Glyph_Offset
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer;
      Offset      : Godot.Vector2);

   --  Returns glyph offset from the baseline.
   function Get_Glyph_Offset
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer) return Godot.Vector2;

   --  Sets glyph size.
   procedure Set_Glyph_Size
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer;
      Gl_Size     : Godot.Vector2);

   --  Returns glyph size.
   function Get_Glyph_Size
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer) return Godot.Vector2;

   --  Sets rectangle in the cache texture containing the glyph.
   procedure Set_Glyph_Uv_Rect
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer;
      Uv_Rect     : Godot.Rect2);

   --  Returns rectangle in the cache texture containing the glyph.
   function Get_Glyph_Uv_Rect
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer) return Godot.Rect2;

   --  Sets index of the cache texture containing the glyph.
   procedure Set_Glyph_Texture_Idx
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer;
      Texture_Idx : Integer);

   --  Returns index of the cache texture containing the glyph.
   function Get_Glyph_Texture_Idx
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer) return Integer;

   --  Returns list of the kerning overrides.
   --  Godot types: the result is Array[Vector2i].
   function Get_Kerning_List
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Godot.GArray;

   --  Removes all kerning overrides.
   procedure Clear_Kerning_Map
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer);

   --  Removes kerning override for the pair of glyphs.
   procedure Remove_Kerning
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Glyph_Pair  : Godot.Vector2i);

   --  Sets kerning for the pair of glyphs.
   procedure Set_Kerning
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Glyph_Pair  : Godot.Vector2i;
      Kerning     : Godot.Vector2);

   --  Returns kerning for the pair of glyphs.
   function Get_Kerning
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Glyph_Pair  : Godot.Vector2i) return Godot.Vector2;

   --  Renders the range of characters to the font cache texture.
   procedure Render_Range
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Start       : Wide_Wide_Character;
      End_Value   : Wide_Wide_Character);

   --  Renders specified glyph to the font cache texture.
   procedure Render_Glyph
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Index       : Integer);

   --  Adds override for Font.Is_Language_Supported.
   procedure Set_Language_Support_Override
     (Self      : Godot.FontFile.FontFile;
      Language  : Godot.GString;
      Supported : Boolean);

   --  Returns true if support override is enabled for the Language.
   function Get_Language_Support_Override (Self : Godot.FontFile.FontFile; Language : Godot.GString) return Boolean;

   --  Remove language support override.
   procedure Remove_Language_Support_Override (Self : Godot.FontFile.FontFile; Language : Godot.GString);

   --  Returns list of language support overrides.
   function Get_Language_Support_Overrides (Self : Godot.FontFile.FontFile) return Godot.PackedStringArray;

   --  Adds override for Font.Is_Script_Supported.
   procedure Set_Script_Support_Override
     (Self      : Godot.FontFile.FontFile;
      Script    : Godot.GString;
      Supported : Boolean);

   --  Returns true if support override is enabled for the Script.
   function Get_Script_Support_Override (Self : Godot.FontFile.FontFile; Script : Godot.GString) return Boolean;

   --  Removes script support override.
   procedure Remove_Script_Support_Override (Self : Godot.FontFile.FontFile; Script : Godot.GString);

   --  Returns list of script support overrides.
   function Get_Script_Support_Overrides (Self : Godot.FontFile.FontFile) return Godot.PackedStringArray;

   --  Font OpenType feature set override.
   procedure Set_Opentype_Feature_Overrides (Self : Godot.FontFile.FontFile; Overrides : Godot.Dictionary);

   --  Font OpenType feature set override.
   function Get_Opentype_Feature_Overrides (Self : Godot.FontFile.FontFile) return Godot.Dictionary;

   --  Returns the glyph index of a Char, optionally modified by the Variation_Selector.
   function Get_Glyph_Index
     (Self               : Godot.FontFile.FontFile;
      Size               : Integer;
      Char               : Wide_Wide_Character;
      Variation_Selector : Wide_Wide_Character) return Integer;

   --  Returns character code associated with Glyph_Index, or 0 if Glyph_Index is invalid. See Get_Glyph_Index.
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
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "FontFile", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.FontFile;
