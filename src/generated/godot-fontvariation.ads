--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Font;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.TextServer;

package Godot.FontVariation is

   --  A variation of a font with additional settings.
   --
   --  Provides OpenType variations, simulated bold / slant, and additional font settings like OpenType features
   --  and extra spacing.
   --  To use simulated bold font variant:
   --
   --    var fv = FontVariation.new()
   --    fv.base_font = load("res://BarlowCondensed-Regular.ttf")
   --    fv.variation_embolden = 1.2
   --    $Label.add_theme_font_override("font", fv)
   --    $Label.add_theme_font_size_override("font_size", 64)
   --
   --  To set the coordinate of multiple variation axes:
   --
   --    var fv = FontVariation.new();
   --    var ts = TextServerManager.get_primary_interface()
   --    fv.base_font = load("res://BarlowCondensed-Regular.ttf")
   --    fv.variation_opentype = { ts.name_to_tag("wght"): 900, ts.name_to_tag("custom_hght"): 900 }
   type FontVariation is new Godot.Font.Font with null record;

   --  A new FontVariation, like FontVariation.new () in GDScript.
   function Create return FontVariation'Class;

   --  Base font used to create a variation. If not set, default Theme font is used.
   procedure Set_Base_Font (Self : Godot.FontVariation.FontVariation; Font_Value : Godot.Font.Font'Class);

   --  Base font used to create a variation. If not set, default Theme font is used.
   function Get_Base_Font (Self : Godot.FontVariation.FontVariation) return Godot.Font.Font'Class;

   --  Font OpenType variation coordinates. More info: OpenType variation tags
   --  (https://docs.microsoft.com/en-us/typography/opentype/spec/dvaraxisreg).
   --  Note: This Dictionary uses OpenType tags as keys. Variation axes can be identified both by tags (int, e.g.
   --  0x77678674) and names (String, e.g. wght). Some axes might be accessible by multiple names. For example,
   --  wght refers to the same axis as weight. Tags on the other hand are unique. To convert between names and
   --  tags, use TextServer.Name_To_Tag and TextServer.Tag_To_Name.
   --  Note: To get available variation axes of a font, use Font.Get_Supported_Variation_List.
   procedure Set_Variation_Opentype (Self : Godot.FontVariation.FontVariation; Coords : Godot.Dictionary);

   --  Font OpenType variation coordinates. More info: OpenType variation tags
   --  (https://docs.microsoft.com/en-us/typography/opentype/spec/dvaraxisreg).
   --  Note: This Dictionary uses OpenType tags as keys. Variation axes can be identified both by tags (int, e.g.
   --  0x77678674) and names (String, e.g. wght). Some axes might be accessible by multiple names. For example,
   --  wght refers to the same axis as weight. Tags on the other hand are unique. To convert between names and
   --  tags, use TextServer.Name_To_Tag and TextServer.Tag_To_Name.
   --  Note: To get available variation axes of a font, use Font.Get_Supported_Variation_List.
   function Get_Variation_Opentype (Self : Godot.FontVariation.FontVariation) return Godot.Dictionary;

   --  If is not equal to zero, emboldens the font outlines. Negative values reduce the outline thickness.
   --  Note: Emboldened fonts might have self-intersecting outlines, which will prevent MSDF fonts and TextMesh
   --  from working correctly.
   procedure Set_Variation_Embolden (Self : Godot.FontVariation.FontVariation; Strength : Float);

   --  If is not equal to zero, emboldens the font outlines. Negative values reduce the outline thickness.
   --  Note: Emboldened fonts might have self-intersecting outlines, which will prevent MSDF fonts and TextMesh
   --  from working correctly.
   function Get_Variation_Embolden (Self : Godot.FontVariation.FontVariation) return Float;

   --  Active face index in the TrueType / OpenType collection file.
   procedure Set_Variation_Face_Index (Self : Godot.FontVariation.FontVariation; Face_Index : Integer);

   --  Active face index in the TrueType / OpenType collection file.
   function Get_Variation_Face_Index (Self : Godot.FontVariation.FontVariation) return Integer;

   --  2D transform, applied to the font outlines, can be used for slanting, flipping and rotating glyphs.
   --  For example, to simulate italic typeface by slanting, apply the following transform Transform2D(1.0,
   --  slant, 0.0, 1.0, 0.0, 0.0).
   procedure Set_Variation_Transform (Self : Godot.FontVariation.FontVariation; Transform : Godot.Transform2D);

   --  2D transform, applied to the font outlines, can be used for slanting, flipping and rotating glyphs.
   --  For example, to simulate italic typeface by slanting, apply the following transform Transform2D(1.0,
   --  slant, 0.0, 1.0, 0.0, 0.0).
   function Get_Variation_Transform (Self : Godot.FontVariation.FontVariation) return Godot.Transform2D;

   --  A set of OpenType feature tags. More info: OpenType feature tags
   --  (https://docs.microsoft.com/en-us/typography/opentype/spec/featuretags).
   procedure Set_Opentype_Features (Self : Godot.FontVariation.FontVariation; Features : Godot.Dictionary);

   --  Sets the spacing for Spacing to Value in pixels (not relative to the font size).
   procedure Set_Spacing
     (Self    : Godot.FontVariation.FontVariation;
      Spacing : Godot.TextServer.SpacingType;
      Value   : Integer);

   --  Extra baseline offset (as a fraction of font height).
   procedure Set_Baseline_Offset (Self : Godot.FontVariation.FontVariation; Baseline_Offset : Float);

   --  Extra baseline offset (as a fraction of font height).
   function Get_Baseline_Offset (Self : Godot.FontVariation.FontVariation) return Float;

   --  A palette index.
   function Get_Palette_Index (Self : Godot.FontVariation.FontVariation) return Long_Long_Integer;

   --  A palette index.
   procedure Set_Palette_Index (Self : Godot.FontVariation.FontVariation; Palette_Index : Long_Long_Integer);

   --  An array of colors to override predefined palette. Use Color(0, 0, 0, 0), to keep predefined palette color
   --  at specific position.
   function Get_Palette_Custom_Colors (Self : Godot.FontVariation.FontVariation) return Godot.PackedColorArray;

   --  An array of colors to override predefined palette. Use Color(0, 0, 0, 0), to keep predefined palette color
   --  at specific position.
   procedure Set_Palette_Custom_Colors (Self : Godot.FontVariation.FontVariation; Colors : Godot.PackedColorArray);

   --  Make Extended, an Ada type derived from FontVariation, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.FontVariation.FontVariation with private;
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
        (Extended, Name, "FontVariation", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.FontVariation;
