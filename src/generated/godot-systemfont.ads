--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Font;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.TextServer;

package Godot.SystemFont is

   --  A font loaded from a system font. Falls back to a default theme font if not implemented on the host OS.
   --
   --  SystemFont loads a font from a system font with the first matching name from font_names.
   --  It will attempt to match font style, but it's not guaranteed.
   --  The returned font might be part of a font collection or be a variable font with OpenType "weight", "width"
   --  and/or "italic" features set.
   --  You can create FontVariation of the system font for precise control over its features.
   --  Note: This class is implemented on iOS, Linux, macOS and Windows, on other platforms it will fallback to
   --  default theme font.
   type SystemFont is new Godot.Font.Font with null record;

   --  A new SystemFont, like SystemFont.new () in GDScript.
   function Create return SystemFont'Class;

   --  Font anti-aliasing mode.
   procedure Set_Antialiasing (Self : Godot.SystemFont.SystemFont; Antialiasing : Godot.TextServer.FontAntialiasing);

   --  Font anti-aliasing mode.
   function Get_Antialiasing (Self : Godot.SystemFont.SystemFont) return Godot.TextServer.FontAntialiasing;

   --  If set to true, embedded font bitmap loading is disabled (bitmap-only and color fonts ignore this
   --  property).
   procedure Set_Disable_Embedded_Bitmaps (Self : Godot.SystemFont.SystemFont; Disable_Embedded_Bitmaps : Boolean);

   --  If set to true, embedded font bitmap loading is disabled (bitmap-only and color fonts ignore this
   --  property).
   function Get_Disable_Embedded_Bitmaps (Self : Godot.SystemFont.SystemFont) return Boolean;

   --  If set to true, generate mipmaps for the font textures.
   procedure Set_Generate_Mipmaps (Self : Godot.SystemFont.SystemFont; Generate_Mipmaps : Boolean);

   --  If set to true, generate mipmaps for the font textures.
   function Get_Generate_Mipmaps (Self : Godot.SystemFont.SystemFont) return Boolean;

   --  If set to true, system fonts can be automatically used as fallbacks.
   procedure Set_Allow_System_Fallback (Self : Godot.SystemFont.SystemFont; Allow_System_Fallback : Boolean);

   --  If set to true, system fonts can be automatically used as fallbacks.
   function Is_Allow_System_Fallback (Self : Godot.SystemFont.SystemFont) return Boolean;

   --  If set to true, auto-hinting is supported and preferred over font built-in hinting.
   procedure Set_Force_Autohinter (Self : Godot.SystemFont.SystemFont; Force_Autohinter : Boolean);

   --  If set to true, auto-hinting is supported and preferred over font built-in hinting.
   function Is_Force_Autohinter (Self : Godot.SystemFont.SystemFont) return Boolean;

   --  If set to true, color modulation is applied when drawing colored glyphs, otherwise it's applied to the
   --  monochrome glyphs only.
   procedure Set_Modulate_Color_Glyphs (Self : Godot.SystemFont.SystemFont; Modulate : Boolean);

   --  If set to true, color modulation is applied when drawing colored glyphs, otherwise it's applied to the
   --  monochrome glyphs only.
   function Is_Modulate_Color_Glyphs (Self : Godot.SystemFont.SystemFont) return Boolean;

   --  Font hinting mode.
   procedure Set_Hinting (Self : Godot.SystemFont.SystemFont; Hinting_Value : Godot.TextServer.Hinting);

   --  Font hinting mode.
   function Get_Hinting (Self : Godot.SystemFont.SystemFont) return Godot.TextServer.Hinting;

   --  Font glyph subpixel positioning mode. Subpixel positioning provides shaper text and better kerning for
   --  smaller font sizes, at the cost of memory usage and font rasterization speed. Use
   --  TextServer.SUBPIXEL_POSITIONING_AUTO to automatically enable it based on the font size.
   procedure Set_Subpixel_Positioning
     (Self                 : Godot.SystemFont.SystemFont;
      Subpixel_Positioning : Godot.TextServer.SubpixelPositioning);

   --  Font glyph subpixel positioning mode. Subpixel positioning provides shaper text and better kerning for
   --  smaller font sizes, at the cost of memory usage and font rasterization speed. Use
   --  TextServer.SUBPIXEL_POSITIONING_AUTO to automatically enable it based on the font size.
   function Get_Subpixel_Positioning (Self : Godot.SystemFont.SystemFont) return Godot.TextServer.SubpixelPositioning;

   --  If set to true, when aligning glyphs to the pixel boundaries rounding remainders are accumulated to ensure
   --  more uniform glyph distribution. This setting has no effect if subpixel positioning is enabled.
   procedure Set_Keep_Rounding_Remainders (Self : Godot.SystemFont.SystemFont; Keep_Rounding_Remainders : Boolean);

   --  If set to true, when aligning glyphs to the pixel boundaries rounding remainders are accumulated to ensure
   --  more uniform glyph distribution. This setting has no effect if subpixel positioning is enabled.
   function Get_Keep_Rounding_Remainders (Self : Godot.SystemFont.SystemFont) return Boolean;

   --  If set to true, glyphs of all sizes are rendered using single multichannel signed distance field generated
   --  from the dynamic font vector data.
   procedure Set_Multichannel_Signed_Distance_Field (Self : Godot.SystemFont.SystemFont; Msdf : Boolean);

   --  If set to true, glyphs of all sizes are rendered using single multichannel signed distance field generated
   --  from the dynamic font vector data.
   function Is_Multichannel_Signed_Distance_Field (Self : Godot.SystemFont.SystemFont) return Boolean;

   --  The width of the range around the shape between the minimum and maximum representable signed distance. If
   --  using font outlines, msdf_pixel_range must be set to at least twice the size of the largest font outline.
   --  The default msdf_pixel_range value of 16 allows outline sizes up to 8 to look correct.
   procedure Set_Msdf_Pixel_Range (Self : Godot.SystemFont.SystemFont; Msdf_Pixel_Range : Integer);

   --  The width of the range around the shape between the minimum and maximum representable signed distance. If
   --  using font outlines, msdf_pixel_range must be set to at least twice the size of the largest font outline.
   --  The default msdf_pixel_range value of 16 allows outline sizes up to 8 to look correct.
   function Get_Msdf_Pixel_Range (Self : Godot.SystemFont.SystemFont) return Integer;

   --  Source font size used to generate MSDF textures. Higher values allow for more precision, but are slower to
   --  render and require more memory. Only increase this value if you notice a visible lack of precision in
   --  glyph rendering.
   procedure Set_Msdf_Size (Self : Godot.SystemFont.SystemFont; Msdf_Size : Integer);

   --  Source font size used to generate MSDF textures. Higher values allow for more precision, but are slower to
   --  render and require more memory. Only increase this value if you notice a visible lack of precision in
   --  glyph rendering.
   function Get_Msdf_Size (Self : Godot.SystemFont.SystemFont) return Integer;

   --  If set to a positive value, overrides the oversampling factor of the viewport this font is used in. See
   --  Viewport.oversampling. This value doesn't override the [code skip-lint]oversampling[/code] parameter of
   --  [code skip-lint]draw_*[/code] methods.
   procedure Set_Oversampling (Self : Godot.SystemFont.SystemFont; Oversampling : Float);

   --  If set to a positive value, overrides the oversampling factor of the viewport this font is used in. See
   --  Viewport.oversampling. This value doesn't override the [code skip-lint]oversampling[/code] parameter of
   --  [code skip-lint]draw_*[/code] methods.
   function Get_Oversampling (Self : Godot.SystemFont.SystemFont) return Float;

   --  Array of font family names to search, first matching font found is used.
   function Get_Font_Names (Self : Godot.SystemFont.SystemFont) return Godot.PackedStringArray;

   --  Array of font family names to search, first matching font found is used.
   procedure Set_Font_Names (Self : Godot.SystemFont.SystemFont; Names : Godot.PackedStringArray);

   --  If set to true, italic or oblique font is preferred.
   function Get_Font_Italic (Self : Godot.SystemFont.SystemFont) return Boolean;

   --  If set to true, italic or oblique font is preferred.
   procedure Set_Font_Italic (Self : Godot.SystemFont.SystemFont; Italic : Boolean);

   --  Preferred weight (boldness) of the font. A value in the 100...999 range, normal font weight is 400, bold
   --  font weight is 700.
   procedure Set_Font_Weight (Self : Godot.SystemFont.SystemFont; Weight : Integer);

   --  Preferred font stretch amount, compared to a normal width. A percentage value between 50% and 200%.
   procedure Set_Font_Stretch (Self : Godot.SystemFont.SystemFont; Stretch : Integer);

   --  Make Extended, an Ada type derived from SystemFont, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SystemFont.SystemFont with private;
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
        (Extended, Name, "SystemFont", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.SystemFont;
