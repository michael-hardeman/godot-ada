--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.TextServer;

package Godot.Font is

   --  Abstract base class for fonts and font variations.
   --
   --  Abstract base class for different font types. It has methods for drawing text and font character
   --  introspection.
   type Font is new Godot.Resource.Resource with null record;

   --  Array of fallback Fonts to use as a substitute if a glyph is not found in this current Font.
   --  If this array is empty in a FontVariation, the FontVariation.base_font's fallbacks are used instead.
   --  Godot types: Fallbacks is Array[Font].
   procedure Set_Fallbacks (Self : Godot.Font.Font; Fallbacks : Godot.GArray);

   --  Array of fallback Fonts to use as a substitute if a glyph is not found in this current Font.
   --  If this array is empty in a FontVariation, the FontVariation.base_font's fallbacks are used instead.
   --  Godot types: the result is Array[Font].
   function Get_Fallbacks (Self : Godot.Font.Font) return Godot.GArray;

   --  Returns TextServer RID of the font cache for specific variation.
   function Find_Variation
     (Self                  : Godot.Font.Font;
      Variation_Coordinates : Godot.Dictionary;
      Face_Index            : Integer := 0;
      Strength              : Float := 0.0;
      Transform             : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Spacing_Top           : Integer := 0;
      Spacing_Bottom        : Integer := 0;
      Spacing_Space         : Integer := 0;
      Spacing_Glyph         : Integer := 0;
      Baseline_Offset       : Float := 0.0;
      Palette_Index         : Long_Long_Integer := 0;
      Custom_Colors         : Godot.PackedColorArray := Godot.Empty) return Godot.RID;

   --  Returns Array of valid Font RIDs, which can be passed to the TextServer methods.
   --  Godot types: the result is Array[RID].
   function Get_Rids (Self : Godot.Font.Font) return Godot.GArray;

   --  Returns the total average font height (ascent plus descent) in pixels.
   --  Note: Real height of the string is context-dependent and can be significantly different from the value
   --  returned by this function. Use it only as rough estimate (e.g. as the height of empty line).
   function Get_Height (Self : Godot.Font.Font; Font_Size : Integer := 16) return Float;

   --  Returns the maximum font ascent (number of pixels above the baseline) of this font and all fallback fonts.
   --  Note: Real ascent of the string is context-dependent and can be significantly different from the value
   --  returned by this function. Use it only as rough estimate (e.g. as the ascent of empty line).
   function Get_Ascent (Self : Godot.Font.Font; Font_Size : Integer := 16) return Float;

   --  Returns the maximum font descent (number of pixels below the baseline) of this font and all fallback
   --  fonts.
   --  Note: Real descent of the string is context-dependent and can be significantly different from the value
   --  returned by this function. Use it only as rough estimate (e.g. as the descent of empty line).
   function Get_Descent (Self : Godot.Font.Font; Font_Size : Integer := 16) return Float;

   --  Returns average pixel offset of the underline below the baseline.
   --  Note: Real underline position of the string is context-dependent and can be significantly different from
   --  the value returned by this function. Use it only as rough estimate.
   function Get_Underline_Position (Self : Godot.Font.Font; Font_Size : Integer := 16) return Float;

   --  Returns average thickness of the underline.
   --  Note: Real underline thickness of the string is context-dependent and can be significantly different from
   --  the value returned by this function. Use it only as rough estimate.
   function Get_Underline_Thickness (Self : Godot.Font.Font; Font_Size : Integer := 16) return Float;

   --  Returns font family name.
   function Get_Font_Name (Self : Godot.Font.Font) return Godot.GString;

   --  Returns font style name.
   function Get_Font_Style_Name (Self : Godot.Font.Font) return Godot.GString;

   --  Returns Dictionary with OpenType font name strings (localized font names, version, description, license
   --  information, sample text, etc.).
   function Get_Ot_Name_Strings (Self : Godot.Font.Font) return Godot.Dictionary;

   --  Returns font style flags.
   function Get_Font_Style (Self : Godot.Font.Font) return Godot.TextServer.FontStyle;

   --  Returns weight (boldness) of the font. A value in the 100...999 range, normal font weight is 400, bold
   --  font weight is 700.
   function Get_Font_Weight (Self : Godot.Font.Font) return Integer;

   --  Returns font stretch amount, compared to a normal width. A percentage value between 50% and 200%.
   function Get_Font_Stretch (Self : Godot.Font.Font) return Integer;

   --  Returns the number of predefined color palettes. Palette contains all colors used to render font glyphs.
   --  Each palette has the same number of colors.
   function Get_Palette_Count (Self : Godot.Font.Font) return Long_Long_Integer;

   --  Returns the name of the predefined color palette at Index. Palette contains all colors used to render font
   --  glyphs. Each palette has the same number of colors.
   function Get_Palette_Name (Self : Godot.Font.Font; Index : Long_Long_Integer) return Godot.GString;

   --  Returns the array in the predefined color palette at Index. Palette contains all colors used to render
   --  font glyphs. Each palette has the same number of colors. Colors can be overridden using FontVariation.
   function Get_Palette_Colors (Self : Godot.Font.Font; Index : Long_Long_Integer) return Godot.PackedColorArray;

   --  Returns the amount of spacing for the given Spacing type.
   function Get_Spacing (Self : Godot.Font.Font; Spacing : Godot.TextServer.SpacingType) return Integer;

   --  Returns a set of OpenType feature tags. More info: OpenType feature tags
   --  (https://docs.microsoft.com/en-us/typography/opentype/spec/featuretags).
   function Get_Opentype_Features (Self : Godot.Font.Font) return Godot.Dictionary;

   --  Sets LRU cache capacity for draw_* methods.
   procedure Set_Cache_Capacity
     (Self        : Godot.Font.Font;
      Single_Line : Integer;
      Multi_Line  : Integer);

   --  Returns the size of a bounding box of a single-line string, taking kerning, advance and subpixel
   --  positioning into account. See also Get_Multiline_String_Size and Draw_String.
   --  For example, to get the string size as displayed by a single-line Label, use:
   --
   --    var string_size = $Label.get_theme_font("font").get_string_size($Label.text, HORIZONTAL_ALIGNMENT_LEFT, -1, $La
   --  bel.get_theme_font_size("font_size"))
   --
   --  Note: Since kerning, advance and subpixel positioning are taken into account by Get_String_Size, using
   --  separate Get_String_Size calls on substrings of a string then adding the results together will return a
   --  different result compared to using a single Get_String_Size call on the full string.
   --  Note: Real height of the string is context-dependent and can be significantly different from the value
   --  returned by Get_Height.
   function Get_String_Size
     (Self                : Godot.Font.Font;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation) return Godot.Vector2;

   --  Get_String_Size with Direction_Value, Justification_Flags, Orientation_Value at their defaults.
   function Get_String_Size
     (Self      : Godot.Font.Font;
      Text      : Godot.GString;
      Alignment : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width     : Float := -1.0;
      Font_Size : Integer := 16) return Godot.Vector2;

   --  Returns the size of a bounding box of a string broken into the lines, taking kerning and advance into
   --  account.
   --  See also Draw_Multiline_String.
   function Get_Multiline_String_Size
     (Self                : Godot.Font.Font;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Max_Lines           : Integer := -1;
      Brk_Flags           : Godot.TextServer.LineBreakFlag;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation) return Godot.Vector2;

   --  Get_Multiline_String_Size with Brk_Flags, Direction_Value, Justification_Flags, Orientation_Value at their
   --  defaults.
   function Get_Multiline_String_Size
     (Self      : Godot.Font.Font;
      Text      : Godot.GString;
      Alignment : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width     : Float := -1.0;
      Font_Size : Integer := 16;
      Max_Lines : Integer := -1) return Godot.Vector2;

   --  Draw Text into a canvas item using the font, at a given position, with Modulate color, optionally clipping
   --  the width and aligning horizontally. Pos specifies the baseline, not the top. To draw from the top, ascent
   --  must be added to the Y axis. If Oversampling is greater than zero, it is used as font oversampling factor,
   --  otherwise viewport oversampling settings are used.
   --  See also CanvasItem.Draw_String.
   procedure Draw_String
     (Self                : Godot.Font.Font;
      Canvas_Item         : Godot.RID;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0);

   --  Draw_String with Direction_Value, Justification_Flags, Orientation_Value at their defaults.
   procedure Draw_String
     (Self         : Godot.Font.Font;
      Canvas_Item  : Godot.RID;
      Pos          : Godot.Vector2;
      Text         : Godot.GString;
      Alignment    : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width        : Float := -1.0;
      Font_Size    : Integer := 16;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Breaks Text into lines using rules specified by Brk_Flags and draws it into a canvas item using the font,
   --  at a given position, with Modulate color, optionally clipping the width and aligning horizontally. Pos
   --  specifies the baseline of the first line, not the top. To draw from the top, ascent must be added to the Y
   --  axis. If Oversampling is greater than zero, it is used as font oversampling factor, otherwise viewport
   --  oversampling settings are used.
   --  See also CanvasItem.Draw_Multiline_String.
   procedure Draw_Multiline_String
     (Self                : Godot.Font.Font;
      Canvas_Item         : Godot.RID;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Max_Lines           : Integer := -1;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Brk_Flags           : Godot.TextServer.LineBreakFlag;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0);

   --  Draw_Multiline_String with Brk_Flags, Direction_Value, Justification_Flags, Orientation_Value at their
   --  defaults.
   procedure Draw_Multiline_String
     (Self         : Godot.Font.Font;
      Canvas_Item  : Godot.RID;
      Pos          : Godot.Vector2;
      Text         : Godot.GString;
      Alignment    : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width        : Float := -1.0;
      Font_Size    : Integer := 16;
      Max_Lines    : Integer := -1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Draw Text outline into a canvas item using the font, at a given position, with Modulate color and Size
   --  outline size, optionally clipping the width and aligning horizontally. Pos specifies the baseline, not the
   --  top. To draw from the top, ascent must be added to the Y axis. If Oversampling is greater than zero, it is
   --  used as font oversampling factor, otherwise viewport oversampling settings are used.
   --  See also CanvasItem.Draw_String_Outline.
   procedure Draw_String_Outline
     (Self                : Godot.Font.Font;
      Canvas_Item         : Godot.RID;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Size                : Integer := 1;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0);

   --  Draw_String_Outline with Direction_Value, Justification_Flags, Orientation_Value at their defaults.
   procedure Draw_String_Outline
     (Self         : Godot.Font.Font;
      Canvas_Item  : Godot.RID;
      Pos          : Godot.Vector2;
      Text         : Godot.GString;
      Alignment    : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width        : Float := -1.0;
      Font_Size    : Integer := 16;
      Size         : Integer := 1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Breaks Text to the lines using rules specified by Brk_Flags and draws text outline into a canvas item
   --  using the font, at a given position, with Modulate color and Size outline size, optionally clipping the
   --  width and aligning horizontally. Pos specifies the baseline of the first line, not the top. To draw from
   --  the top, ascent must be added to the Y axis. If Oversampling is greater than zero, it is used as font
   --  oversampling factor, otherwise viewport oversampling settings are used.
   --  See also CanvasItem.Draw_Multiline_String_Outline.
   procedure Draw_Multiline_String_Outline
     (Self                : Godot.Font.Font;
      Canvas_Item         : Godot.RID;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Max_Lines           : Integer := -1;
      Size                : Integer := 1;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Brk_Flags           : Godot.TextServer.LineBreakFlag;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0);

   --  Draw_Multiline_String_Outline with Brk_Flags, Direction_Value, Justification_Flags, Orientation_Value at
   --  their defaults.
   procedure Draw_Multiline_String_Outline
     (Self         : Godot.Font.Font;
      Canvas_Item  : Godot.RID;
      Pos          : Godot.Vector2;
      Text         : Godot.GString;
      Alignment    : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width        : Float := -1.0;
      Font_Size    : Integer := 16;
      Max_Lines    : Integer := -1;
      Size         : Integer := 1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Returns the size of a character. Does not take kerning into account.
   --  Note: Do not use this function to calculate width of the string character by character, use
   --  Get_String_Size or TextLine instead. The height returned is the font height (see also Get_Height) and has
   --  no relation to the glyph height.
   function Get_Char_Size
     (Self      : Godot.Font.Font;
      Char      : Wide_Wide_Character;
      Font_Size : Integer) return Godot.Vector2;

   --  Draw a single Unicode character Char into a canvas item using the font, at a given position, with Modulate
   --  color. Pos specifies the baseline, not the top. To draw from the top, ascent must be added to the Y axis.
   --  If Oversampling is greater than zero, it is used as font oversampling factor, otherwise viewport
   --  oversampling settings are used.
   --  Note: Do not use this function to draw strings character by character, use Draw_String or TextLine
   --  instead.
   function Draw_Char
     (Self         : Godot.Font.Font;
      Canvas_Item  : Godot.RID;
      Pos          : Godot.Vector2;
      Char         : Wide_Wide_Character;
      Font_Size    : Integer;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) return Float;

   --  Draw a single Unicode character Char outline into a canvas item using the font, at a given position, with
   --  Modulate color and Size outline size. Pos specifies the baseline, not the top. To draw from the top,
   --  ascent must be added to the Y axis. If Oversampling is greater than zero, it is used as font oversampling
   --  factor, otherwise viewport oversampling settings are used.
   --  Note: Do not use this function to draw strings character by character, use Draw_String or TextLine
   --  instead.
   function Draw_Char_Outline
     (Self         : Godot.Font.Font;
      Canvas_Item  : Godot.RID;
      Pos          : Godot.Vector2;
      Char         : Wide_Wide_Character;
      Font_Size    : Integer;
      Size         : Integer := -1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) return Float;

   --  Returns true if a Unicode Char is available in the font.
   function Has_Char (Self : Godot.Font.Font; Char : Wide_Wide_Character) return Boolean;

   --  Returns a string containing all the characters available in the font.
   --  If a given character is included in more than one font data source, it appears only once in the returned
   --  string.
   function Get_Supported_Chars (Self : Godot.Font.Font) return Godot.GString;

   --  Returns true if the font supports the given language (as a ISO 639
   --  (https://en.wikipedia.org/wiki/ISO_639-1) code).
   function Is_Language_Supported (Self : Godot.Font.Font; Language : Godot.GString) return Boolean;

   --  Returns true if the font supports the given script (as a ISO 15924
   --  (https://en.wikipedia.org/wiki/ISO_15924) code).
   function Is_Script_Supported (Self : Godot.Font.Font; Script : Godot.GString) return Boolean;

   --  Returns list of OpenType features supported by font.
   function Get_Supported_Feature_List (Self : Godot.Font.Font) return Godot.Dictionary;

   --  Returns list of supported variation coordinates
   --  (https://docs.microsoft.com/en-us/typography/opentype/spec/dvaraxisreg), each coordinate is returned as
   --  tag: Vector3i(min_value,max_value,default_value).
   --  Font variations allow for continuous change of glyph characteristics along some given design axis, such as
   --  weight, width or slant.
   --  To print available variation axes of a variable font:
   --
   --    var fv = FontVariation.new()
   --    fv.base_font = load("res://RobotoFlex.ttf")
   --    var variation_list = fv.get_supported_variation_list()
   --    for tag in variation_list:
   --        var name = TextServerManager.get_primary_interface().tag_to_name(tag)
   --        var values = variation_list[tag]
   --        print("variation axis: %s (%d)\n\tmin, max, default: %s" % [name, tag, values])
   --
   --  Note: To set and get variation coordinates of a FontVariation, use FontVariation.variation_opentype.
   function Get_Supported_Variation_List (Self : Godot.Font.Font) return Godot.Dictionary;

   --  Returns number of faces in the TrueType / OpenType collection.
   function Get_Face_Count (Self : Godot.Font.Font) return Long_Long_Integer;

   --  Make Extended, an Ada type derived from Font, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Font.Font with private;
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
        (Extended, Name, "Font", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Font;
