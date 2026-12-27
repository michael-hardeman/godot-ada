--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;
limited with Godot.Image;

package Godot.TextServer is

   --  A server interface for font management and text rendering.
   --
   --  TextServer is the API backend for managing fonts and rendering text.
   --  Note: This is a low-level API, consider using TextLine, TextParagraph, and Font classes instead.
   --  This is an abstract class, so to get the currently active TextServer instance, use the following code:
   --
   --    var ts = TextServerManager.get_primary_interface()
   type TextServer is new Godot.RefCounted.RefCounted with null record;

   type FontAntialiasing is
      --  Font glyphs are rasterized as 1-bit bitmaps.
     (FONT_ANTIALIASING_NONE,
      --  Font glyphs are rasterized as 8-bit grayscale anti-aliased bitmaps.
      FONT_ANTIALIASING_GRAY,
      --  Font glyphs are rasterized for LCD screens.
      --  LCD subpixel layout is determined by the value of the ProjectSettings.gui/theme/lcd_subpixel_layout
      --  setting.
      --  LCD subpixel anti-aliasing mode is suitable only for rendering horizontal, unscaled text in 2D.
      FONT_ANTIALIASING_LCD);
   for FontAntialiasing use
     (FONT_ANTIALIASING_NONE => 0,
      FONT_ANTIALIASING_GRAY => 1,
      FONT_ANTIALIASING_LCD => 2);
   for FontAntialiasing'Size use 64;

   type FontLCDSubpixelLayout is
      --  Unknown or unsupported subpixel layout, LCD subpixel antialiasing is disabled.
     (FONT_LCD_SUBPIXEL_LAYOUT_NONE,
      --  Horizontal RGB subpixel layout.
      FONT_LCD_SUBPIXEL_LAYOUT_HRGB,
      --  Horizontal BGR subpixel layout.
      FONT_LCD_SUBPIXEL_LAYOUT_HBGR,
      --  Vertical RGB subpixel layout.
      FONT_LCD_SUBPIXEL_LAYOUT_VRGB,
      --  Vertical BGR subpixel layout.
      FONT_LCD_SUBPIXEL_LAYOUT_VBGR,
      --  Represents the size of the FontLCDSubpixelLayout enum.
      FONT_LCD_SUBPIXEL_LAYOUT_MAX);
   for FontLCDSubpixelLayout use
     (FONT_LCD_SUBPIXEL_LAYOUT_NONE => 0,
      FONT_LCD_SUBPIXEL_LAYOUT_HRGB => 1,
      FONT_LCD_SUBPIXEL_LAYOUT_HBGR => 2,
      FONT_LCD_SUBPIXEL_LAYOUT_VRGB => 3,
      FONT_LCD_SUBPIXEL_LAYOUT_VBGR => 4,
      FONT_LCD_SUBPIXEL_LAYOUT_MAX => 5);
   for FontLCDSubpixelLayout'Size use 64;

   type Direction is
      --  Text direction is determined based on contents and current locale.
     (DIRECTION_AUTO,
      --  Text is written from left to right.
      DIRECTION_LTR,
      --  Text is written from right to left.
      DIRECTION_RTL,
      --  Text writing direction is the same as base string writing direction. Used for BiDi override only.
      DIRECTION_INHERITED);
   for Direction use
     (DIRECTION_AUTO => 0,
      DIRECTION_LTR => 1,
      DIRECTION_RTL => 2,
      DIRECTION_INHERITED => 3);
   for Direction'Size use 64;

   type Orientation is
      --  Text is written horizontally.
     (ORIENTATION_HORIZONTAL,
      --  Left to right text is written vertically from top to bottom.
      --  Right to left text is written vertically from bottom to top.
      ORIENTATION_VERTICAL);
   for Orientation use
     (ORIENTATION_HORIZONTAL => 0,
      ORIENTATION_VERTICAL => 1);
   for Orientation'Size use 64;

   type JustificationFlag is new Interfaces.Unsigned_64;
   --  Do not justify text.
   JUSTIFICATION_NONE                              : constant JustificationFlag := 0;
   --  Justify text by adding and removing kashidas.
   JUSTIFICATION_KASHIDA                           : constant JustificationFlag := 1;
   --  Justify text by changing width of the spaces between the words.
   JUSTIFICATION_WORD_BOUND                        : constant JustificationFlag := 2;
   --  Remove trailing and leading spaces from the justified text.
   JUSTIFICATION_TRIM_EDGE_SPACES                  : constant JustificationFlag := 4;
   --  Only apply justification to the part of the text after the last tab.
   JUSTIFICATION_AFTER_LAST_TAB                    : constant JustificationFlag := 8;
   --  Apply justification to the trimmed line with ellipsis.
   JUSTIFICATION_CONSTRAIN_ELLIPSIS                : constant JustificationFlag := 16;
   --  Do not apply justification to the last line of the paragraph.
   JUSTIFICATION_SKIP_LAST_LINE                    : constant JustificationFlag := 32;
   --  Do not apply justification to the last line of the paragraph with visible characters (takes precedence
   --  over JUSTIFICATION_SKIP_LAST_LINE).
   JUSTIFICATION_SKIP_LAST_LINE_WITH_VISIBLE_CHARS : constant JustificationFlag := 64;
   --  Always apply justification to the paragraphs with a single line (JUSTIFICATION_SKIP_LAST_LINE and
   --  JUSTIFICATION_SKIP_LAST_LINE_WITH_VISIBLE_CHARS are ignored).
   JUSTIFICATION_DO_NOT_SKIP_SINGLE_LINE           : constant JustificationFlag := 128;

   type AutowrapMode is
      --  Autowrap is disabled.
     (AUTOWRAP_OFF,
      --  Wraps the text inside the node's bounding rectangle by allowing to break lines at arbitrary
      --  positions, which is useful when very limited space is available.
      AUTOWRAP_ARBITRARY,
      --  Wraps the text inside the node's bounding rectangle by soft-breaking between words.
      AUTOWRAP_WORD,
      --  Behaves similarly to AUTOWRAP_WORD, but force-breaks a word if that single word does not fit in one
      --  line.
      AUTOWRAP_WORD_SMART);
   for AutowrapMode use
     (AUTOWRAP_OFF => 0,
      AUTOWRAP_ARBITRARY => 1,
      AUTOWRAP_WORD => 2,
      AUTOWRAP_WORD_SMART => 3);
   for AutowrapMode'Size use 64;

   type LineBreakFlag is new Interfaces.Unsigned_64;
   --  Do not break the line.
   BREAK_NONE                   : constant LineBreakFlag := 0;
   --  Break the line at the line mandatory break characters (e.g. "\n").
   BREAK_MANDATORY              : constant LineBreakFlag := 1;
   --  Break the line between the words.
   BREAK_WORD_BOUND             : constant LineBreakFlag := 2;
   --  Break the line between any unconnected graphemes.
   BREAK_GRAPHEME_BOUND         : constant LineBreakFlag := 4;
   --  Should be used only in conjunction with BREAK_WORD_BOUND, break the line between any unconnected
   --  graphemes, if it's impossible to break it between the words.
   BREAK_ADAPTIVE               : constant LineBreakFlag := 8;
   --  Remove edge spaces from the broken line segments.
   BREAK_TRIM_EDGE_SPACES       : constant LineBreakFlag := 16;
   --  Subtract first line indentation width from all lines after the first one.
   BREAK_TRIM_INDENT            : constant LineBreakFlag := 32;
   --  Remove spaces and line break characters from the start of broken line segments.
   --  E.g, after line breaking, the second segment of the following text test \n next, is next if the flag is
   --  set, and next if it is not.
   BREAK_TRIM_START_EDGE_SPACES : constant LineBreakFlag := 64;
   --  Remove spaces and line break characters from the end of broken line segments.
   --  E.g, after line breaking, the first segment of the following text test \n next, is test if the flag is
   --  set, and test \n if it is not.
   BREAK_TRIM_END_EDGE_SPACES   : constant LineBreakFlag := 128;

   type VisibleCharactersBehavior is
      --  Trims text before the shaping. e.g, increasing Label.visible_characters or
      --  RichTextLabel.visible_characters value is visually identical to typing the text.
      --  Note: In this mode, trimmed text is not processed at all. It is not accounted for in line breaking
      --  and size calculations.
     (VC_CHARS_BEFORE_SHAPING,
      --  Displays glyphs that are mapped to the first Label.visible_characters or
      --  RichTextLabel.visible_characters characters from the beginning of the text.
      VC_CHARS_AFTER_SHAPING,
      --  Displays Label.visible_ratio or RichTextLabel.visible_ratio glyphs, starting from the left or from
      --  the right, depending on Control.layout_direction value.
      VC_GLYPHS_AUTO,
      --  Displays Label.visible_ratio or RichTextLabel.visible_ratio glyphs, starting from the left.
      VC_GLYPHS_LTR,
      --  Displays Label.visible_ratio or RichTextLabel.visible_ratio glyphs, starting from the right.
      VC_GLYPHS_RTL);
   for VisibleCharactersBehavior use
     (VC_CHARS_BEFORE_SHAPING => 0,
      VC_CHARS_AFTER_SHAPING => 1,
      VC_GLYPHS_AUTO => 2,
      VC_GLYPHS_LTR => 3,
      VC_GLYPHS_RTL => 4);
   for VisibleCharactersBehavior'Size use 64;

   type OverrunBehavior is
      --  No text trimming is performed.
     (OVERRUN_NO_TRIMMING,
      --  Trims the text per character.
      OVERRUN_TRIM_CHAR,
      --  Trims the text per word.
      OVERRUN_TRIM_WORD,
      --  Trims the text per character and adds an ellipsis to indicate that parts are hidden if trimmed text
      --  is 6 characters or longer.
      OVERRUN_TRIM_ELLIPSIS,
      --  Trims the text per word and adds an ellipsis to indicate that parts are hidden if trimmed text is 6
      --  characters or longer.
      OVERRUN_TRIM_WORD_ELLIPSIS,
      --  Trims the text per character and adds an ellipsis to indicate that parts are hidden regardless of
      --  trimmed text length.
      OVERRUN_TRIM_ELLIPSIS_FORCE,
      --  Trims the text per word and adds an ellipsis to indicate that parts are hidden regardless of trimmed
      --  text length.
      OVERRUN_TRIM_WORD_ELLIPSIS_FORCE);
   for OverrunBehavior use
     (OVERRUN_NO_TRIMMING => 0,
      OVERRUN_TRIM_CHAR => 1,
      OVERRUN_TRIM_WORD => 2,
      OVERRUN_TRIM_ELLIPSIS => 3,
      OVERRUN_TRIM_WORD_ELLIPSIS => 4,
      OVERRUN_TRIM_ELLIPSIS_FORCE => 5,
      OVERRUN_TRIM_WORD_ELLIPSIS_FORCE => 6);
   for OverrunBehavior'Size use 64;

   type TextOverrunFlag is new Interfaces.Unsigned_64;
   --  No trimming is performed.
   OVERRUN_NO_TRIM               : constant TextOverrunFlag := 0;
   --  Trims the text when it exceeds the given width.
   OVERRUN_TRIM                  : constant TextOverrunFlag := 1;
   --  Trims the text per word instead of per grapheme.
   OVERRUN_TRIM_WORD_ONLY        : constant TextOverrunFlag := 2;
   --  Determines whether an ellipsis should be added at the end of the text.
   OVERRUN_ADD_ELLIPSIS          : constant TextOverrunFlag := 4;
   --  Determines whether the ellipsis at the end of the text is enforced and may not be hidden.
   OVERRUN_ENFORCE_ELLIPSIS      : constant TextOverrunFlag := 8;
   --  Accounts for the text being justified before attempting to trim it (see JustificationFlag).
   OVERRUN_JUSTIFICATION_AWARE   : constant TextOverrunFlag := 16;
   --  Determines whether the ellipsis should be added regardless of the string length, otherwise it is added
   --  only if the string is 6 characters or longer.
   OVERRUN_SHORT_STRING_ELLIPSIS : constant TextOverrunFlag := 32;

   type GraphemeFlag is new Interfaces.Unsigned_64;
   --  Grapheme is supported by the font, and can be drawn.
   GRAPHEME_IS_VALID                  : constant GraphemeFlag := 1;
   --  Grapheme is part of right-to-left or bottom-to-top run.
   GRAPHEME_IS_RTL                    : constant GraphemeFlag := 2;
   --  Grapheme is not part of source text, it was added by justification process.
   GRAPHEME_IS_VIRTUAL                : constant GraphemeFlag := 4;
   --  Grapheme is whitespace.
   GRAPHEME_IS_SPACE                  : constant GraphemeFlag := 8;
   --  Grapheme is mandatory break point (e.g. "\n").
   GRAPHEME_IS_BREAK_HARD             : constant GraphemeFlag := 16;
   --  Grapheme is optional break point (e.g. space).
   GRAPHEME_IS_BREAK_SOFT             : constant GraphemeFlag := 32;
   --  Grapheme is the tabulation character.
   GRAPHEME_IS_TAB                    : constant GraphemeFlag := 64;
   --  Grapheme is kashida.
   GRAPHEME_IS_ELONGATION             : constant GraphemeFlag := 128;
   --  Grapheme is punctuation character.
   GRAPHEME_IS_PUNCTUATION            : constant GraphemeFlag := 256;
   --  Grapheme is underscore character.
   GRAPHEME_IS_UNDERSCORE             : constant GraphemeFlag := 512;
   --  Grapheme is connected to the previous grapheme. Breaking line before this grapheme is not safe.
   GRAPHEME_IS_CONNECTED              : constant GraphemeFlag := 1024;
   --  It is safe to insert a U+0640 before this grapheme for elongation.
   GRAPHEME_IS_SAFE_TO_INSERT_TATWEEL : constant GraphemeFlag := 2048;
   --  Grapheme is an object replacement character for the embedded object.
   GRAPHEME_IS_EMBEDDED_OBJECT        : constant GraphemeFlag := 4096;
   --  Grapheme is a soft hyphen.
   GRAPHEME_IS_SOFT_HYPHEN            : constant GraphemeFlag := 8192;

   type Hinting is
      --  Disables font hinting (smoother but less crisp).
     (HINTING_NONE,
      --  Use the light font hinting mode.
      HINTING_LIGHT,
      --  Use the default font hinting mode (crisper but less smooth).
      --  Note: This hinting mode changes both horizontal and vertical glyph metrics. If applied to monospace
      --  font, some glyphs might have different width.
      HINTING_NORMAL);
   for Hinting use
     (HINTING_NONE => 0,
      HINTING_LIGHT => 1,
      HINTING_NORMAL => 2);
   for Hinting'Size use 64;

   type SubpixelPositioning is
      --  Glyph horizontal position is rounded to the whole pixel size, each glyph is rasterized once.
     (SUBPIXEL_POSITIONING_DISABLED,
      --  Glyph horizontal position is rounded based on font size.
      --  - To one quarter of the pixel size if font size is smaller or equal to
      --  SUBPIXEL_POSITIONING_ONE_QUARTER_MAX_SIZE.
      --  - To one half of the pixel size if font size is smaller or equal to
      --  SUBPIXEL_POSITIONING_ONE_HALF_MAX_SIZE.
      --  - To the whole pixel size for larger fonts.
      SUBPIXEL_POSITIONING_AUTO,
      --  Glyph horizontal position is rounded to one half of the pixel size, each glyph is rasterized up to
      --  two times.
      SUBPIXEL_POSITIONING_ONE_HALF,
      --  Glyph horizontal position is rounded to one quarter of the pixel size, each glyph is rasterized up
      --  to four times.
      SUBPIXEL_POSITIONING_ONE_QUARTER,
      --  Maximum font size which will use "one quarter of the pixel" subpixel positioning in
      --  SUBPIXEL_POSITIONING_AUTO mode.
      SUBPIXEL_POSITIONING_ONE_QUARTER_MAX_SIZE,
      --  Maximum font size which will use "one half of the pixel" subpixel positioning in
      --  SUBPIXEL_POSITIONING_AUTO mode.
      SUBPIXEL_POSITIONING_ONE_HALF_MAX_SIZE);
   for SubpixelPositioning use
     (SUBPIXEL_POSITIONING_DISABLED => 0,
      SUBPIXEL_POSITIONING_AUTO => 1,
      SUBPIXEL_POSITIONING_ONE_HALF => 2,
      SUBPIXEL_POSITIONING_ONE_QUARTER => 3,
      SUBPIXEL_POSITIONING_ONE_QUARTER_MAX_SIZE => 16,
      SUBPIXEL_POSITIONING_ONE_HALF_MAX_SIZE => 20);
   for SubpixelPositioning'Size use 64;

   type Feature is
      --  TextServer supports simple text layouts.
     (FEATURE_SIMPLE_LAYOUT,
      --  TextServer supports bidirectional text layouts.
      FEATURE_BIDI_LAYOUT,
      --  TextServer supports vertical layouts.
      FEATURE_VERTICAL_LAYOUT,
      --  TextServer supports complex text shaping.
      FEATURE_SHAPING,
      --  TextServer supports justification using kashidas.
      FEATURE_KASHIDA_JUSTIFICATION,
      --  TextServer supports complex line/word breaking rules (e.g. dictionary based).
      FEATURE_BREAK_ITERATORS,
      --  TextServer supports loading bitmap fonts.
      FEATURE_FONT_BITMAP,
      --  TextServer supports loading dynamic (TrueType, OpeType, etc.) fonts.
      FEATURE_FONT_DYNAMIC,
      --  TextServer supports multichannel signed distance field dynamic font rendering.
      FEATURE_FONT_MSDF,
      --  TextServer supports loading system fonts.
      FEATURE_FONT_SYSTEM,
      --  TextServer supports variable fonts.
      FEATURE_FONT_VARIABLE,
      --  TextServer supports locale dependent and context sensitive case conversion.
      FEATURE_CONTEXT_SENSITIVE_CASE_CONVERSION,
      --  TextServer require external data file for some features, see Load_Support_Data.
      FEATURE_USE_SUPPORT_DATA,
      --  TextServer supports UAX #31 identifier validation, see Is_Valid_Identifier.
      FEATURE_UNICODE_IDENTIFIERS,
      --  TextServer supports Unicode Technical Report #36 (https://unicode.org/reports/tr36/) and Unicode
      --  Technical Standard #39 (https://unicode.org/reports/tr39/) based spoof detection features.
      FEATURE_UNICODE_SECURITY);
   for Feature use
     (FEATURE_SIMPLE_LAYOUT => 1,
      FEATURE_BIDI_LAYOUT => 2,
      FEATURE_VERTICAL_LAYOUT => 4,
      FEATURE_SHAPING => 8,
      FEATURE_KASHIDA_JUSTIFICATION => 16,
      FEATURE_BREAK_ITERATORS => 32,
      FEATURE_FONT_BITMAP => 64,
      FEATURE_FONT_DYNAMIC => 128,
      FEATURE_FONT_MSDF => 256,
      FEATURE_FONT_SYSTEM => 512,
      FEATURE_FONT_VARIABLE => 1024,
      FEATURE_CONTEXT_SENSITIVE_CASE_CONVERSION => 2048,
      FEATURE_USE_SUPPORT_DATA => 4096,
      FEATURE_UNICODE_IDENTIFIERS => 8192,
      FEATURE_UNICODE_SECURITY => 16384);
   for Feature'Size use 64;

   type ContourPointTag is
      --  Contour point isn't on the curve, but serves as a control point for a conic (quadratic) Bezier arc.
     (CONTOUR_CURVE_TAG_OFF_CONIC,
      --  Contour point is on the curve.
      CONTOUR_CURVE_TAG_ON,
      --  Contour point isn't on the curve, but serves as a control point for a cubic Bezier arc.
      CONTOUR_CURVE_TAG_OFF_CUBIC);
   for ContourPointTag use
     (CONTOUR_CURVE_TAG_OFF_CONIC => 0,
      CONTOUR_CURVE_TAG_ON => 1,
      CONTOUR_CURVE_TAG_OFF_CUBIC => 2);
   for ContourPointTag'Size use 64;

   type SpacingType is
      --  Spacing for each glyph.
     (SPACING_GLYPH,
      --  Spacing for the space character.
      SPACING_SPACE,
      --  Spacing at the top of the line.
      SPACING_TOP,
      --  Spacing at the bottom of the line.
      SPACING_BOTTOM,
      --  Represents the size of the SpacingType enum.
      SPACING_MAX);
   for SpacingType use
     (SPACING_GLYPH => 0,
      SPACING_SPACE => 1,
      SPACING_TOP => 2,
      SPACING_BOTTOM => 3,
      SPACING_MAX => 4);
   for SpacingType'Size use 64;

   type FontStyle is new Interfaces.Unsigned_64;
   --  Font is bold.
   FONT_BOLD        : constant FontStyle := 1;
   --  Font is italic or oblique.
   FONT_ITALIC      : constant FontStyle := 2;
   --  Font has fixed-width characters (also known as monospace).
   FONT_FIXED_WIDTH : constant FontStyle := 4;

   type StructuredTextParser is
      --  Use default Unicode BiDi algorithm.
     (STRUCTURED_TEXT_DEFAULT,
      --  BiDi override for URI.
      STRUCTURED_TEXT_URI,
      --  BiDi override for file path.
      STRUCTURED_TEXT_FILE,
      --  BiDi override for email.
      STRUCTURED_TEXT_EMAIL,
      --  BiDi override for lists. Structured text options: list separator String.
      STRUCTURED_TEXT_LIST,
      --  BiDi override for GDScript.
      STRUCTURED_TEXT_GDSCRIPT,
      --  User defined structured text BiDi override function.
      STRUCTURED_TEXT_CUSTOM);
   for StructuredTextParser use
     (STRUCTURED_TEXT_DEFAULT => 0,
      STRUCTURED_TEXT_URI => 1,
      STRUCTURED_TEXT_FILE => 2,
      STRUCTURED_TEXT_EMAIL => 3,
      STRUCTURED_TEXT_LIST => 4,
      STRUCTURED_TEXT_GDSCRIPT => 5,
      STRUCTURED_TEXT_CUSTOM => 6);
   for StructuredTextParser'Size use 64;

   type FixedSizeScaleMode is
      --  Bitmap font is not scaled.
     (FIXED_SIZE_SCALE_DISABLE,
      --  Bitmap font is scaled to the closest integer multiple of the font's fixed size. This is the
      --  recommended option for pixel art fonts.
      FIXED_SIZE_SCALE_INTEGER_ONLY,
      --  Bitmap font is scaled to an arbitrary (fractional) size. This is the recommended option for
      --  non-pixel art fonts.
      FIXED_SIZE_SCALE_ENABLED);
   for FixedSizeScaleMode use
     (FIXED_SIZE_SCALE_DISABLE => 0,
      FIXED_SIZE_SCALE_INTEGER_ONLY => 1,
      FIXED_SIZE_SCALE_ENABLED => 2);
   for FixedSizeScaleMode'Size use 64;

   --  Returns true if the server supports a feature.
   function Has_Feature (Self : Godot.TextServer.TextServer; Feature_Value : Godot.TextServer.Feature) return Boolean;

   --  Returns the name of the server interface.
   function Get_Name (Self : Godot.TextServer.TextServer) return Godot.GString;

   --  Returns the short name of the server interface. This short name can be used as a value for the
   --  --text-driver command line argument ($DOCS_URL/tutorials/editor/command_line_tutorial.html) (the full name
   --  is also supported for compatibility, but it must be quoted if it contains spaces).
   function Get_Short_Name (Self : Godot.TextServer.TextServer) return Godot.GString;

   --  Returns text server features, see Feature.
   function Get_Features (Self : Godot.TextServer.TextServer) return Long_Long_Integer;

   --  Loads optional TextServer database (e.g. ICU break iterators and dictionaries).
   --  Note: This function should be called before any other TextServer functions used, otherwise it won't have
   --  any effect.
   function Load_Support_Data (Self : Godot.TextServer.TextServer; Filename : Godot.GString) return Boolean;

   --  Returns default TextServer database (e.g. ICU break iterators and dictionaries) filename.
   function Get_Support_Data_Filename (Self : Godot.TextServer.TextServer) return Godot.GString;

   --  Returns TextServer database (e.g. ICU break iterators and dictionaries) description.
   function Get_Support_Data_Info (Self : Godot.TextServer.TextServer) return Godot.GString;

   --  Saves optional TextServer database (e.g. ICU break iterators and dictionaries) to the file.
   --  Note: This function is used by during project export, to include TextServer database.
   function Save_Support_Data (Self : Godot.TextServer.TextServer; Filename : Godot.GString) return Boolean;

   --  Returns default TextServer database (e.g. ICU break iterators and dictionaries).
   function Get_Support_Data (Self : Godot.TextServer.TextServer) return Godot.PackedByteArray;

   --  Returns true if the locale requires text server support data for line/word breaking.
   function Is_Locale_Using_Support_Data (Self : Godot.TextServer.TextServer; Locale : Godot.GString) return Boolean;

   --  Returns true if locale is right-to-left.
   function Is_Locale_Right_To_Left (Self : Godot.TextServer.TextServer; Locale : Godot.GString) return Boolean;

   --  Converts the given readable name of a feature, variation, script, or language to an OpenType tag.
   function Name_To_Tag (Self : Godot.TextServer.TextServer; Name : Godot.GString) return Long_Long_Integer;

   --  Converts the given OpenType tag to the readable name of a feature, variation, script, or language.
   function Tag_To_Name (Self : Godot.TextServer.TextServer; Tag : Long_Long_Integer) return Godot.GString;

   --  Returns true if Rid is valid resource owned by this text server.
   function Has (Self : Godot.TextServer.TextServer; Rid_Value : Godot.RID) return Boolean;

   --  Frees an object created by this TextServer.
   procedure Free_Rid (Self : Godot.TextServer.TextServer; Rid_Value : Godot.RID);

   --  Creates a new, empty font cache entry resource. To free the resulting resource, use the Free_Rid method.
   function Create_Font (Self : Godot.TextServer.TextServer) return Godot.RID;

   --  Creates a new variation existing font which is reusing the same glyph cache and font data. To free the
   --  resulting resource, use the Free_Rid method.
   function Create_Font_Linked_Variation (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.RID;

   --  Sets font source data, e.g contents of the dynamic font source file.
   procedure Font_Set_Data
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Data     : Godot.PackedByteArray);

   --  Sets an active face index in the TrueType / OpenType collection.
   procedure Font_Set_Face_Index
     (Self       : Godot.TextServer.TextServer;
      Font_Rid   : Godot.RID;
      Face_Index : Long_Long_Integer);

   --  Returns an active face index in the TrueType / OpenType collection.
   function Font_Get_Face_Index (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer;

   --  Returns number of faces in the TrueType / OpenType collection.
   function Font_Get_Face_Count (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer;

   --  Sets the font style flags.
   --  Note: This value is used for font matching only and will not affect font rendering. Use
   --  Font_Set_Face_Index, Font_Set_Variation_Coordinates, Font_Set_Embolden, or Font_Set_Transform instead.
   procedure Font_Set_Style
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Style    : Godot.TextServer.FontStyle);

   --  Returns font style flags.
   function Font_Get_Style
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.TextServer.FontStyle;

   --  Sets the font family name.
   procedure Font_Set_Name
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Name     : Godot.GString);

   --  Returns font family name.
   function Font_Get_Name (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.GString;

   --  Returns Dictionary with OpenType font name strings (localized font names, version, description, license
   --  information, sample text, etc.).
   function Font_Get_Ot_Name_Strings
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.Dictionary;

   --  Sets the font style name.
   procedure Font_Set_Style_Name
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Name     : Godot.GString);

   --  Returns font style name.
   function Font_Get_Style_Name (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.GString;

   --  Sets weight (boldness) of the font. A value in the 100...999 range, normal font weight is 400, bold font
   --  weight is 700.
   --  Note: This value is used for font matching only and will not affect font rendering. Use
   --  Font_Set_Face_Index, Font_Set_Variation_Coordinates, or Font_Set_Embolden instead.
   procedure Font_Set_Weight
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Weight   : Long_Long_Integer);

   --  Returns weight (boldness) of the font. A value in the 100...999 range, normal font weight is 400, bold
   --  font weight is 700.
   function Font_Get_Weight (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer;

   --  Sets font stretch amount, compared to a normal width. A percentage value between 50% and 200%.
   --  Note: This value is used for font matching only and will not affect font rendering. Use
   --  Font_Set_Face_Index, Font_Set_Variation_Coordinates, or Font_Set_Transform instead.
   procedure Font_Set_Stretch
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Weight   : Long_Long_Integer);

   --  Returns font stretch amount, compared to a normal width. A percentage value between 50% and 200%.
   function Font_Get_Stretch (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer;

   --  Sets font anti-aliasing mode.
   procedure Font_Set_Antialiasing
     (Self         : Godot.TextServer.TextServer;
      Font_Rid     : Godot.RID;
      Antialiasing : Godot.TextServer.FontAntialiasing);

   --  Returns font anti-aliasing mode.
   function Font_Get_Antialiasing
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.TextServer.FontAntialiasing;

   --  If set to true, embedded font bitmap loading is disabled (bitmap-only and color fonts ignore this
   --  property).
   procedure Font_Set_Disable_Embedded_Bitmaps
     (Self                     : Godot.TextServer.TextServer;
      Font_Rid                 : Godot.RID;
      Disable_Embedded_Bitmaps : Boolean);

   --  Returns whether the font's embedded bitmap loading is disabled.
   function Font_Get_Disable_Embedded_Bitmaps
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Boolean;

   --  If set to true font texture mipmap generation is enabled.
   procedure Font_Set_Generate_Mipmaps
     (Self             : Godot.TextServer.TextServer;
      Font_Rid         : Godot.RID;
      Generate_Mipmaps : Boolean);

   --  Returns true if font texture mipmap generation is enabled.
   function Font_Get_Generate_Mipmaps (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Boolean;

   --  If set to true, glyphs of all sizes are rendered using single multichannel signed distance field generated
   --  from the dynamic font vector data. MSDF rendering allows displaying the font at any scaling factor without
   --  blurriness, and without incurring a CPU cost when the font size changes (since the font no longer needs to
   --  be rasterized on the CPU). As a downside, font hinting is not available with MSDF. The lack of font
   --  hinting may result in less crisp and less readable fonts at small sizes.
   --  Note: MSDF font rendering does not render glyphs with overlapping shapes correctly. Overlapping shapes are
   --  not valid per the OpenType standard, but are still commonly found in many font files, especially those
   --  converted by Google Fonts. To avoid issues with overlapping glyphs, consider downloading the font file
   --  directly from the type foundry instead of relying on Google Fonts.
   procedure Font_Set_Multichannel_Signed_Distance_Field
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Msdf     : Boolean);

   --  Returns true if glyphs of all sizes are rendered using single multichannel signed distance field generated
   --  from the dynamic font vector data.
   function Font_Is_Multichannel_Signed_Distance_Field
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Boolean;

   --  Sets the width of the range around the shape between the minimum and maximum representable signed
   --  distance.
   procedure Font_Set_Msdf_Pixel_Range
     (Self             : Godot.TextServer.TextServer;
      Font_Rid         : Godot.RID;
      Msdf_Pixel_Range : Long_Long_Integer);

   --  Returns the width of the range around the shape between the minimum and maximum representable signed
   --  distance.
   function Font_Get_Msdf_Pixel_Range
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Long_Long_Integer;

   --  Sets source font size used to generate MSDF textures.
   procedure Font_Set_Msdf_Size
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Msdf_Size : Long_Long_Integer);

   --  Returns source font size used to generate MSDF textures.
   function Font_Get_Msdf_Size (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer;

   --  Sets bitmap font fixed size. If set to value greater than zero, same cache entry will be used for all font
   --  sizes.
   procedure Font_Set_Fixed_Size
     (Self       : Godot.TextServer.TextServer;
      Font_Rid   : Godot.RID;
      Fixed_Size : Long_Long_Integer);

   --  Returns bitmap font fixed size.
   function Font_Get_Fixed_Size (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer;

   --  Sets bitmap font scaling mode. This property is used only if fixed_size is greater than zero.
   procedure Font_Set_Fixed_Size_Scale_Mode
     (Self                  : Godot.TextServer.TextServer;
      Font_Rid              : Godot.RID;
      Fixed_Size_Scale_Mode : Godot.TextServer.FixedSizeScaleMode);

   --  Returns bitmap font scaling mode.
   function Font_Get_Fixed_Size_Scale_Mode
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.TextServer.FixedSizeScaleMode;

   --  If set to true, system fonts can be automatically used as fallbacks.
   procedure Font_Set_Allow_System_Fallback
     (Self                  : Godot.TextServer.TextServer;
      Font_Rid              : Godot.RID;
      Allow_System_Fallback : Boolean);

   --  Returns true if system fonts can be automatically used as fallbacks.
   function Font_Is_Allow_System_Fallback (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Boolean;

   --  Frees all automatically loaded system fonts.
   procedure Font_Clear_System_Fallback_Cache (Self : Godot.TextServer.TextServer);

   --  If set to true auto-hinting is preferred over font built-in hinting.
   procedure Font_Set_Force_Autohinter
     (Self             : Godot.TextServer.TextServer;
      Font_Rid         : Godot.RID;
      Force_Autohinter : Boolean);

   --  Returns true if auto-hinting is supported and preferred over font built-in hinting. Used by dynamic fonts
   --  only.
   function Font_Is_Force_Autohinter (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Boolean;

   --  If set to true, color modulation is applied when drawing colored glyphs, otherwise it's applied to the
   --  monochrome glyphs only.
   procedure Font_Set_Modulate_Color_Glyphs
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Modulate : Boolean);

   --  Returns true if color modulation is applied when drawing the font's colored glyphs.
   function Font_Is_Modulate_Color_Glyphs (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Boolean;

   --  Returns the number of predefined color palettes. Palette contains all colors used to render font glyphs.
   --  Each palette has the same number of colors.
   function Font_Get_Palette_Count
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Long_Long_Integer;

   --  Returns the name of the predefined color palette at Index. Palette contains all colors used to render font
   --  glyphs. Each palette has the same number of colors.
   function Font_Get_Palette_Name
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Index    : Long_Long_Integer) return Godot.GString;

   --  Returns the array in the predefined color palette at Index. Palette contains all colors used to render
   --  font glyphs. Each palette has the same number of colors. Colors can be overridden using
   --  Font_Set_Palette_Custom_Colors.
   function Font_Get_Palette_Colors
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Index    : Long_Long_Integer) return Godot.PackedColorArray;

   --  Sets array of custom colors to override predefined palette. Set to empty array to reset overrides. Use
   --  Color(0, 0, 0, 0), to keep predefined palette color at specific position.
   procedure Font_Set_Palette_Custom_Colors
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Colors   : Godot.PackedColorArray);

   --  Returns array of custom colors to override predefined palette.
   function Font_Get_Palette_Custom_Colors
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.PackedColorArray;

   --  Returns used palette index.
   function Font_Get_Used_Palette (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer;

   --  Sets used palette index.
   procedure Font_Set_Used_Palette
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Index    : Long_Long_Integer);

   --  Sets font hinting mode. Used by dynamic fonts only.
   procedure Font_Set_Hinting
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Hinting_Value : Godot.TextServer.Hinting);

   --  Returns the font hinting mode. Used by dynamic fonts only.
   function Font_Get_Hinting
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.TextServer.Hinting;

   --  Sets font subpixel glyph positioning mode.
   procedure Font_Set_Subpixel_Positioning
     (Self                 : Godot.TextServer.TextServer;
      Font_Rid             : Godot.RID;
      Subpixel_Positioning : Godot.TextServer.SubpixelPositioning);

   --  Returns font subpixel glyph positioning mode.
   function Font_Get_Subpixel_Positioning
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.TextServer.SubpixelPositioning;

   --  Sets glyph position rounding behavior. If set to true, when aligning glyphs to the pixel boundaries
   --  rounding remainders are accumulated to ensure more uniform glyph distribution. This setting has no effect
   --  if subpixel positioning is enabled.
   procedure Font_Set_Keep_Rounding_Remainders
     (Self                     : Godot.TextServer.TextServer;
      Font_Rid                 : Godot.RID;
      Keep_Rounding_Remainders : Boolean);

   --  Returns glyph position rounding behavior. If set to true, when aligning glyphs to the pixel boundaries
   --  rounding remainders are accumulated to ensure more uniform glyph distribution. This setting has no effect
   --  if subpixel positioning is enabled.
   function Font_Get_Keep_Rounding_Remainders
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Boolean;

   --  Sets font embolden strength. If Strength is not equal to zero, emboldens the font outlines. Negative
   --  values reduce the outline thickness.
   procedure Font_Set_Embolden
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Strength : Long_Float);

   --  Returns font embolden strength.
   function Font_Get_Embolden (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Float;

   --  Sets the spacing for Spacing to Value in pixels (not relative to the font size).
   procedure Font_Set_Spacing
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Spacing  : Godot.TextServer.SpacingType;
      Value    : Long_Long_Integer);

   --  Returns the spacing for Spacing in pixels (not relative to the font size).
   function Font_Get_Spacing
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Spacing  : Godot.TextServer.SpacingType) return Long_Long_Integer;

   --  Sets extra baseline offset (as a fraction of font height).
   procedure Font_Set_Baseline_Offset
     (Self            : Godot.TextServer.TextServer;
      Font_Rid        : Godot.RID;
      Baseline_Offset : Long_Float);

   --  Returns extra baseline offset (as a fraction of font height).
   function Font_Get_Baseline_Offset (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Float;

   --  Sets 2D transform, applied to the font outlines, can be used for slanting, flipping, and rotating glyphs.
   --  For example, to simulate italic typeface by slanting, apply the following transform Transform2D(1.0,
   --  slant, 0.0, 1.0, 0.0, 0.0).
   procedure Font_Set_Transform
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Transform : Godot.Transform2D);

   --  Returns 2D transform applied to the font outlines.
   function Font_Get_Transform (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.Transform2D;

   --  Sets variation coordinates for the specified font cache entry. See Font_Supported_Variation_List for more
   --  info.
   procedure Font_Set_Variation_Coordinates
     (Self                  : Godot.TextServer.TextServer;
      Font_Rid              : Godot.RID;
      Variation_Coordinates : Godot.Dictionary);

   --  Returns variation coordinates for the specified font cache entry. See Font_Supported_Variation_List for
   --  more info.
   function Font_Get_Variation_Coordinates
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.Dictionary;

   --  If set to a positive value, overrides the oversampling factor of the viewport this font is used in. See
   --  Viewport.oversampling. This value doesn't override the [code skip-lint]oversampling[/code] parameter of
   --  [code skip-lint]draw_*[/code] methods. Used by dynamic fonts only.
   procedure Font_Set_Oversampling
     (Self         : Godot.TextServer.TextServer;
      Font_Rid     : Godot.RID;
      Oversampling : Long_Float);

   --  Returns oversampling factor override. If set to a positive value, overrides the oversampling factor of the
   --  viewport this font is used in. See Viewport.oversampling. This value doesn't override the [code
   --  skip-lint]oversampling[/code] parameter of [code skip-lint]draw_*[/code] methods. Used by dynamic fonts
   --  only.
   function Font_Get_Oversampling (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Float;

   --  Returns list of the font sizes in the cache. Each size is Vector2i with font size and outline size.
   --  Godot types: the result is Array[Vector2i].
   function Font_Get_Size_Cache_List (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.GArray;

   --  Removes all font sizes from the cache entry.
   procedure Font_Clear_Size_Cache (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID);

   --  Removes specified font size from the cache entry.
   procedure Font_Remove_Size_Cache
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i);

   --  Returns font cache information, each entry contains the following fields: Vector2i size_px - font size in
   --  pixels, float viewport_oversampling - viewport oversampling factor, int glyphs - number of rendered
   --  glyphs, int textures - number of used textures, int textures_size - size of texture data in bytes.
   --  Godot types: the result is Array[Dictionary].
   function Font_Get_Size_Cache_Info (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.GArray;

   --  Sets the font ascent (number of pixels above the baseline).
   procedure Font_Set_Ascent
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer;
      Ascent   : Long_Float);

   --  Returns the font ascent (number of pixels above the baseline).
   function Font_Get_Ascent
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Long_Float;

   --  Sets the font descent (number of pixels below the baseline).
   procedure Font_Set_Descent
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer;
      Descent  : Long_Float);

   --  Returns the font descent (number of pixels below the baseline).
   function Font_Get_Descent
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Long_Float;

   --  Sets pixel offset of the underline below the baseline.
   procedure Font_Set_Underline_Position
     (Self               : Godot.TextServer.TextServer;
      Font_Rid           : Godot.RID;
      Size               : Long_Long_Integer;
      Underline_Position : Long_Float);

   --  Returns pixel offset of the underline below the baseline.
   function Font_Get_Underline_Position
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Long_Float;

   --  Sets thickness of the underline in pixels.
   procedure Font_Set_Underline_Thickness
     (Self                : Godot.TextServer.TextServer;
      Font_Rid            : Godot.RID;
      Size                : Long_Long_Integer;
      Underline_Thickness : Long_Float);

   --  Returns thickness of the underline in pixels.
   function Font_Get_Underline_Thickness
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Long_Float;

   --  Sets scaling factor of the color bitmap font.
   procedure Font_Set_Scale
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer;
      Scale    : Long_Float);

   --  Returns scaling factor of the color bitmap font.
   function Font_Get_Scale
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Long_Float;

   --  Returns number of textures used by font cache entry.
   function Font_Get_Texture_Count
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i) return Long_Long_Integer;

   --  Removes all textures from font cache entry.
   --  Note: This function will not remove glyphs associated with the texture, use Font_Remove_Glyph to remove
   --  them manually.
   procedure Font_Clear_Textures
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i);

   --  Removes specified texture from the cache entry.
   --  Note: This function will not remove glyphs associated with the texture, remove them manually, using
   --  Font_Remove_Glyph.
   procedure Font_Remove_Texture
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Size          : Godot.Vector2i;
      Texture_Index : Long_Long_Integer);

   --  Sets font cache texture image data.
   procedure Font_Set_Texture_Image
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Size          : Godot.Vector2i;
      Texture_Index : Long_Long_Integer;
      Image_Value   : Godot.Image.Image'Class);

   --  Returns font cache texture image data.
   function Font_Get_Texture_Image
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Size          : Godot.Vector2i;
      Texture_Index : Long_Long_Integer) return Godot.Image.Image'Class;

   --  Sets array containing glyph packing data.
   procedure Font_Set_Texture_Offsets
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Size          : Godot.Vector2i;
      Texture_Index : Long_Long_Integer;
      Offset        : Godot.PackedInt32Array);

   --  Returns array containing glyph packing data.
   function Font_Get_Texture_Offsets
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Size          : Godot.Vector2i;
      Texture_Index : Long_Long_Integer) return Godot.PackedInt32Array;

   --  Returns list of rendered glyphs in the cache entry.
   function Font_Get_Glyph_List
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i) return Godot.PackedInt32Array;

   --  Removes all rendered glyph information from the cache entry.
   --  Note: This function will not remove textures associated with the glyphs, use Font_Remove_Texture to remove
   --  them manually.
   procedure Font_Clear_Glyphs
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i);

   --  Removes specified rendered glyph information from the cache entry.
   --  Note: This function will not remove textures associated with the glyphs, use Font_Remove_Texture to remove
   --  them manually.
   procedure Font_Remove_Glyph
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer);

   --  Returns glyph advance (offset of the next glyph).
   --  Note: Advance for glyphs outlines is the same as the base glyph advance and is not saved.
   function Font_Get_Glyph_Advance
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer;
      Glyph    : Long_Long_Integer) return Godot.Vector2;

   --  Sets glyph advance (offset of the next glyph).
   --  Note: Advance for glyphs outlines is the same as the base glyph advance and is not saved.
   procedure Font_Set_Glyph_Advance
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer;
      Glyph    : Long_Long_Integer;
      Advance  : Godot.Vector2);

   --  Returns glyph offset from the baseline.
   function Font_Get_Glyph_Offset
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Godot.Vector2;

   --  Sets glyph offset from the baseline.
   procedure Font_Set_Glyph_Offset
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer;
      Offset   : Godot.Vector2);

   --  Returns size of the glyph.
   function Font_Get_Glyph_Size
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Godot.Vector2;

   --  Sets size of the glyph.
   procedure Font_Set_Glyph_Size
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer;
      Gl_Size  : Godot.Vector2);

   --  Returns rectangle in the cache texture containing the glyph.
   function Font_Get_Glyph_Uv_Rect
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Godot.Rect2;

   --  Sets rectangle in the cache texture containing the glyph.
   procedure Font_Set_Glyph_Uv_Rect
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer;
      Uv_Rect  : Godot.Rect2);

   --  Returns index of the cache texture containing the glyph.
   function Font_Get_Glyph_Texture_Idx
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Long_Long_Integer;

   --  Sets index of the cache texture containing the glyph.
   procedure Font_Set_Glyph_Texture_Idx
     (Self        : Godot.TextServer.TextServer;
      Font_Rid    : Godot.RID;
      Size        : Godot.Vector2i;
      Glyph       : Long_Long_Integer;
      Texture_Idx : Long_Long_Integer);

   --  Returns resource ID of the cache texture containing the glyph.
   --  Note: If there are pending glyphs to render, calling this function might trigger the texture cache update.
   function Font_Get_Glyph_Texture_Rid
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Godot.RID;

   --  Returns size of the cache texture containing the glyph.
   --  Note: If there are pending glyphs to render, calling this function might trigger the texture cache update.
   function Font_Get_Glyph_Texture_Size
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Godot.Vector2;

   --  Returns outline contours of the glyph as a Dictionary with the following contents:
   --  points - PackedVector3Array, containing outline points. x and y are point coordinates. z is the type of
   --  the point, using the ContourPointTag values.
   --  contours - PackedInt32Array, containing indices the end points of each contour.
   --  orientation - bool, contour orientation. If true, clockwise contours must be filled.
   --  - Two successive CONTOUR_CURVE_TAG_ON points indicate a line segment.
   --  - One CONTOUR_CURVE_TAG_OFF_CONIC point between two CONTOUR_CURVE_TAG_ON points indicates a single conic
   --  (quadratic) Bezier arc.
   --  - Two CONTOUR_CURVE_TAG_OFF_CUBIC points between two CONTOUR_CURVE_TAG_ON points indicate a single cubic
   --  Bezier arc.
   --  - Two successive CONTOUR_CURVE_TAG_OFF_CONIC points indicate two successive conic (quadratic) Bezier arcs
   --  with a virtual CONTOUR_CURVE_TAG_ON point at their middle.
   --  - Each contour is closed. The last point of a contour uses the first point of a contour as its next point,
   --  and vice versa. The first point can be CONTOUR_CURVE_TAG_OFF_CONIC point.
   function Font_Get_Glyph_Contours
     (Self  : Godot.TextServer.TextServer;
      Font  : Godot.RID;
      Size  : Long_Long_Integer;
      Index : Long_Long_Integer) return Godot.Dictionary;

   --  Returns list of the kerning overrides.
   --  Godot types: the result is Array[Vector2i].
   function Font_Get_Kerning_List
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Godot.GArray;

   --  Removes all kerning overrides.
   procedure Font_Clear_Kerning_Map
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer);

   --  Removes kerning override for the pair of glyphs.
   procedure Font_Remove_Kerning
     (Self       : Godot.TextServer.TextServer;
      Font_Rid   : Godot.RID;
      Size       : Long_Long_Integer;
      Glyph_Pair : Godot.Vector2i);

   --  Sets kerning for the pair of glyphs.
   procedure Font_Set_Kerning
     (Self       : Godot.TextServer.TextServer;
      Font_Rid   : Godot.RID;
      Size       : Long_Long_Integer;
      Glyph_Pair : Godot.Vector2i;
      Kerning    : Godot.Vector2);

   --  Returns kerning for the pair of glyphs.
   function Font_Get_Kerning
     (Self       : Godot.TextServer.TextServer;
      Font_Rid   : Godot.RID;
      Size       : Long_Long_Integer;
      Glyph_Pair : Godot.Vector2i) return Godot.Vector2;

   --  Returns the glyph index of a Char, optionally modified by the Variation_Selector. See
   --  Font_Get_Char_From_Glyph_Index.
   function Font_Get_Glyph_Index
     (Self               : Godot.TextServer.TextServer;
      Font_Rid           : Godot.RID;
      Size               : Long_Long_Integer;
      Char               : Long_Long_Integer;
      Variation_Selector : Long_Long_Integer) return Long_Long_Integer;

   --  Returns character code associated with Glyph_Index, or 0 if Glyph_Index is invalid. See
   --  Font_Get_Glyph_Index.
   function Font_Get_Char_From_Glyph_Index
     (Self        : Godot.TextServer.TextServer;
      Font_Rid    : Godot.RID;
      Size        : Long_Long_Integer;
      Glyph_Index : Long_Long_Integer) return Long_Long_Integer;

   --  Returns true if a Unicode Char is available in the font.
   function Font_Has_Char
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Char     : Long_Long_Integer) return Boolean;

   --  Returns a string containing all the characters available in the font.
   function Font_Get_Supported_Chars (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.GString;

   --  Returns an array containing all glyph indices in the font.
   function Font_Get_Supported_Glyphs
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.PackedInt32Array;

   --  Renders the range of characters to the font cache texture.
   procedure Font_Render_Range
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Size      : Godot.Vector2i;
      Start     : Long_Long_Integer;
      End_Value : Long_Long_Integer);

   --  Renders specified glyph to the font cache texture.
   procedure Font_Render_Glyph
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Index    : Long_Long_Integer);

   --  Draws single glyph into a canvas item at the position, using Font_Rid at the size Size. If Oversampling is
   --  greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are
   --  used.
   --  Note: Glyph index is specific to the font, use glyphs indices returned by Shaped_Text_Get_Glyphs or
   --  Font_Get_Glyph_Index.
   --  Note: If there are pending glyphs to render, calling this function might trigger the texture cache update.
   procedure Font_Draw_Glyph
     (Self         : Godot.TextServer.TextServer;
      Font_Rid     : Godot.RID;
      Canvas       : Godot.RID;
      Size         : Long_Long_Integer;
      Pos          : Godot.Vector2;
      Index        : Long_Long_Integer;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Draws single glyph outline of size Outline_Size into a canvas item at the position, using Font_Rid at the
   --  size Size. If Oversampling is greater than zero, it is used as font oversampling factor, otherwise
   --  viewport oversampling settings are used.
   --  Note: Glyph index is specific to the font, use glyphs indices returned by Shaped_Text_Get_Glyphs or
   --  Font_Get_Glyph_Index.
   --  Note: If there are pending glyphs to render, calling this function might trigger the texture cache update.
   procedure Font_Draw_Glyph_Outline
     (Self         : Godot.TextServer.TextServer;
      Font_Rid     : Godot.RID;
      Canvas       : Godot.RID;
      Size         : Long_Long_Integer;
      Outline_Size : Long_Long_Integer;
      Pos          : Godot.Vector2;
      Index        : Long_Long_Integer;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Returns true if the font supports the given language (as a ISO 639
   --  (https://en.wikipedia.org/wiki/ISO_639-1) code).
   function Font_Is_Language_Supported
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Language : Godot.GString) return Boolean;

   --  Adds override for Font_Is_Language_Supported.
   procedure Font_Set_Language_Support_Override
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Language  : Godot.GString;
      Supported : Boolean);

   --  Returns true if support override is enabled for the Language.
   function Font_Get_Language_Support_Override
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Language : Godot.GString) return Boolean;

   --  Remove language support override.
   procedure Font_Remove_Language_Support_Override
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Language : Godot.GString);

   --  Returns list of language support overrides.
   function Font_Get_Language_Support_Overrides
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.PackedStringArray;

   --  Returns true if the font supports the given script (as a ISO 15924
   --  (https://en.wikipedia.org/wiki/ISO_15924) code).
   function Font_Is_Script_Supported
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Script   : Godot.GString) return Boolean;

   --  Adds override for Font_Is_Script_Supported.
   procedure Font_Set_Script_Support_Override
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Script    : Godot.GString;
      Supported : Boolean);

   --  Returns true if support override is enabled for the Script.
   function Font_Get_Script_Support_Override
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Script   : Godot.GString) return Boolean;

   --  Removes script support override.
   procedure Font_Remove_Script_Support_Override
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Script   : Godot.GString);

   --  Returns list of script support overrides.
   function Font_Get_Script_Support_Overrides
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.PackedStringArray;

   --  Sets font OpenType feature set override.
   procedure Font_Set_Opentype_Feature_Overrides
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Overrides : Godot.Dictionary);

   --  Returns font OpenType feature set override.
   function Font_Get_Opentype_Feature_Overrides
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.Dictionary;

   --  Returns the dictionary of the supported OpenType features.
   function Font_Supported_Feature_List
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.Dictionary;

   --  Returns the dictionary of the supported OpenType variation coordinates.
   function Font_Supported_Variation_List
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.Dictionary;

   --  This method does nothing and always returns 1.0.
   function Font_Get_Global_Oversampling (Self : Godot.TextServer.TextServer) return Long_Float;

   --  This method does nothing.
   procedure Font_Set_Global_Oversampling (Self : Godot.TextServer.TextServer; Oversampling : Long_Float);

   --  Returns size of the replacement character (box with character hexadecimal code that is drawn in place of
   --  invalid characters).
   function Get_Hex_Code_Box_Size
     (Self  : Godot.TextServer.TextServer;
      Size  : Long_Long_Integer;
      Index : Long_Long_Integer) return Godot.Vector2;

   --  Draws box displaying character hexadecimal code. Used for replacing missing characters.
   procedure Draw_Hex_Code_Box
     (Self        : Godot.TextServer.TextServer;
      Canvas      : Godot.RID;
      Size        : Long_Long_Integer;
      Pos         : Godot.Vector2;
      Index       : Long_Long_Integer;
      Color_Value : Godot.Color);

   --  Creates a new buffer for complex text layout, with the given Direction and Orientation. To free the
   --  resulting buffer, use Free_Rid method.
   --  Note: Direction is ignored if server does not support FEATURE_BIDI_LAYOUT feature (supported by
   --  TextServerAdvanced).
   --  Note: Orientation is ignored if server does not support FEATURE_VERTICAL_LAYOUT feature (supported by
   --  TextServerAdvanced).
   function Create_Shaped_Text
     (Self              : Godot.TextServer.TextServer;
      Direction_Value   : Godot.TextServer.Direction := Godot.TextServer.DIRECTION_AUTO;
      Orientation_Value : Godot.TextServer.Orientation := Godot.TextServer.ORIENTATION_HORIZONTAL) return Godot.RID;

   --  Clears text buffer (removes text and inline objects).
   procedure Shaped_Text_Clear (Self : Godot.TextServer.TextServer; Rid_Value : Godot.RID);

   --  Duplicates shaped text buffer.
   function Shaped_Text_Duplicate (Self : Godot.TextServer.TextServer; Rid_Value : Godot.RID) return Godot.RID;

   --  Sets desired text direction. If set to DIRECTION_AUTO, direction will be detected based on the buffer
   --  contents and current locale.
   --  Note: Direction is ignored if server does not support FEATURE_BIDI_LAYOUT feature (supported by
   --  TextServerAdvanced).
   procedure Shaped_Text_Set_Direction
     (Self            : Godot.TextServer.TextServer;
      Shaped          : Godot.RID;
      Direction_Value : Godot.TextServer.Direction := Godot.TextServer.DIRECTION_AUTO);

   --  Returns direction of the text.
   function Shaped_Text_Get_Direction
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.TextServer.Direction;

   --  Returns direction of the text, inferred by the BiDi algorithm.
   function Shaped_Text_Get_Inferred_Direction
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.TextServer.Direction;

   --  Overrides BiDi for the structured text.
   --  Override ranges should cover full source text without overlaps. BiDi algorithm will be used on each range
   --  separately.
   procedure Shaped_Text_Set_Bidi_Override
     (Self     : Godot.TextServer.TextServer;
      Shaped   : Godot.RID;
      Override : Godot.GArray);

   --  Sets custom punctuation character list, used for word breaking. If set to empty string, server defaults
   --  are used.
   procedure Shaped_Text_Set_Custom_Punctuation
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Punct  : Godot.GString);

   --  Returns custom punctuation character list, used for word breaking. If set to empty string, server defaults
   --  are used.
   function Shaped_Text_Get_Custom_Punctuation
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.GString;

   --  Sets ellipsis character used for text clipping.
   procedure Shaped_Text_Set_Custom_Ellipsis
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Char   : Long_Long_Integer);

   --  Returns ellipsis character used for text clipping.
   function Shaped_Text_Get_Custom_Ellipsis
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Long_Integer;

   --  Sets desired text orientation.
   --  Note: Orientation is ignored if server does not support FEATURE_VERTICAL_LAYOUT feature (supported by
   --  TextServerAdvanced).
   procedure Shaped_Text_Set_Orientation
     (Self              : Godot.TextServer.TextServer;
      Shaped            : Godot.RID;
      Orientation_Value : Godot.TextServer.Orientation := Godot.TextServer.ORIENTATION_HORIZONTAL);

   --  Returns text orientation.
   function Shaped_Text_Get_Orientation
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.TextServer.Orientation;

   --  If set to true text buffer will display invalid characters as hexadecimal codes, otherwise nothing is
   --  displayed.
   procedure Shaped_Text_Set_Preserve_Invalid
     (Self    : Godot.TextServer.TextServer;
      Shaped  : Godot.RID;
      Enabled : Boolean);

   --  Returns true if text buffer is configured to display hexadecimal codes in place of invalid characters.
   --  Note: If set to false, nothing is displayed in place of invalid characters.
   function Shaped_Text_Get_Preserve_Invalid (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Boolean;

   --  If set to true text buffer will display control characters.
   procedure Shaped_Text_Set_Preserve_Control
     (Self    : Godot.TextServer.TextServer;
      Shaped  : Godot.RID;
      Enabled : Boolean);

   --  Returns true if text buffer is configured to display control characters.
   function Shaped_Text_Get_Preserve_Control (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Boolean;

   --  Sets extra spacing added between glyphs or lines in pixels.
   procedure Shaped_Text_Set_Spacing
     (Self    : Godot.TextServer.TextServer;
      Shaped  : Godot.RID;
      Spacing : Godot.TextServer.SpacingType;
      Value   : Long_Long_Integer);

   --  Returns extra spacing added between glyphs or lines in pixels.
   function Shaped_Text_Get_Spacing
     (Self    : Godot.TextServer.TextServer;
      Shaped  : Godot.RID;
      Spacing : Godot.TextServer.SpacingType) return Long_Long_Integer;

   --  Adds text span and font to draw it to the text buffer.
   --  Godot types: Fonts is Array[RID].
   function Shaped_Text_Add_String
     (Self              : Godot.TextServer.TextServer;
      Shaped            : Godot.RID;
      Text              : Godot.GString;
      Fonts             : Godot.GArray;
      Size              : Long_Long_Integer;
      Opentype_Features : Godot.Dictionary := Godot.Empty;
      Language          : Godot.GString := "";
      Meta              : Godot.Variant := Godot.NIL) return Boolean;

   --  Adds inline object to the text buffer, Key must be unique. In the text, object is represented as Length
   --  object replacement characters.
   function Shaped_Text_Add_Object
     (Self         : Godot.TextServer.TextServer;
      Shaped       : Godot.RID;
      Key          : Godot.Variant;
      Size         : Godot.Vector2;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Length       : Long_Long_Integer := 1;
      Baseline     : Long_Float := 0.0) return Boolean;

   --  Sets new size and alignment of embedded object.
   function Shaped_Text_Resize_Object
     (Self         : Godot.TextServer.TextServer;
      Shaped       : Godot.RID;
      Key          : Godot.Variant;
      Size         : Godot.Vector2;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Baseline     : Long_Float := 0.0) return Boolean;

   --  Returns true if an object with Key is embedded in this shaped text buffer.
   function Shaped_Text_Has_Object
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Key    : Godot.Variant) return Boolean;

   --  Returns the text buffer source text, including object replacement characters.
   function Shaped_Get_Text (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.GString;

   --  Returns number of text spans added using Shaped_Text_Add_String or Shaped_Text_Add_Object.
   function Shaped_Get_Span_Count (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Long_Long_Integer;

   --  Returns text span metadata.
   function Shaped_Get_Span_Meta
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Variant;

   --  Returns text embedded object key.
   function Shaped_Get_Span_Embedded_Object
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Variant;

   --  Returns the text span source text.
   function Shaped_Get_Span_Text
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.GString;

   --  Returns the text span embedded object key.
   function Shaped_Get_Span_Object
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Variant;

   --  Changes text span font, font size, and OpenType features, without changing the text.
   --  Godot types: Fonts is Array[RID].
   procedure Shaped_Set_Span_Update_Font
     (Self              : Godot.TextServer.TextServer;
      Shaped            : Godot.RID;
      Index             : Long_Long_Integer;
      Fonts             : Godot.GArray;
      Size              : Long_Long_Integer;
      Opentype_Features : Godot.Dictionary := Godot.Empty);

   --  Returns the number of uniform text runs in the buffer.
   function Shaped_Get_Run_Count (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Long_Long_Integer;

   --  Returns the source text of the Index text run (in visual order).
   function Shaped_Get_Run_Text
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.GString;

   --  Returns the source text range of the Index text run (in visual order).
   function Shaped_Get_Run_Range
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Vector2i;

   --  Returns the glyph range of the Index text run (in visual order).
   function Shaped_Get_Run_Glyph_Range
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Vector2i;

   --  Returns the font RID of the Index text run (in visual order).
   function Shaped_Get_Run_Font_Rid
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.RID;

   --  Returns the font size of the Index text run (in visual order).
   function Shaped_Get_Run_Font_Size
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Integer;

   --  Returns the language of the Index text run (in visual order).
   function Shaped_Get_Run_Language
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.GString;

   --  Returns the direction of the Index text run (in visual order).
   function Shaped_Get_Run_Direction
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.TextServer.Direction;

   --  Returns the embedded object of the Index text run (in visual order).
   function Shaped_Get_Run_Object
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Variant;

   --  Returns text buffer for the substring of the text in the Shaped text buffer (including inline objects).
   function Shaped_Text_Substr
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Start  : Long_Long_Integer;
      Length : Long_Long_Integer) return Godot.RID;

   --  Returns the parent buffer from which the substring originates.
   function Shaped_Text_Get_Parent (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.RID;

   --  Adjusts text width to fit to specified width, returns new text width.
   function Shaped_Text_Fit_To_Width
     (Self                : Godot.TextServer.TextServer;
      Shaped              : Godot.RID;
      Width               : Long_Float;
      Justification_Flags : Godot.TextServer.JustificationFlag := Godot.TextServer.JustificationFlag (3))
     return Long_Float;

   --  Aligns shaped text to the given tab-stops.
   function Shaped_Text_Tab_Align
     (Self      : Godot.TextServer.TextServer;
      Shaped    : Godot.RID;
      Tab_Stops : Godot.PackedFloat32Array) return Long_Float;

   --  Shapes buffer if it's not shaped. Returns true if the string is shaped successfully.
   --  Note: It is not necessary to call this function manually, buffer will be shaped automatically as soon as
   --  any of its output data is requested.
   function Shaped_Text_Shape (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Boolean;

   --  Returns true if buffer is successfully shaped.
   function Shaped_Text_Is_Ready (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Boolean;

   --  Returns true if text buffer contains any visible characters.
   function Shaped_Text_Has_Visible_Chars (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Boolean;

   --  Returns an array of glyphs in the visual order.
   --  Godot types: the result is Array[Dictionary].
   function Shaped_Text_Get_Glyphs (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.GArray;

   --  Returns text glyphs in the logical order.
   --  Godot types: the result is Array[Dictionary].
   function Shaped_Text_Sort_Logical (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.GArray;

   --  Returns number of glyphs in the buffer.
   function Shaped_Text_Get_Glyph_Count
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Long_Integer;

   --  Returns substring buffer character range in the parent buffer.
   function Shaped_Text_Get_Range (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.Vector2i;

   --  Breaks text to the lines and columns. Returns character ranges for each segment.
   function Shaped_Text_Get_Line_Breaks_Adv
     (Self        : Godot.TextServer.TextServer;
      Shaped      : Godot.RID;
      Width       : Godot.PackedFloat32Array;
      Start       : Long_Long_Integer := 0;
      Once        : Boolean := True;
      Break_Flags : Godot.TextServer.LineBreakFlag := Godot.TextServer.LineBreakFlag (3))
     return Godot.PackedInt32Array;

   --  Breaks text to the lines and returns character ranges for each line.
   function Shaped_Text_Get_Line_Breaks
     (Self        : Godot.TextServer.TextServer;
      Shaped      : Godot.RID;
      Width       : Long_Float;
      Start       : Long_Long_Integer := 0;
      Break_Flags : Godot.TextServer.LineBreakFlag := Godot.TextServer.LineBreakFlag (3))
     return Godot.PackedInt32Array;

   --  Breaks text into words and returns array of character ranges. Use Grapheme_Flags to set what characters
   --  are used for breaking.
   function Shaped_Text_Get_Word_Breaks
     (Self                : Godot.TextServer.TextServer;
      Shaped              : Godot.RID;
      Grapheme_Flags      : Godot.TextServer.GraphemeFlag := Godot.TextServer.GraphemeFlag (264);
      Skip_Grapheme_Flags : Godot.TextServer.GraphemeFlag := Godot.TextServer.GraphemeFlag (4))
     return Godot.PackedInt32Array;

   --  Returns the position of the overrun trim.
   function Shaped_Text_Get_Trim_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Long_Integer;

   --  Returns position of the ellipsis.
   function Shaped_Text_Get_Ellipsis_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Long_Integer;

   --  Returns array of the glyphs in the ellipsis.
   --  Godot types: the result is Array[Dictionary].
   function Shaped_Text_Get_Ellipsis_Glyphs
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.GArray;

   --  Returns number of glyphs in the ellipsis.
   function Shaped_Text_Get_Ellipsis_Glyph_Count
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Long_Integer;

   --  Trims text if it exceeds the given width.
   procedure Shaped_Text_Overrun_Trim_To_Width
     (Self               : Godot.TextServer.TextServer;
      Shaped             : Godot.RID;
      Width              : Long_Float := 0.0;
      Overrun_Trim_Flags : Godot.TextServer.TextOverrunFlag := Godot.TextServer.TextOverrunFlag (0));

   --  Returns array of inline objects.
   function Shaped_Text_Get_Objects (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.GArray;

   --  Returns bounding rectangle of the inline object.
   function Shaped_Text_Get_Object_Rect
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Key    : Godot.Variant) return Godot.Rect2;

   --  Returns the character range of the inline object.
   function Shaped_Text_Get_Object_Range
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Key    : Godot.Variant) return Godot.Vector2i;

   --  Returns the glyph index of the inline object.
   function Shaped_Text_Get_Object_Glyph
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Key    : Godot.Variant) return Long_Long_Integer;

   --  Returns size of the text.
   function Shaped_Text_Get_Size (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.Vector2;

   --  Returns the text ascent (number of pixels above the baseline for horizontal layout or to the left of
   --  baseline for vertical).
   --  Note: Overall ascent can be higher than font ascent, if some glyphs are displaced from the baseline.
   function Shaped_Text_Get_Ascent (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Long_Float;

   --  Returns the text descent (number of pixels below the baseline for horizontal layout or to the right of
   --  baseline for vertical).
   --  Note: Overall descent can be higher than font descent, if some glyphs are displaced from the baseline.
   function Shaped_Text_Get_Descent (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Long_Float;

   --  Returns width (for horizontal layout) or height (for vertical) of the text.
   function Shaped_Text_Get_Width (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Long_Float;

   --  Returns pixel offset of the underline below the baseline.
   function Shaped_Text_Get_Underline_Position
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Float;

   --  Returns thickness of the underline.
   function Shaped_Text_Get_Underline_Thickness
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Float;

   --  Returns shapes of the carets corresponding to the character offset Position in the text. Returned caret
   --  shape is 1 pixel wide rectangle.
   function Shaped_Text_Get_Carets
     (Self     : Godot.TextServer.TextServer;
      Shaped   : Godot.RID;
      Position : Long_Long_Integer) return Godot.Dictionary;

   --  Returns selection rectangles for the specified character range.
   function Shaped_Text_Get_Selection
     (Self      : Godot.TextServer.TextServer;
      Shaped    : Godot.RID;
      Start     : Long_Long_Integer;
      End_Value : Long_Long_Integer) return Godot.PackedVector2Array;

   --  Returns grapheme index at the specified pixel offset at the baseline, or -1 if none is found.
   function Shaped_Text_Hit_Test_Grapheme
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Coords : Long_Float) return Long_Long_Integer;

   --  Returns caret character offset at the specified pixel offset at the baseline. This function always returns
   --  a valid position.
   function Shaped_Text_Hit_Test_Position
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Coords : Long_Float) return Long_Long_Integer;

   --  Returns composite character's bounds as offsets from the start of the line.
   function Shaped_Text_Get_Grapheme_Bounds
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Godot.Vector2;

   --  Returns grapheme end position closest to the Pos.
   function Shaped_Text_Next_Grapheme_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Long_Long_Integer;

   --  Returns grapheme start position closest to the Pos.
   function Shaped_Text_Prev_Grapheme_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Long_Long_Integer;

   --  Returns array of the composite character boundaries.
   function Shaped_Text_Get_Character_Breaks
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.PackedInt32Array;

   --  Returns composite character end position closest to the Pos.
   function Shaped_Text_Next_Character_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Long_Long_Integer;

   --  Returns composite character start position closest to the Pos.
   function Shaped_Text_Prev_Character_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Long_Long_Integer;

   --  Returns composite character position closest to the Pos.
   function Shaped_Text_Closest_Character_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Long_Long_Integer;

   --  Draw shaped text into a canvas item at a given position, with Color. Pos specifies the leftmost point of
   --  the baseline (for horizontal layout) or topmost point of the baseline (for vertical layout). If
   --  Oversampling is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling
   --  settings are used.
   --  Clip_L and Clip_R are offsets relative to Pos, going to the right in horizontal layout and downward in
   --  vertical layout. If Clip_L is not negative, glyphs starting before the offset are clipped. If Clip_R is
   --  not negative, glyphs ending after the offset are clipped.
   procedure Shaped_Text_Draw
     (Self         : Godot.TextServer.TextServer;
      Shaped       : Godot.RID;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Clip_L       : Long_Float := -1.0;
      Clip_R       : Long_Float := -1.0;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Draw the outline of the shaped text into a canvas item at a given position, with Color. Pos specifies the
   --  leftmost point of the baseline (for horizontal layout) or topmost point of the baseline (for vertical
   --  layout). If Oversampling is greater than zero, it is used as font oversampling factor, otherwise viewport
   --  oversampling settings are used.
   --  Clip_L and Clip_R are offsets relative to Pos, going to the right in horizontal layout and downward in
   --  vertical layout. If Clip_L is not negative, glyphs starting before the offset are clipped. If Clip_R is
   --  not negative, glyphs ending after the offset are clipped.
   procedure Shaped_Text_Draw_Outline
     (Self         : Godot.TextServer.TextServer;
      Shaped       : Godot.RID;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Clip_L       : Long_Float := -1.0;
      Clip_R       : Long_Float := -1.0;
      Outline_Size : Long_Long_Integer := 1;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Returns dominant direction of in the range of text.
   function Shaped_Text_Get_Dominant_Direction_In_Range
     (Self      : Godot.TextServer.TextServer;
      Shaped    : Godot.RID;
      Start     : Long_Long_Integer;
      End_Value : Long_Long_Integer) return Godot.TextServer.Direction;

   --  Converts a number from Western Arabic (0..9) to the numeral system used in the given Language.
   --  If Language is an empty string, the active locale will be used.
   function Format_Number
     (Self     : Godot.TextServer.TextServer;
      Number   : Godot.GString;
      Language : Godot.GString := "") return Godot.GString;

   --  Converts Number from the numeral system used in the given Language to Western Arabic (0..9).
   --  If Language is an empty string, the active locale will be used.
   function Parse_Number
     (Self     : Godot.TextServer.TextServer;
      Number   : Godot.GString;
      Language : Godot.GString := "") return Godot.GString;

   --  Returns the percent sign used in the given Language.
   --  If Language is an empty string, the active locale will be used.
   function Percent_Sign (Self : Godot.TextServer.TextServer; Language : Godot.GString := "") return Godot.GString;

   --  Returns an array of the word break boundaries. Elements in the returned array are the offsets of the start
   --  and end of words. Therefore the length of the array is always even.
   --  When Chars_Per_Line is greater than zero, line break boundaries are returned instead.
   --
   --    var ts = TextServerManager.get_primary_interface()
   --    # Corresponds to the substrings "The", "Godot", "Engine", and "4".
   --    print(ts.string_get_word_breaks("The Godot Engine, 4")) # Prints [0, 3, 4, 9, 10, 16, 18, 19]
   --    # Corresponds to the substrings "The", "Godot", "Engin", and "e, 4".
   --    print(ts.string_get_word_breaks("The Godot Engine, 4", "en", 5)) # Prints [0, 3, 4, 9, 10, 15, 15, 19]
   --    # Corresponds to the substrings "The Godot" and "Engine, 4".
   --    print(ts.string_get_word_breaks("The Godot Engine, 4", "en", 10)) # Prints [0, 9, 10, 19]
   function String_Get_Word_Breaks
     (Self           : Godot.TextServer.TextServer;
      String         : Godot.GString;
      Language       : Godot.GString := "";
      Chars_Per_Line : Long_Long_Integer := 0) return Godot.PackedInt32Array;

   --  Returns array of the composite character boundaries.
   --
   --    var ts = TextServerManager.get_primary_interface()
   --    print(ts.string_get_character_breaks("Test ???? Test")) # Prints [1, 2, 3, 4, 5, 9, 10, 11, 12, 13, 14]
   function String_Get_Character_Breaks
     (Self     : Godot.TextServer.TextServer;
      String   : Godot.GString;
      Language : Godot.GString := "") return Godot.PackedInt32Array;

   --  Returns index of the first string in Dict which is visually confusable with the String, or -1 if none is
   --  found.
   --  Note: This method doesn't detect invisible characters, for spoof detection use it in combination with
   --  Spoof_Check.
   --  Note: Always returns -1 if the server does not support the FEATURE_UNICODE_SECURITY feature.
   function Is_Confusable
     (Self   : Godot.TextServer.TextServer;
      String : Godot.GString;
      Dict   : Godot.PackedStringArray) return Long_Long_Integer;

   --  Returns true if String is likely to be an attempt at confusing the reader.
   --  Note: Always returns false if the server does not support the FEATURE_UNICODE_SECURITY feature.
   function Spoof_Check (Self : Godot.TextServer.TextServer; String : Godot.GString) return Boolean;

   --  Strips diacritics from the string.
   --  Note: The result may be longer or shorter than the original.
   function Strip_Diacritics (Self : Godot.TextServer.TextServer; String : Godot.GString) return Godot.GString;

   --  Returns true if String is a valid identifier.
   --  If the text server supports the FEATURE_UNICODE_IDENTIFIERS feature, a valid identifier must:
   --  - Conform to normalization form C.
   --  - Begin with a Unicode character of class XID_Start or "_".
   --  - May contain Unicode characters of class XID_Continue in the other positions.
   --  - Use UAX #31 recommended scripts only (mixed scripts are allowed).
   --  If the FEATURE_UNICODE_IDENTIFIERS feature is not supported, a valid identifier must:
   --  - Begin with a Unicode character of class XID_Start or "_".
   --  - May contain Unicode characters of class XID_Continue in the other positions.
   function Is_Valid_Identifier (Self : Godot.TextServer.TextServer; String : Godot.GString) return Boolean;

   --  Returns true if the given code point is a valid letter, i.e. it belongs to the Unicode category "L".
   function Is_Valid_Letter (Self : Godot.TextServer.TextServer; Unicode : Interfaces.Unsigned_64) return Boolean;

   --  Returns the string converted to UPPERCASE.
   --  Note: Casing is locale dependent and context sensitive if server support
   --  FEATURE_CONTEXT_SENSITIVE_CASE_CONVERSION feature (supported by TextServerAdvanced).
   --  Note: The result may be longer or shorter than the original.
   function String_To_Upper
     (Self     : Godot.TextServer.TextServer;
      String   : Godot.GString;
      Language : Godot.GString := "") return Godot.GString;

   --  Returns the string converted to lowercase.
   --  Note: Casing is locale dependent and context sensitive if server support
   --  FEATURE_CONTEXT_SENSITIVE_CASE_CONVERSION feature (supported by TextServerAdvanced).
   --  Note: The result may be longer or shorter than the original.
   function String_To_Lower
     (Self     : Godot.TextServer.TextServer;
      String   : Godot.GString;
      Language : Godot.GString := "") return Godot.GString;

   --  Returns the string converted to Title Case.
   --  Note: Casing is locale dependent and context sensitive if server support
   --  FEATURE_CONTEXT_SENSITIVE_CASE_CONVERSION feature (supported by TextServerAdvanced).
   --  Note: The result may be longer or shorter than the original.
   function String_To_Title
     (Self     : Godot.TextServer.TextServer;
      String   : Godot.GString;
      Language : Godot.GString := "") return Godot.GString;

   --  Default implementation of the BiDi algorithm override function.
   --  Godot types: the result is Array[Vector3i].
   function Parse_Structured_Text
     (Self        : Godot.TextServer.TextServer;
      Parser_Type : Godot.TextServer.StructuredTextParser;
      Args        : Godot.GArray;
      Text        : Godot.GString) return Godot.GArray;

   --  Make Extended, an Ada type derived from TextServer, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextServer.TextServer with private;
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
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "TextServer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.TextServer;
