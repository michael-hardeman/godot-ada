--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.TextServer;
with Godot.TextServerExtension;
with Interfaces;
with System;
limited with Godot.Image;

package Godot.TextServerDummy is

   --  A dummy text server that can't render text or manage fonts.
   --
   --  A dummy TextServer interface that doesn't do anything. Useful for freeing up memory when rendering text is
   --  not needed, as text servers are resource-intensive. It can also be used for performance comparisons in
   --  complex GUIs to check the impact of text rendering.
   --  A dummy text server is always available at the start of a project. Here's how to access it:
   --
   --    var dummy_text_server = TextServerManager.find_interface("Dummy")
   --    if dummy_text_server != null:
   --        TextServerManager.set_primary_interface(dummy_text_server)
   --        # If the other text servers are unneeded, they can be removed:
   --        for i in TextServerManager.get_interface_count():
   --            var text_server = TextServerManager.get_interface(i)
   --            if text_server != dummy_text_server:
   --                TextServerManager.remove_interface(text_server)
   --
   --  The command line argument --text-driver Dummy (case-sensitive) can be used to force the "Dummy" TextServer
   --  on any project.
   type TextServerDummy is new Godot.TextServerExtension.TextServerExtension with null record;

   --  A new TextServerDummy, like TextServerDummy.new () in GDScript.
   function Create return TextServerDummy'Class;

   --  Make Extended, an Ada type derived from TextServerDummy, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextServerDummy.TextServerDummy with private;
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
      --  Returns true if the server supports a feature. (Godot's _has_feature; in full:
      --  Godot.TextServerExtension.Extension)
      Has_Feature :
        access function
          (Self          : in out Extended;
           Feature_Value : Godot.TextServer.Feature)
          return Boolean := null;
      --  Returns the name of the server interface. (Godot's _get_name; in full:
      --  Godot.TextServerExtension.Extension)
      Get_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Returns the short name of the server interface. By convention, this should return a lowercase string
      --  that follows the snake_case naming scheme. (Godot's _get_short_name; in full:
      --  Godot.TextServerExtension.Extension)
      Get_Short_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Returns text server features, see TextServer.Feature. (Godot's _get_features; in full:
      --  Godot.TextServerExtension.Extension)
      Get_Features :
        access function
          (Self : in out Extended)
          return Long_Long_Integer := null;
      --  Frees an object created by this TextServer. (Godot's _free_rid; in full:
      --  Godot.TextServerExtension.Extension)
      Free_Rid :
        access procedure
          (Self      : in out Extended;
           Rid_Value : Godot.RID) := null;
      --  Returns true if Rid is valid resource owned by this text server. (Godot's _has; in full:
      --  Godot.TextServerExtension.Extension)
      Has :
        access function
          (Self      : in out Extended;
           Rid_Value : Godot.RID)
          return Boolean := null;
      --  Loads optional TextServer database (e.g. ICU break iterators and dictionaries). (Godot's
      --  _load_support_data; in full: Godot.TextServerExtension.Extension)
      Load_Support_Data :
        access function
          (Self     : in out Extended;
           Filename : Godot.GString)
          return Boolean := null;
      --  Returns default TextServer database (e.g. ICU break iterators and dictionaries) filename. (Godot's
      --  _get_support_data_filename; in full: Godot.TextServerExtension.Extension)
      Get_Support_Data_Filename :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Returns TextServer database (e.g. ICU break iterators and dictionaries) description. (Godot's
      --  _get_support_data_info; in full: Godot.TextServerExtension.Extension)
      Get_Support_Data_Info :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Saves optional TextServer database (e.g. ICU break iterators and dictionaries) to the file. (Godot's
      --  _save_support_data; in full: Godot.TextServerExtension.Extension)
      Save_Support_Data :
        access function
          (Self     : in out Extended;
           Filename : Godot.GString)
          return Boolean := null;
      --  Returns default TextServer database (e.g. ICU break iterators and dictionaries). (Godot's
      --  _get_support_data; in full: Godot.TextServerExtension.Extension)
      Get_Support_Data :
        access function
          (Self : in out Extended)
          return Godot.PackedByteArray := null;
      --  Returns true if the locale requires text server support data for line/word breaking. (Godot's
      --  _is_locale_using_support_data; in full: Godot.TextServerExtension.Extension)
      Is_Locale_Using_Support_Data :
        access function
          (Self   : in out Extended;
           Locale : Godot.GString)
          return Boolean := null;
      --  Returns true if locale is right-to-left. (Godot's _is_locale_right_to_left; in full:
      --  Godot.TextServerExtension.Extension)
      Is_Locale_Right_To_Left :
        access function
          (Self   : in out Extended;
           Locale : Godot.GString)
          return Boolean := null;
      --  Converts the given readable name of a feature, variation, script, or language to an OpenType tag.
      --  (Godot's _name_to_tag; in full: Godot.TextServerExtension.Extension)
      Name_To_Tag :
        access function
          (Self : in out Extended;
           Name : Godot.GString)
          return Long_Long_Integer := null;
      --  Converts the given OpenType tag to the readable name of a feature, variation, script, or language.
      --  (Godot's _tag_to_name; in full: Godot.TextServerExtension.Extension)
      Tag_To_Name :
        access function
          (Self : in out Extended;
           Tag  : Long_Long_Integer)
          return Godot.GString := null;
      --  Creates a new, empty font cache entry resource. (Godot's _create_font; in full:
      --  Godot.TextServerExtension.Extension)
      Create_Font :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Optional, implement if font supports extra spacing or baseline offset. (Godot's
      --  _create_font_linked_variation; in full: Godot.TextServerExtension.Extension)
      Create_Font_Linked_Variation :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.RID := null;
      --  Sets font source data, e.g contents of the dynamic font source file. (Godot's _font_set_data; in
      --  full: Godot.TextServerExtension.Extension)
      Font_Set_Data :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Data     : Godot.PackedByteArray) := null;
      --  Sets pointer to the font source data, e.g contents of the dynamic font source file. (Godot's
      --  _font_set_data_ptr; in full: Godot.TextServerExtension.Extension)
      Font_Set_Data_Ptr :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Data_Ptr  : System.Address;
           Data_Size : Long_Long_Integer) := null;
      --  Returns true if the font data is valid. (Godot's _font_validate; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Validate :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := null;
      --  Sets an active face index in the TrueType / OpenType collection. (Godot's _font_set_face_index; in
      --  full: Godot.TextServerExtension.Extension)
      Font_Set_Face_Index :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Face_Index : Long_Long_Integer) := null;
      --  Returns an active face index in the TrueType / OpenType collection. (Godot's _font_get_face_index;
      --  in full: Godot.TextServerExtension.Extension)
      Font_Get_Face_Index :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      --  Returns number of faces in the TrueType / OpenType collection. (Godot's _font_get_face_count; in
      --  full: Godot.TextServerExtension.Extension)
      Font_Get_Face_Count :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      --  Sets the font style flags. (Godot's _font_set_style; in full: Godot.TextServerExtension.Extension)
      Font_Set_Style :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Style    : Godot.TextServer.FontStyle) := null;
      --  Returns font style flags. (Godot's _font_get_style; in full: Godot.TextServerExtension.Extension)
      Font_Get_Style :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.FontStyle := null;
      --  Sets the font family name. (Godot's _font_set_name; in full: Godot.TextServerExtension.Extension)
      Font_Set_Name :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Name     : Godot.GString) := null;
      --  Returns font family name. (Godot's _font_get_name; in full: Godot.TextServerExtension.Extension)
      Font_Get_Name :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GString := null;
      --  Returns Dictionary with OpenType font name strings (localized font names, version, description,
      --  license information, sample text, etc.). (Godot's _font_get_ot_name_strings; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Ot_Name_Strings :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary := null;
      --  Sets the font style name. (Godot's _font_set_style_name; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Style_Name :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Name_Style : Godot.GString) := null;
      --  Returns font style name. (Godot's _font_get_style_name; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Style_Name :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GString := null;
      --  Sets weight (boldness) of the font. A value in the 100...999 range, normal font weight is 400, bold
      --  font weight is 700. (Godot's _font_set_weight; in full: Godot.TextServerExtension.Extension)
      Font_Set_Weight :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Weight   : Long_Long_Integer) := null;
      --  Returns weight (boldness) of the font. A value in the 100...999 range, normal font weight is 400,
      --  bold font weight is 700. (Godot's _font_get_weight; in full: Godot.TextServerExtension.Extension)
      Font_Get_Weight :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      --  Sets font stretch amount, compared to a normal width. A percentage value between 50% and 200%.
      --  (Godot's _font_set_stretch; in full: Godot.TextServerExtension.Extension)
      Font_Set_Stretch :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Stretch  : Long_Long_Integer) := null;
      --  Returns font stretch amount, compared to a normal width. A percentage value between 50% and 200%.
      --  (Godot's _font_get_stretch; in full: Godot.TextServerExtension.Extension)
      Font_Get_Stretch :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      --  Sets font anti-aliasing mode. (Godot's _font_set_antialiasing; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Antialiasing :
        access procedure
          (Self         : in out Extended;
           Font_Rid     : Godot.RID;
           Antialiasing : Godot.TextServer.FontAntialiasing) := null;
      --  Returns font anti-aliasing mode. (Godot's _font_get_antialiasing; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Antialiasing :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.FontAntialiasing := null;
      --  If set to true, embedded font bitmap loading is disabled. (Godot's
      --  _font_set_disable_embedded_bitmaps; in full: Godot.TextServerExtension.Extension)
      Font_Set_Disable_Embedded_Bitmaps :
        access procedure
          (Self                     : in out Extended;
           Font_Rid                 : Godot.RID;
           Disable_Embedded_Bitmaps : Boolean) := null;
      --  Returns whether the font's embedded bitmap loading is disabled. (Godot's
      --  _font_get_disable_embedded_bitmaps; in full: Godot.TextServerExtension.Extension)
      Font_Get_Disable_Embedded_Bitmaps :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := null;
      --  If set to true font texture mipmap generation is enabled. (Godot's _font_set_generate_mipmaps; in
      --  full: Godot.TextServerExtension.Extension)
      Font_Set_Generate_Mipmaps :
        access procedure
          (Self             : in out Extended;
           Font_Rid         : Godot.RID;
           Generate_Mipmaps : Boolean) := null;
      --  Returns true if font texture mipmap generation is enabled. (Godot's _font_get_generate_mipmaps; in
      --  full: Godot.TextServerExtension.Extension)
      Font_Get_Generate_Mipmaps :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := null;
      --  If set to true, glyphs of all sizes are rendered using single multichannel signed distance field
      --  generated from the dynamic font vector data. MSDF rendering allows displaying the font at any
      --  scaling factor without blurriness, and without incurring a CPU cost when the font size changes
      --  (since the font no longer needs to be rasterized on the CPU). As a downside, font hinting is not
      --  available with MSDF. The lack of font hinting may result in less crisp and less readable fonts at
      --  small sizes. (Godot's _font_set_multichannel_signed_distance_field; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Multichannel_Signed_Distance_Field :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Msdf     : Boolean) := null;
      --  Returns true if glyphs of all sizes are rendered using single multichannel signed distance field
      --  generated from the dynamic font vector data. (Godot's _font_is_multichannel_signed_distance_field;
      --  in full: Godot.TextServerExtension.Extension)
      Font_Is_Multichannel_Signed_Distance_Field :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := null;
      --  Sets the width of the range around the shape between the minimum and maximum representable signed
      --  distance. (Godot's _font_set_msdf_pixel_range; in full: Godot.TextServerExtension.Extension)
      Font_Set_Msdf_Pixel_Range :
        access procedure
          (Self             : in out Extended;
           Font_Rid         : Godot.RID;
           Msdf_Pixel_Range : Long_Long_Integer) := null;
      --  Returns the width of the range around the shape between the minimum and maximum representable signed
      --  distance. (Godot's _font_get_msdf_pixel_range; in full: Godot.TextServerExtension.Extension)
      Font_Get_Msdf_Pixel_Range :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      --  Sets source font size used to generate MSDF textures. (Godot's _font_set_msdf_size; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Msdf_Size :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Msdf_Size : Long_Long_Integer) := null;
      --  Returns source font size used to generate MSDF textures. (Godot's _font_get_msdf_size; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Msdf_Size :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      --  Sets bitmap font fixed size. If set to value greater than zero, same cache entry will be used for
      --  all font sizes. (Godot's _font_set_fixed_size; in full: Godot.TextServerExtension.Extension)
      Font_Set_Fixed_Size :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Fixed_Size : Long_Long_Integer) := null;
      --  Returns bitmap font fixed size. (Godot's _font_get_fixed_size; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Fixed_Size :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      --  Sets bitmap font scaling mode. This property is used only if fixed_size is greater than zero.
      --  (Godot's _font_set_fixed_size_scale_mode; in full: Godot.TextServerExtension.Extension)
      Font_Set_Fixed_Size_Scale_Mode :
        access procedure
          (Self                  : in out Extended;
           Font_Rid              : Godot.RID;
           Fixed_Size_Scale_Mode : Godot.TextServer.FixedSizeScaleMode) := null;
      --  Returns bitmap font scaling mode. (Godot's _font_get_fixed_size_scale_mode; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Fixed_Size_Scale_Mode :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.FixedSizeScaleMode := null;
      --  If set to true, system fonts can be automatically used as fallbacks. (Godot's
      --  _font_set_allow_system_fallback; in full: Godot.TextServerExtension.Extension)
      Font_Set_Allow_System_Fallback :
        access procedure
          (Self                  : in out Extended;
           Font_Rid              : Godot.RID;
           Allow_System_Fallback : Boolean) := null;
      --  Returns true if system fonts can be automatically used as fallbacks. (Godot's
      --  _font_is_allow_system_fallback; in full: Godot.TextServerExtension.Extension)
      Font_Is_Allow_System_Fallback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := null;
      --  Frees all automatically loaded system fonts. (Godot's _font_clear_system_fallback_cache; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Clear_System_Fallback_Cache :
        access procedure
          (Self : in out Extended) := null;
      --  If set to true auto-hinting is preferred over font built-in hinting. (Godot's
      --  _font_set_force_autohinter; in full: Godot.TextServerExtension.Extension)
      Font_Set_Force_Autohinter :
        access procedure
          (Self             : in out Extended;
           Font_Rid         : Godot.RID;
           Force_Autohinter : Boolean) := null;
      --  Returns true if auto-hinting is supported and preferred over font built-in hinting. (Godot's
      --  _font_is_force_autohinter; in full: Godot.TextServerExtension.Extension)
      Font_Is_Force_Autohinter :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := null;
      --  If set to true, color modulation is applied when drawing colored glyphs, otherwise it's applied to
      --  the monochrome glyphs only. (Godot's _font_set_modulate_color_glyphs; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Modulate_Color_Glyphs :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Modulate : Boolean) := null;
      --  Returns true if color modulation is applied when drawing the font's colored glyphs. (Godot's
      --  _font_is_modulate_color_glyphs; in full: Godot.TextServerExtension.Extension)
      Font_Is_Modulate_Color_Glyphs :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := null;
      --  Returns the number of predefined color palettes. Palette contains all colors used to render font
      --  glyphs. Each palette has the same number of colors. (Godot's _font_get_palette_count; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Palette_Count :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      --  Returns the name of the predefined color palette at Index. Palette contains all colors used to
      --  render font glyphs. Each palette has the same number of colors. (Godot's _font_get_palette_name; in
      --  full: Godot.TextServerExtension.Extension)
      Font_Get_Palette_Name :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Index    : Long_Long_Integer)
          return Godot.GString := null;
      --  Returns the array in the predefined color palette at Index. Palette contains all colors used to
      --  render font glyphs. Each palette has the same number of colors. Colors can be overridden using
      --  Font_Set_Palette_Custom_Colors. (Godot's _font_get_palette_colors; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Palette_Colors :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Index    : Long_Long_Integer)
          return Godot.PackedColorArray := null;
      --  Sets array of custom colors to override predefined palette. Set to empty array to reset overrides.
      --  Use Color(0, 0, 0, 0), to keep predefined palette color at specific position. (Godot's
      --  _font_set_palette_custom_colors; in full: Godot.TextServerExtension.Extension)
      Font_Set_Palette_Custom_Colors :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Colors   : Godot.PackedColorArray) := null;
      --  Returns array of custom colors to override predefined palette. (Godot's
      --  _font_get_palette_custom_colors; in full: Godot.TextServerExtension.Extension)
      Font_Get_Palette_Custom_Colors :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.PackedColorArray := null;
      --  Returns used palette index. (Godot's _font_get_used_palette; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Used_Palette :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      --  Sets used palette index. (Godot's _font_set_used_palette; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Used_Palette :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Index    : Long_Long_Integer) := null;
      --  Sets font hinting mode. Used by dynamic fonts only. (Godot's _font_set_hinting; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Hinting :
        access procedure
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Hinting_Value : Godot.TextServer.Hinting) := null;
      --  Returns the font hinting mode. Used by dynamic fonts only. (Godot's _font_get_hinting; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Hinting :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.Hinting := null;
      --  Sets font subpixel glyph positioning mode. (Godot's _font_set_subpixel_positioning; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Subpixel_Positioning :
        access procedure
          (Self                 : in out Extended;
           Font_Rid             : Godot.RID;
           Subpixel_Positioning : Godot.TextServer.SubpixelPositioning) := null;
      --  Returns font subpixel glyph positioning mode. (Godot's _font_get_subpixel_positioning; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Subpixel_Positioning :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.SubpixelPositioning := null;
      --  Sets glyph position rounding behavior. If set to true, when aligning glyphs to the pixel boundaries
      --  rounding remainders are accumulated to ensure more uniform glyph distribution. This setting has no
      --  effect if subpixel positioning is enabled. (Godot's _font_set_keep_rounding_remainders; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Keep_Rounding_Remainders :
        access procedure
          (Self                     : in out Extended;
           Font_Rid                 : Godot.RID;
           Keep_Rounding_Remainders : Boolean) := null;
      --  Returns glyph position rounding behavior. If set to true, when aligning glyphs to the pixel
      --  boundaries rounding remainders are accumulated to ensure more uniform glyph distribution. This
      --  setting has no effect if subpixel positioning is enabled. (Godot's
      --  _font_get_keep_rounding_remainders; in full: Godot.TextServerExtension.Extension)
      Font_Get_Keep_Rounding_Remainders :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := null;
      --  Sets font embolden strength. If Strength is not equal to zero, emboldens the font outlines. Negative
      --  values reduce the outline thickness. (Godot's _font_set_embolden; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Embolden :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Strength : Long_Float) := null;
      --  Returns font embolden strength. (Godot's _font_get_embolden; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Embolden :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Float := null;
      --  Sets the spacing for Spacing to Value in pixels (not relative to the font size). (Godot's
      --  _font_set_spacing; in full: Godot.TextServerExtension.Extension)
      Font_Set_Spacing :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Spacing  : Godot.TextServer.SpacingType;
           Value    : Long_Long_Integer) := null;
      --  Returns the spacing for Spacing in pixels (not relative to the font size). (Godot's
      --  _font_get_spacing; in full: Godot.TextServerExtension.Extension)
      Font_Get_Spacing :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Spacing  : Godot.TextServer.SpacingType)
          return Long_Long_Integer := null;
      --  Sets extra baseline offset (as a fraction of font height). (Godot's _font_set_baseline_offset; in
      --  full: Godot.TextServerExtension.Extension)
      Font_Set_Baseline_Offset :
        access procedure
          (Self            : in out Extended;
           Font_Rid        : Godot.RID;
           Baseline_Offset : Long_Float) := null;
      --  Returns extra baseline offset (as a fraction of font height). (Godot's _font_get_baseline_offset; in
      --  full: Godot.TextServerExtension.Extension)
      Font_Get_Baseline_Offset :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Float := null;
      --  Sets 2D transform, applied to the font outlines, can be used for slanting, flipping, and rotating
      --  glyphs. (Godot's _font_set_transform; in full: Godot.TextServerExtension.Extension)
      Font_Set_Transform :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Transform : Godot.Transform2D) := null;
      --  Returns 2D transform applied to the font outlines. (Godot's _font_get_transform; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Transform :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Transform2D := null;
      --  Sets variation coordinates for the specified font cache entry. (Godot's
      --  _font_set_variation_coordinates; in full: Godot.TextServerExtension.Extension)
      Font_Set_Variation_Coordinates :
        access procedure
          (Self                  : in out Extended;
           Font_Rid              : Godot.RID;
           Variation_Coordinates : Godot.Dictionary) := null;
      --  Returns variation coordinates for the specified font cache entry. (Godot's
      --  _font_get_variation_coordinates; in full: Godot.TextServerExtension.Extension)
      Font_Get_Variation_Coordinates :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary := null;
      --  If set to a positive value, overrides the oversampling factor of the viewport this font is used in.
      --  See Viewport.oversampling. This value doesn't override the [code skip-lint]oversampling[/code]
      --  parameter of [code skip-lint]draw_*[/code] methods. Used by dynamic fonts only. (Godot's
      --  _font_set_oversampling; in full: Godot.TextServerExtension.Extension)
      Font_Set_Oversampling :
        access procedure
          (Self         : in out Extended;
           Font_Rid     : Godot.RID;
           Oversampling : Long_Float) := null;
      --  Returns oversampling factor override. If set to a positive value, overrides the oversampling factor
      --  of the viewport this font is used in. See Viewport.oversampling. This value doesn't override the
      --  [code skip-lint]oversampling[/code] parameter of [code skip-lint]draw_*[/code] methods. Used by
      --  dynamic fonts only. (Godot's _font_get_oversampling; in full: Godot.TextServerExtension.Extension)
      Font_Get_Oversampling :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Float := null;
      --  Returns list of the font sizes in the cache. Each size is Vector2i with font size and outline size.
      --  (Godot's _font_get_size_cache_list; in full: Godot.TextServerExtension.Extension)
      Font_Get_Size_Cache_List :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GArray := null;
      --  Removes all font sizes from the cache entry. (Godot's _font_clear_size_cache; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Clear_Size_Cache :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID) := null;
      --  Removes specified font size from the cache entry. (Godot's _font_remove_size_cache; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Remove_Size_Cache :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i) := null;
      --  Returns font cache information, each entry contains the following fields: Vector2i size_px - font
      --  size in pixels, float viewport_oversampling - viewport oversampling factor, int glyphs - number of
      --  rendered glyphs, int textures - number of used textures, int textures_size - size of texture data in
      --  bytes. (Godot's _font_get_size_cache_info; in full: Godot.TextServerExtension.Extension)
      Font_Get_Size_Cache_Info :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GArray := null;
      --  Sets the font ascent (number of pixels above the baseline). (Godot's _font_set_ascent; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Ascent :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Ascent   : Long_Float) := null;
      --  Returns the font ascent (number of pixels above the baseline). (Godot's _font_get_ascent; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Ascent :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float := null;
      --  Sets the font descent (number of pixels below the baseline). (Godot's _font_set_descent; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Descent :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Descent  : Long_Float) := null;
      --  Returns the font descent (number of pixels below the baseline). (Godot's _font_get_descent; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Descent :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float := null;
      --  Sets pixel offset of the underline below the baseline. (Godot's _font_set_underline_position; in
      --  full: Godot.TextServerExtension.Extension)
      Font_Set_Underline_Position :
        access procedure
          (Self               : in out Extended;
           Font_Rid           : Godot.RID;
           Size               : Long_Long_Integer;
           Underline_Position : Long_Float) := null;
      --  Returns pixel offset of the underline below the baseline. (Godot's _font_get_underline_position; in
      --  full: Godot.TextServerExtension.Extension)
      Font_Get_Underline_Position :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float := null;
      --  Sets thickness of the underline in pixels. (Godot's _font_set_underline_thickness; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Underline_Thickness :
        access procedure
          (Self                : in out Extended;
           Font_Rid            : Godot.RID;
           Size                : Long_Long_Integer;
           Underline_Thickness : Long_Float) := null;
      --  Returns thickness of the underline in pixels. (Godot's _font_get_underline_thickness; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Underline_Thickness :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float := null;
      --  Sets scaling factor of the color bitmap font. (Godot's _font_set_scale; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Scale :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Scale    : Long_Float) := null;
      --  Returns scaling factor of the color bitmap font. (Godot's _font_get_scale; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Scale :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float := null;
      --  Returns number of textures used by font cache entry. (Godot's _font_get_texture_count; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Texture_Count :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i)
          return Long_Long_Integer := null;
      --  Removes all textures from font cache entry. (Godot's _font_clear_textures; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Clear_Textures :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i) := null;
      --  Removes specified texture from the cache entry. (Godot's _font_remove_texture; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Remove_Texture :
        access procedure
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer) := null;
      --  Sets font cache texture image data. (Godot's _font_set_texture_image; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Texture_Image :
        access procedure
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer;
           Image_Value   : Godot.Image.Image'Class) := null;
      --  Returns font cache texture image data. (Godot's _font_get_texture_image; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Texture_Image :
        access function
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer)
          return Godot.Image.Image'Class := null;
      --  Sets array containing glyph packing data. (Godot's _font_set_texture_offsets; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Texture_Offsets :
        access procedure
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer;
           Offset        : Godot.PackedInt32Array) := null;
      --  Returns array containing glyph packing data. (Godot's _font_get_texture_offsets; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Texture_Offsets :
        access function
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer)
          return Godot.PackedInt32Array := null;
      --  Returns list of rendered glyphs in the cache entry. (Godot's _font_get_glyph_list; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Glyph_List :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i)
          return Godot.PackedInt32Array := null;
      --  Removes all rendered glyph information from the cache entry. (Godot's _font_clear_glyphs; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Clear_Glyphs :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i) := null;
      --  Removes specified rendered glyph information from the cache entry. (Godot's _font_remove_glyph; in
      --  full: Godot.TextServerExtension.Extension)
      Font_Remove_Glyph :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer) := null;
      --  Returns glyph advance (offset of the next glyph). (Godot's _font_get_glyph_advance; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Glyph_Advance :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Glyph    : Long_Long_Integer)
          return Godot.Vector2 := null;
      --  Sets glyph advance (offset of the next glyph). (Godot's _font_set_glyph_advance; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Glyph_Advance :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Glyph    : Long_Long_Integer;
           Advance  : Godot.Vector2) := null;
      --  Returns glyph offset from the baseline. (Godot's _font_get_glyph_offset; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Glyph_Offset :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.Vector2 := null;
      --  Sets glyph offset from the baseline. (Godot's _font_set_glyph_offset; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Glyph_Offset :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer;
           Offset   : Godot.Vector2) := null;
      --  Returns size of the glyph. (Godot's _font_get_glyph_size; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Glyph_Size :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.Vector2 := null;
      --  Sets size of the glyph. (Godot's _font_set_glyph_size; in full: Godot.TextServerExtension.Extension)
      Font_Set_Glyph_Size :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer;
           Gl_Size  : Godot.Vector2) := null;
      --  Returns rectangle in the cache texture containing the glyph. (Godot's _font_get_glyph_uv_rect; in
      --  full: Godot.TextServerExtension.Extension)
      Font_Get_Glyph_Uv_Rect :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.Rect2 := null;
      --  Sets rectangle in the cache texture containing the glyph. (Godot's _font_set_glyph_uv_rect; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Glyph_Uv_Rect :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer;
           Uv_Rect  : Godot.Rect2) := null;
      --  Returns index of the cache texture containing the glyph. (Godot's _font_get_glyph_texture_idx; in
      --  full: Godot.TextServerExtension.Extension)
      Font_Get_Glyph_Texture_Idx :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Long_Long_Integer := null;
      --  Sets index of the cache texture containing the glyph. (Godot's _font_set_glyph_texture_idx; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Glyph_Texture_Idx :
        access procedure
          (Self        : in out Extended;
           Font_Rid    : Godot.RID;
           Size        : Godot.Vector2i;
           Glyph       : Long_Long_Integer;
           Texture_Idx : Long_Long_Integer) := null;
      --  Returns resource ID of the cache texture containing the glyph. (Godot's _font_get_glyph_texture_rid;
      --  in full: Godot.TextServerExtension.Extension)
      Font_Get_Glyph_Texture_Rid :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.RID := null;
      --  Returns size of the cache texture containing the glyph. (Godot's _font_get_glyph_texture_size; in
      --  full: Godot.TextServerExtension.Extension)
      Font_Get_Glyph_Texture_Size :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.Vector2 := null;
      --  Returns outline contours of the glyph. (Godot's _font_get_glyph_contours; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Glyph_Contours :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Index    : Long_Long_Integer)
          return Godot.Dictionary := null;
      --  Returns list of the kerning overrides. (Godot's _font_get_kerning_list; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Kerning_List :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Godot.GArray := null;
      --  Removes all kerning overrides. (Godot's _font_clear_kerning_map; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Clear_Kerning_Map :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer) := null;
      --  Removes kerning override for the pair of glyphs. (Godot's _font_remove_kerning; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Remove_Kerning :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Size       : Long_Long_Integer;
           Glyph_Pair : Godot.Vector2i) := null;
      --  Sets kerning for the pair of glyphs. (Godot's _font_set_kerning; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Kerning :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Size       : Long_Long_Integer;
           Glyph_Pair : Godot.Vector2i;
           Kerning    : Godot.Vector2) := null;
      --  Returns kerning for the pair of glyphs. (Godot's _font_get_kerning; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Kerning :
        access function
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Size       : Long_Long_Integer;
           Glyph_Pair : Godot.Vector2i)
          return Godot.Vector2 := null;
      --  Returns the glyph index of a Char, optionally modified by the Variation_Selector. (Godot's
      --  _font_get_glyph_index; in full: Godot.TextServerExtension.Extension)
      Font_Get_Glyph_Index :
        access function
          (Self               : in out Extended;
           Font_Rid           : Godot.RID;
           Size               : Long_Long_Integer;
           Char               : Long_Long_Integer;
           Variation_Selector : Long_Long_Integer)
          return Long_Long_Integer := null;
      --  Returns character code associated with Glyph_Index, or 0 if Glyph_Index is invalid. (Godot's
      --  _font_get_char_from_glyph_index; in full: Godot.TextServerExtension.Extension)
      Font_Get_Char_From_Glyph_Index :
        access function
          (Self        : in out Extended;
           Font_Rid    : Godot.RID;
           Size        : Long_Long_Integer;
           Glyph_Index : Long_Long_Integer)
          return Long_Long_Integer := null;
      --  Returns true if a Unicode Char is available in the font. (Godot's _font_has_char; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Has_Char :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Char     : Long_Long_Integer)
          return Boolean := null;
      --  Returns a string containing all the characters available in the font. (Godot's
      --  _font_get_supported_chars; in full: Godot.TextServerExtension.Extension)
      Font_Get_Supported_Chars :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GString := null;
      --  Returns an array containing all glyph indices in the font. (Godot's _font_get_supported_glyphs; in
      --  full: Godot.TextServerExtension.Extension)
      Font_Get_Supported_Glyphs :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.PackedInt32Array := null;
      --  Renders the range of characters to the font cache texture. (Godot's _font_render_range; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Render_Range :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Size      : Godot.Vector2i;
           Start     : Long_Long_Integer;
           End_Value : Long_Long_Integer) := null;
      --  Renders specified glyph to the font cache texture. (Godot's _font_render_glyph; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Render_Glyph :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Index    : Long_Long_Integer) := null;
      --  Draws single glyph into a canvas item at the position, using Font_Rid at the size Size. If
      --  Oversampling is greater than zero, it is used as font oversampling factor, otherwise viewport
      --  oversampling settings are used. (Godot's _font_draw_glyph; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Draw_Glyph :
        access procedure
          (Self         : in out Extended;
           Font_Rid     : Godot.RID;
           Canvas       : Godot.RID;
           Size         : Long_Long_Integer;
           Pos          : Godot.Vector2;
           Index        : Long_Long_Integer;
           Color_Value  : Godot.Color;
           Oversampling : Float) := null;
      --  Draws single glyph outline of size Outline_Size into a canvas item at the position, using Font_Rid
      --  at the size Size. If Oversampling is greater than zero, it is used as font oversampling factor,
      --  otherwise viewport oversampling settings are used. (Godot's _font_draw_glyph_outline; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Draw_Glyph_Outline :
        access procedure
          (Self         : in out Extended;
           Font_Rid     : Godot.RID;
           Canvas       : Godot.RID;
           Size         : Long_Long_Integer;
           Outline_Size : Long_Long_Integer;
           Pos          : Godot.Vector2;
           Index        : Long_Long_Integer;
           Color_Value  : Godot.Color;
           Oversampling : Float) := null;
      --  Returns true if the font supports the given language (as a ISO 639
      --  (https://en.wikipedia.org/wiki/ISO_639-1) code). (Godot's _font_is_language_supported; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Is_Language_Supported :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Language : Godot.GString)
          return Boolean := null;
      --  Adds override for Font_Is_Language_Supported. (Godot's _font_set_language_support_override; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Language_Support_Override :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Language  : Godot.GString;
           Supported : Boolean) := null;
      --  Returns true if support override is enabled for the Language. (Godot's
      --  _font_get_language_support_override; in full: Godot.TextServerExtension.Extension)
      Font_Get_Language_Support_Override :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Language : Godot.GString)
          return Boolean := null;
      --  Remove language support override. (Godot's _font_remove_language_support_override; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Remove_Language_Support_Override :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Language : Godot.GString) := null;
      --  Returns list of language support overrides. (Godot's _font_get_language_support_overrides; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Language_Support_Overrides :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.PackedStringArray := null;
      --  Returns true if the font supports the given script (as a ISO 15924
      --  (https://en.wikipedia.org/wiki/ISO_15924) code). (Godot's _font_is_script_supported; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Is_Script_Supported :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Script   : Godot.GString)
          return Boolean := null;
      --  Adds override for Font_Is_Script_Supported. (Godot's _font_set_script_support_override; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Script_Support_Override :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Script    : Godot.GString;
           Supported : Boolean) := null;
      --  Returns true if support override is enabled for the Script. (Godot's
      --  _font_get_script_support_override; in full: Godot.TextServerExtension.Extension)
      Font_Get_Script_Support_Override :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Script   : Godot.GString)
          return Boolean := null;
      --  Removes script support override. (Godot's _font_remove_script_support_override; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Remove_Script_Support_Override :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Script   : Godot.GString) := null;
      --  Returns list of script support overrides. (Godot's _font_get_script_support_overrides; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Script_Support_Overrides :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.PackedStringArray := null;
      --  Sets font OpenType feature set override. (Godot's _font_set_opentype_feature_overrides; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Set_Opentype_Feature_Overrides :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Overrides : Godot.Dictionary) := null;
      --  Returns font OpenType feature set override. (Godot's _font_get_opentype_feature_overrides; in full:
      --  Godot.TextServerExtension.Extension)
      Font_Get_Opentype_Feature_Overrides :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary := null;
      --  Returns the dictionary of the supported OpenType features. (Godot's _font_supported_feature_list; in
      --  full: Godot.TextServerExtension.Extension)
      Font_Supported_Feature_List :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary := null;
      --  Returns the dictionary of the supported OpenType variation coordinates. (Godot's
      --  _font_supported_variation_list; in full: Godot.TextServerExtension.Extension)
      Font_Supported_Variation_List :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary := null;
      --  Returns the font oversampling factor, shared by all fonts in the TextServer. (Godot's
      --  _font_get_global_oversampling; in full: Godot.TextServerExtension.Extension)
      Font_Get_Global_Oversampling :
        access function
          (Self : in out Extended)
          return Long_Float := null;
      --  Sets oversampling factor, shared by all font in the TextServer. (Godot's
      --  _font_set_global_oversampling; in full: Godot.TextServerExtension.Extension)
      Font_Set_Global_Oversampling :
        access procedure
          (Self         : in out Extended;
           Oversampling : Long_Float) := null;
      --  Increases the reference count of the specified oversampling level. This method is called by
      --  Viewport, and should not be used directly. (Godot's _reference_oversampling_level; in full:
      --  Godot.TextServerExtension.Extension)
      Reference_Oversampling_Level :
        access procedure
          (Self         : in out Extended;
           Oversampling : Long_Float) := null;
      --  Decreases the reference count of the specified oversampling level, and frees the font cache for
      --  oversampling level when the reference count reaches zero. This method is called by Viewport, and
      --  should not be used directly. (Godot's _unreference_oversampling_level; in full:
      --  Godot.TextServerExtension.Extension)
      Unreference_Oversampling_Level :
        access procedure
          (Self         : in out Extended;
           Oversampling : Long_Float) := null;
      --  Returns size of the replacement character (box with character hexadecimal code that is drawn in
      --  place of invalid characters). (Godot's _get_hex_code_box_size; in full:
      --  Godot.TextServerExtension.Extension)
      Get_Hex_Code_Box_Size :
        access function
          (Self  : in out Extended;
           Size  : Long_Long_Integer;
           Index : Long_Long_Integer)
          return Godot.Vector2 := null;
      --  Draws box displaying character hexadecimal code. (Godot's _draw_hex_code_box; in full:
      --  Godot.TextServerExtension.Extension)
      Draw_Hex_Code_Box :
        access procedure
          (Self        : in out Extended;
           Canvas      : Godot.RID;
           Size        : Long_Long_Integer;
           Pos         : Godot.Vector2;
           Index       : Long_Long_Integer;
           Color_Value : Godot.Color) := null;
      --  Creates a new buffer for complex text layout, with the given Direction and Orientation. (Godot's
      --  _create_shaped_text; in full: Godot.TextServerExtension.Extension)
      Create_Shaped_Text :
        access function
          (Self              : in out Extended;
           Direction_Value   : Godot.TextServer.Direction;
           Orientation_Value : Godot.TextServer.Orientation)
          return Godot.RID := null;
      --  Clears text buffer (removes text and inline objects). (Godot's _shaped_text_clear; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Clear :
        access procedure
          (Self   : in out Extended;
           Shaped : Godot.RID) := null;
      --  Duplicates shaped text buffer. (Godot's _shaped_text_duplicate; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Duplicate :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.RID := null;
      --  Sets desired text direction. If set to TextServer.DIRECTION_AUTO, direction will be detected based
      --  on the buffer contents and current locale. (Godot's _shaped_text_set_direction; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Set_Direction :
        access procedure
          (Self            : in out Extended;
           Shaped          : Godot.RID;
           Direction_Value : Godot.TextServer.Direction) := null;
      --  Returns direction of the text. (Godot's _shaped_text_get_direction; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Direction :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.TextServer.Direction := null;
      --  Returns direction of the text, inferred by the BiDi algorithm. (Godot's
      --  _shaped_text_get_inferred_direction; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Inferred_Direction :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.TextServer.Direction := null;
      --  Overrides BiDi for the structured text. (Godot's _shaped_text_set_bidi_override; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Set_Bidi_Override :
        access procedure
          (Self     : in out Extended;
           Shaped   : Godot.RID;
           Override : Godot.GArray) := null;
      --  Sets custom punctuation character list, used for word breaking. If set to empty string, server
      --  defaults are used. (Godot's _shaped_text_set_custom_punctuation; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Set_Custom_Punctuation :
        access procedure
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Punct  : Godot.GString) := null;
      --  Returns custom punctuation character list, used for word breaking. If set to empty string, server
      --  defaults are used. (Godot's _shaped_text_get_custom_punctuation; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Custom_Punctuation :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.GString := null;
      --  Sets ellipsis character used for text clipping. (Godot's _shaped_text_set_custom_ellipsis; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Set_Custom_Ellipsis :
        access procedure
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Char   : Long_Long_Integer) := null;
      --  Returns ellipsis character used for text clipping. (Godot's _shaped_text_get_custom_ellipsis; in
      --  full: Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Custom_Ellipsis :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := null;
      --  Sets desired text orientation. (Godot's _shaped_text_set_orientation; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Set_Orientation :
        access procedure
          (Self              : in out Extended;
           Shaped            : Godot.RID;
           Orientation_Value : Godot.TextServer.Orientation) := null;
      --  Returns text orientation. (Godot's _shaped_text_get_orientation; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Orientation :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.TextServer.Orientation := null;
      --  If set to true text buffer will display invalid characters as hexadecimal codes, otherwise nothing
      --  is displayed. (Godot's _shaped_text_set_preserve_invalid; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Set_Preserve_Invalid :
        access procedure
          (Self    : in out Extended;
           Shaped  : Godot.RID;
           Enabled : Boolean) := null;
      --  Returns true if text buffer is configured to display hexadecimal codes in place of invalid
      --  characters. (Godot's _shaped_text_get_preserve_invalid; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Preserve_Invalid :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := null;
      --  If set to true text buffer will display control characters. (Godot's
      --  _shaped_text_set_preserve_control; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Set_Preserve_Control :
        access procedure
          (Self    : in out Extended;
           Shaped  : Godot.RID;
           Enabled : Boolean) := null;
      --  Returns true if text buffer is configured to display control characters. (Godot's
      --  _shaped_text_get_preserve_control; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Preserve_Control :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := null;
      --  Sets extra spacing added between glyphs or lines in pixels. (Godot's _shaped_text_set_spacing; in
      --  full: Godot.TextServerExtension.Extension)
      Shaped_Text_Set_Spacing :
        access procedure
          (Self    : in out Extended;
           Shaped  : Godot.RID;
           Spacing : Godot.TextServer.SpacingType;
           Value   : Long_Long_Integer) := null;
      --  Returns extra spacing added between glyphs or lines in pixels. (Godot's _shaped_text_get_spacing; in
      --  full: Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Spacing :
        access function
          (Self    : in out Extended;
           Shaped  : Godot.RID;
           Spacing : Godot.TextServer.SpacingType)
          return Long_Long_Integer := null;
      --  Adds text span and font to draw it to the text buffer. (Godot's _shaped_text_add_string; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Add_String :
        access function
          (Self              : in out Extended;
           Shaped            : Godot.RID;
           Text              : Godot.GString;
           Fonts             : Godot.GArray;
           Size              : Long_Long_Integer;
           Opentype_Features : Godot.Dictionary;
           Language          : Godot.GString;
           Meta              : Godot.Variant)
          return Boolean := null;
      --  Adds inline object to the text buffer, Key must be unique. In the text, object is represented as
      --  Length object replacement characters. (Godot's _shaped_text_add_object; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Add_Object :
        access function
          (Self         : in out Extended;
           Shaped       : Godot.RID;
           Key          : Godot.Variant;
           Size         : Godot.Vector2;
           Inline_Align : Godot.Global_Scope.InlineAlignment;
           Length       : Long_Long_Integer;
           Baseline     : Long_Float)
          return Boolean := null;
      --  Sets new size and alignment of embedded object. (Godot's _shaped_text_resize_object; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Resize_Object :
        access function
          (Self         : in out Extended;
           Shaped       : Godot.RID;
           Key          : Godot.Variant;
           Size         : Godot.Vector2;
           Inline_Align : Godot.Global_Scope.InlineAlignment;
           Baseline     : Long_Float)
          return Boolean := null;
      --  Returns true if an object with Key is embedded in this shaped text buffer. (Godot's
      --  _shaped_text_has_object; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Has_Object :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Key    : Godot.Variant)
          return Boolean := null;
      --  Returns the text buffer source text, including object replacement characters. (Godot's
      --  _shaped_get_text; in full: Godot.TextServerExtension.Extension)
      Shaped_Get_Text :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.GString := null;
      --  Returns number of text spans added using Shaped_Text_Add_String or Shaped_Text_Add_Object. (Godot's
      --  _shaped_get_span_count; in full: Godot.TextServerExtension.Extension)
      Shaped_Get_Span_Count :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := null;
      --  Returns text span metadata. (Godot's _shaped_get_span_meta; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Get_Span_Meta :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Variant := null;
      --  Returns text embedded object key. (Godot's _shaped_get_span_embedded_object; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Get_Span_Embedded_Object :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Variant := null;
      --  Returns the text span source text. (Godot's _shaped_get_span_text; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Get_Span_Text :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.GString := null;
      --  Returns the text span embedded object key. (Godot's _shaped_get_span_object; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Get_Span_Object :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Variant := null;
      --  Changes text span font, font size, and OpenType features, without changing the text. (Godot's
      --  _shaped_set_span_update_font; in full: Godot.TextServerExtension.Extension)
      Shaped_Set_Span_Update_Font :
        access procedure
          (Self              : in out Extended;
           Shaped            : Godot.RID;
           Index             : Long_Long_Integer;
           Fonts             : Godot.GArray;
           Size              : Long_Long_Integer;
           Opentype_Features : Godot.Dictionary) := null;
      --  Returns the number of uniform text runs in the buffer. (Godot's _shaped_get_run_count; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Get_Run_Count :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := null;
      --  Returns the source text of the Index text run (in visual order). (Godot's _shaped_get_run_text; in
      --  full: Godot.TextServerExtension.Extension)
      Shaped_Get_Run_Text :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.GString := null;
      --  Returns the source text range of the Index text run (in visual order). (Godot's
      --  _shaped_get_run_range; in full: Godot.TextServerExtension.Extension)
      Shaped_Get_Run_Range :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Vector2i := null;
      --  Returns the glyph range of the Index text run (in visual order). (Godot's
      --  _shaped_get_run_glyph_range; in full: Godot.TextServerExtension.Extension)
      Shaped_Get_Run_Glyph_Range :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Vector2i := null;
      --  Returns the font RID of the Index text run (in visual order). (Godot's _shaped_get_run_font_rid; in
      --  full: Godot.TextServerExtension.Extension)
      Shaped_Get_Run_Font_Rid :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.RID := null;
      --  Returns the font size of the Index text run (in visual order). (Godot's _shaped_get_run_font_size;
      --  in full: Godot.TextServerExtension.Extension)
      Shaped_Get_Run_Font_Size :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Integer := null;
      --  Returns the language of the Index text run (in visual order). (Godot's _shaped_get_run_language; in
      --  full: Godot.TextServerExtension.Extension)
      Shaped_Get_Run_Language :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.GString := null;
      --  Returns the direction of the Index text run (in visual order). (Godot's _shaped_get_run_direction;
      --  in full: Godot.TextServerExtension.Extension)
      Shaped_Get_Run_Direction :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.TextServer.Direction := null;
      --  Returns the embedded object of the Index text run (in visual order). (Godot's
      --  _shaped_get_run_object; in full: Godot.TextServerExtension.Extension)
      Shaped_Get_Run_Object :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Variant := null;
      --  Returns text buffer for the substring of the text in the Shaped text buffer (including inline
      --  objects). (Godot's _shaped_text_substr; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Substr :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Start  : Long_Long_Integer;
           Length : Long_Long_Integer)
          return Godot.RID := null;
      --  Returns the parent buffer from which the substring originates. (Godot's _shaped_text_get_parent; in
      --  full: Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Parent :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.RID := null;
      --  Adjusts text width to fit to specified width, returns new text width. (Godot's
      --  _shaped_text_fit_to_width; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Fit_To_Width :
        access function
          (Self                : in out Extended;
           Shaped              : Godot.RID;
           Width               : Long_Float;
           Justification_Flags : Godot.TextServer.JustificationFlag)
          return Long_Float := null;
      --  Aligns shaped text to the given tab-stops. (Godot's _shaped_text_tab_align; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Tab_Align :
        access function
          (Self      : in out Extended;
           Shaped    : Godot.RID;
           Tab_Stops : Godot.PackedFloat32Array)
          return Long_Float := null;
      --  Shapes buffer if it's not shaped. Returns true if the string is shaped successfully. (Godot's
      --  _shaped_text_shape; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Shape :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := null;
      --  Updates break points in the shaped text. This method is called by default implementation of text
      --  breaking functions. (Godot's _shaped_text_update_breaks; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Update_Breaks :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := null;
      --  Updates justification points in the shaped text. This method is called by default implementation of
      --  text justification functions. (Godot's _shaped_text_update_justification_ops; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Update_Justification_Ops :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := null;
      --  Returns true if buffer is successfully shaped. (Godot's _shaped_text_is_ready; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Is_Ready :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := null;
      --  Returns an array of glyphs in the visual order. (Godot's _shaped_text_get_glyphs; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Glyphs :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return System.Address := null;
      --  Returns text glyphs in the logical order. (Godot's _shaped_text_sort_logical; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Sort_Logical :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return System.Address := null;
      --  Returns number of glyphs in the buffer. (Godot's _shaped_text_get_glyph_count; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Glyph_Count :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := null;
      --  Returns substring buffer character range in the parent buffer. (Godot's _shaped_text_get_range; in
      --  full: Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Range :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.Vector2i := null;
      --  Breaks text to the lines and columns. Returns character ranges for each segment. (Godot's
      --  _shaped_text_get_line_breaks_adv; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Line_Breaks_Adv :
        access function
          (Self        : in out Extended;
           Shaped      : Godot.RID;
           Width       : Godot.PackedFloat32Array;
           Start       : Long_Long_Integer;
           Once        : Boolean;
           Break_Flags : Godot.TextServer.LineBreakFlag)
          return Godot.PackedInt32Array := null;
      --  Breaks text to the lines and returns character ranges for each line. (Godot's
      --  _shaped_text_get_line_breaks; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Line_Breaks :
        access function
          (Self        : in out Extended;
           Shaped      : Godot.RID;
           Width       : Long_Float;
           Start       : Long_Long_Integer;
           Break_Flags : Godot.TextServer.LineBreakFlag)
          return Godot.PackedInt32Array := null;
      --  Breaks text into words and returns array of character ranges. Use Grapheme_Flags to set what
      --  characters are used for breaking. (Godot's _shaped_text_get_word_breaks; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Word_Breaks :
        access function
          (Self                : in out Extended;
           Shaped              : Godot.RID;
           Grapheme_Flags      : Godot.TextServer.GraphemeFlag;
           Skip_Grapheme_Flags : Godot.TextServer.GraphemeFlag)
          return Godot.PackedInt32Array := null;
      --  Returns the position of the overrun trim. (Godot's _shaped_text_get_trim_pos; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Trim_Pos :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := null;
      --  Returns position of the ellipsis. (Godot's _shaped_text_get_ellipsis_pos; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Ellipsis_Pos :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := null;
      --  Returns number of glyphs in the ellipsis. (Godot's _shaped_text_get_ellipsis_glyph_count; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Ellipsis_Glyph_Count :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := null;
      --  Returns array of the glyphs in the ellipsis. (Godot's _shaped_text_get_ellipsis_glyphs; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Ellipsis_Glyphs :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return System.Address := null;
      --  Trims text if it exceeds the given width. (Godot's _shaped_text_overrun_trim_to_width; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Overrun_Trim_To_Width :
        access procedure
          (Self       : in out Extended;
           Shaped     : Godot.RID;
           Width      : Long_Float;
           Trim_Flags : Godot.TextServer.TextOverrunFlag) := null;
      --  Returns array of inline objects. (Godot's _shaped_text_get_objects; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Objects :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.GArray := null;
      --  Returns bounding rectangle of the inline object. (Godot's _shaped_text_get_object_rect; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Object_Rect :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Key    : Godot.Variant)
          return Godot.Rect2 := null;
      --  Returns the character range of the inline object. (Godot's _shaped_text_get_object_range; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Object_Range :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Key    : Godot.Variant)
          return Godot.Vector2i := null;
      --  Returns the glyph index of the inline object. (Godot's _shaped_text_get_object_glyph; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Object_Glyph :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Key    : Godot.Variant)
          return Long_Long_Integer := null;
      --  Returns size of the text. (Godot's _shaped_text_get_size; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Size :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.Vector2 := null;
      --  Returns the text ascent (number of pixels above the baseline for horizontal layout or to the left of
      --  baseline for vertical). (Godot's _shaped_text_get_ascent; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Ascent :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float := null;
      --  Returns the text descent (number of pixels below the baseline for horizontal layout or to the right
      --  of baseline for vertical). (Godot's _shaped_text_get_descent; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Descent :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float := null;
      --  Returns width (for horizontal layout) or height (for vertical) of the text. (Godot's
      --  _shaped_text_get_width; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Width :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float := null;
      --  Returns pixel offset of the underline below the baseline. (Godot's
      --  _shaped_text_get_underline_position; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Underline_Position :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float := null;
      --  Returns thickness of the underline. (Godot's _shaped_text_get_underline_thickness; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Underline_Thickness :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float := null;
      --  Returns dominant direction of in the range of text. (Godot's
      --  _shaped_text_get_dominant_direction_in_range; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Dominant_Direction_In_Range :
        access function
          (Self      : in out Extended;
           Shaped    : Godot.RID;
           Start     : Long_Long_Integer;
           End_Value : Long_Long_Integer)
          return Long_Long_Integer := null;
      --  Returns shapes of the carets corresponding to the character offset Position in the text. Returned
      --  caret shape is 1 pixel wide rectangle. (Godot's _shaped_text_get_carets; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Carets :
        access procedure
          (Self     : in out Extended;
           Shaped   : Godot.RID;
           Position : Long_Long_Integer;
           R_Caret  : System.Address) := null;
      --  Returns selection rectangles for the specified character range. (Godot's _shaped_text_get_selection;
      --  in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Selection :
        access function
          (Self      : in out Extended;
           Shaped    : Godot.RID;
           Start     : Long_Long_Integer;
           End_Value : Long_Long_Integer)
          return Godot.PackedVector2Array := null;
      --  Returns grapheme index at the specified pixel offset at the baseline, or -1 if none is found.
      --  (Godot's _shaped_text_hit_test_grapheme; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Hit_Test_Grapheme :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Coord  : Long_Float)
          return Long_Long_Integer := null;
      --  Returns caret character offset at the specified pixel offset at the baseline. This function always
      --  returns a valid position. (Godot's _shaped_text_hit_test_position; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Hit_Test_Position :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Coord  : Long_Float)
          return Long_Long_Integer := null;
      --  Draw shaped text into a canvas item at a given position, with Color. Pos specifies the leftmost
      --  point of the baseline (for horizontal layout) or topmost point of the baseline (for vertical
      --  layout). If Oversampling is greater than zero, it is used as font oversampling factor, otherwise
      --  viewport oversampling settings are used. (Godot's _shaped_text_draw; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Draw :
        access procedure
          (Self         : in out Extended;
           Shaped       : Godot.RID;
           Canvas       : Godot.RID;
           Pos          : Godot.Vector2;
           Clip_L       : Long_Float;
           Clip_R       : Long_Float;
           Color_Value  : Godot.Color;
           Oversampling : Float) := null;
      --  Draw the outline of the shaped text into a canvas item at a given position, with Color. Pos
      --  specifies the leftmost point of the baseline (for horizontal layout) or topmost point of the
      --  baseline (for vertical layout). If Oversampling is greater than zero, it is used as font
      --  oversampling factor, otherwise viewport oversampling settings are used. (Godot's
      --  _shaped_text_draw_outline; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Draw_Outline :
        access procedure
          (Self         : in out Extended;
           Shaped       : Godot.RID;
           Canvas       : Godot.RID;
           Pos          : Godot.Vector2;
           Clip_L       : Long_Float;
           Clip_R       : Long_Float;
           Outline_Size : Long_Long_Integer;
           Color_Value  : Godot.Color;
           Oversampling : Float) := null;
      --  Returns composite character's bounds as offsets from the start of the line. (Godot's
      --  _shaped_text_get_grapheme_bounds; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Grapheme_Bounds :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Godot.Vector2 := null;
      --  Returns grapheme end position closest to the Pos. (Godot's _shaped_text_next_grapheme_pos; in full:
      --  Godot.TextServerExtension.Extension)
      Shaped_Text_Next_Grapheme_Pos :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer := null;
      --  Returns grapheme start position closest to the Pos. (Godot's _shaped_text_prev_grapheme_pos; in
      --  full: Godot.TextServerExtension.Extension)
      Shaped_Text_Prev_Grapheme_Pos :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer := null;
      --  Returns array of the composite character boundaries. (Godot's _shaped_text_get_character_breaks; in
      --  full: Godot.TextServerExtension.Extension)
      Shaped_Text_Get_Character_Breaks :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.PackedInt32Array := null;
      --  Returns composite character end position closest to the Pos. (Godot's
      --  _shaped_text_next_character_pos; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Next_Character_Pos :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer := null;
      --  Returns composite character start position closest to the Pos. (Godot's
      --  _shaped_text_prev_character_pos; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Prev_Character_Pos :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer := null;
      --  Returns composite character position closest to the Pos. (Godot's
      --  _shaped_text_closest_character_pos; in full: Godot.TextServerExtension.Extension)
      Shaped_Text_Closest_Character_Pos :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer := null;
      --  Converts a number from Western Arabic (0..9) to the numeral system used in the given Language.
      --  (Godot's _format_number; in full: Godot.TextServerExtension.Extension)
      Format_Number :
        access function
          (Self     : in out Extended;
           Number   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString := null;
      --  Converts Number from the numeral system used in the given Language to Western Arabic (0..9).
      --  (Godot's _parse_number; in full: Godot.TextServerExtension.Extension)
      Parse_Number :
        access function
          (Self     : in out Extended;
           Number   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString := null;
      --  Returns percent sign used in the given Language. (Godot's _percent_sign; in full:
      --  Godot.TextServerExtension.Extension)
      Percent_Sign :
        access function
          (Self     : in out Extended;
           Language : Godot.GString)
          return Godot.GString := null;
      --  Strips diacritics from the string. (Godot's _strip_diacritics; in full:
      --  Godot.TextServerExtension.Extension)
      Strip_Diacritics :
        access function
          (Self   : in out Extended;
           String : Godot.GString)
          return Godot.GString := null;
      --  Returns true if String is a valid identifier. (Godot's _is_valid_identifier; in full:
      --  Godot.TextServerExtension.Extension)
      Is_Valid_Identifier :
        access function
          (Self   : in out Extended;
           String : Godot.GString)
          return Boolean := null;
      Is_Valid_Letter :
        access function
          (Self    : in out Extended;
           Unicode : Interfaces.Unsigned_64)
          return Boolean := null;
      --  Returns an array of the word break boundaries. Elements in the returned array are the offsets of the
      --  start and end of words. Therefore the length of the array is always even. (Godot's
      --  _string_get_word_breaks; in full: Godot.TextServerExtension.Extension)
      String_Get_Word_Breaks :
        access function
          (Self           : in out Extended;
           String         : Godot.GString;
           Language       : Godot.GString;
           Chars_Per_Line : Long_Long_Integer)
          return Godot.PackedInt32Array := null;
      --  Returns array of the composite character boundaries. (Godot's _string_get_character_breaks; in full:
      --  Godot.TextServerExtension.Extension)
      String_Get_Character_Breaks :
        access function
          (Self     : in out Extended;
           String   : Godot.GString;
           Language : Godot.GString)
          return Godot.PackedInt32Array := null;
      --  Returns index of the first string in Dict which is visually confusable with the String, or -1 if
      --  none is found. (Godot's _is_confusable; in full: Godot.TextServerExtension.Extension)
      Is_Confusable :
        access function
          (Self   : in out Extended;
           String : Godot.GString;
           Dict   : Godot.PackedStringArray)
          return Long_Long_Integer := null;
      --  Returns true if String is likely to be an attempt at confusing the reader. (Godot's _spoof_check; in
      --  full: Godot.TextServerExtension.Extension)
      Spoof_Check :
        access function
          (Self   : in out Extended;
           String : Godot.GString)
          return Boolean := null;
      --  Returns the string converted to UPPERCASE. (Godot's _string_to_upper; in full:
      --  Godot.TextServerExtension.Extension)
      String_To_Upper :
        access function
          (Self     : in out Extended;
           String   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString := null;
      --  Returns the string converted to lowercase. (Godot's _string_to_lower; in full:
      --  Godot.TextServerExtension.Extension)
      String_To_Lower :
        access function
          (Self     : in out Extended;
           String   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString := null;
      --  Returns the string converted to Title Case. (Godot's _string_to_title; in full:
      --  Godot.TextServerExtension.Extension)
      String_To_Title :
        access function
          (Self     : in out Extended;
           String   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString := null;
      --  Default implementation of the BiDi algorithm override function. (Godot's _parse_structured_text; in
      --  full: Godot.TextServerExtension.Extension)
      Parse_Structured_Text :
        access function
          (Self        : in out Extended;
           Parser_Type : Godot.TextServer.StructuredTextParser;
           Args        : Godot.GArray;
           Text        : Godot.GString)
          return Godot.GArray := null;
      --  This method is called before text server is unregistered. (Godot's _cleanup; in full:
      --  Godot.TextServerExtension.Extension)
      Cleanup :
        access procedure
          (Self : in out Extended) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "TextServerDummy", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.TextServerDummy;
