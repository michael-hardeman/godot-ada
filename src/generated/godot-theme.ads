--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.AudioStream;
limited with Godot.Font;
limited with Godot.StyleBox;
limited with Godot.Texture2D;

package Godot.Theme is

   --  A resource used for styling/skinning Controls and Windows.
   --
   --  A resource used for styling/skinning Control and Window nodes. While individual controls can be styled
   --  using their local theme overrides (see Control.Add_Theme_Color_Override), theme resources allow you to
   --  store and apply the same settings across all controls sharing the same type (e.g. style all Buttons the
   --  same). One theme resource can be used for the entire project, but you can also set a separate theme
   --  resource to a branch of control nodes. A theme resource assigned to a control applies to the control
   --  itself, as well as all of its direct and indirect children (as long as a chain of controls is
   --  uninterrupted).
   --  Use ProjectSettings.gui/theme/custom to set up a project-scope theme that will be available to every
   --  control in your project.
   --  Use Control.theme of any control node to set up a theme that will be available to that control and all of
   --  its direct and indirect children.
   type Theme is new Godot.Resource.Resource with null record;

   type DataType is
      --  Theme's Color item type.
     (DATA_TYPE_COLOR,
      --  Theme's constant item type.
      DATA_TYPE_CONSTANT,
      --  Theme's Font item type.
      DATA_TYPE_FONT,
      --  Theme's font size item type.
      DATA_TYPE_FONT_SIZE,
      --  Theme's icon Texture2D item type.
      DATA_TYPE_ICON,
      --  Theme's StyleBox item type.
      DATA_TYPE_STYLEBOX,
      --  Theme's AudioStream item type.
      DATA_TYPE_SOUND,
      --  Maximum value for the DataType enum.
      DATA_TYPE_MAX);
   for DataType use
     (DATA_TYPE_COLOR => 0,
      DATA_TYPE_CONSTANT => 1,
      DATA_TYPE_FONT => 2,
      DATA_TYPE_FONT_SIZE => 3,
      DATA_TYPE_ICON => 4,
      DATA_TYPE_STYLEBOX => 5,
      DATA_TYPE_SOUND => 6,
      DATA_TYPE_MAX => 7);
   for DataType'Size use 64;

   --  A new Theme, like Theme.new () in GDScript.
   function Create return Theme'Class;

   --  Creates or changes the value of the icon property defined by Name and Theme_Type. Use Clear_Icon to remove
   --  the property.
   procedure Set_Icon
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Texture    : Godot.Texture2D.Texture2D'Class);

   --  Returns the icon property defined by Name and Theme_Type, if it exists.
   --  Returns the engine fallback icon value if the property doesn't exist (see ThemeDB.fallback_icon). Use
   --  Has_Icon to check for existence.
   function Get_Icon
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.Texture2D.Texture2D'Class;

   --  Returns true if the icon property defined by Name and Theme_Type exists.
   --  Returns false if it doesn't exist. Use Set_Icon to define it.
   function Has_Icon
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean;

   --  Renames the icon property defined by Old_Name and Theme_Type to Name, if it exists.
   --  Fails if it doesn't exist, or if a similar property with the new name already exists. Use Has_Icon to
   --  check for existence, and Clear_Icon to remove the existing property.
   procedure Rename_Icon
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   --  Removes the icon property defined by Name and Theme_Type, if it exists.
   --  Fails if it doesn't exist. Use Has_Icon to check for existence.
   procedure Clear_Icon
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   --  Returns a list of names for icon properties defined with Theme_Type. Use Get_Icon_Type_List to get a list
   --  of possible theme type names.
   function Get_Icon_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray;

   --  Returns a list of all unique theme type names for icon properties. Use Get_Type_List to get a list of all
   --  unique theme types.
   function Get_Icon_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray;

   --  Creates or changes the value of the StyleBox property defined by Name and Theme_Type. Use Clear_Stylebox
   --  to remove the property.
   procedure Set_Stylebox
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Texture    : Godot.StyleBox.StyleBox'Class);

   --  Returns the StyleBox property defined by Name and Theme_Type, if it exists.
   --  Returns the engine fallback stylebox value if the property doesn't exist (see ThemeDB.fallback_stylebox).
   --  Use Has_Stylebox to check for existence.
   function Get_Stylebox
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.StyleBox.StyleBox'Class;

   --  Returns true if the StyleBox property defined by Name and Theme_Type exists.
   --  Returns false if it doesn't exist. Use Set_Stylebox to define it.
   function Has_Stylebox
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean;

   --  Renames the StyleBox property defined by Old_Name and Theme_Type to Name, if it exists.
   --  Fails if it doesn't exist, or if a similar property with the new name already exists. Use Has_Stylebox to
   --  check for existence, and Clear_Stylebox to remove the existing property.
   procedure Rename_Stylebox
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   --  Removes the StyleBox property defined by Name and Theme_Type, if it exists.
   --  Fails if it doesn't exist. Use Has_Stylebox to check for existence.
   procedure Clear_Stylebox
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   --  Returns a list of names for StyleBox properties defined with Theme_Type. Use Get_Stylebox_Type_List to get
   --  a list of possible theme type names.
   function Get_Stylebox_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray;

   --  Returns a list of all unique theme type names for StyleBox properties. Use Get_Type_List to get a list of
   --  all unique theme types.
   function Get_Stylebox_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray;

   --  Creates or changes the value of the Font property defined by Name and Theme_Type. Use Clear_Font to remove
   --  the property.
   procedure Set_Font
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Font_Value : Godot.Font.Font'Class);

   --  Returns the Font property defined by Name and Theme_Type, if it exists.
   --  Returns the default theme font if the property doesn't exist and the default theme font is set up (see
   --  default_font). Use Has_Font to check for existence of the property and Has_Default_Font to check for
   --  existence of the default theme font.
   --  Returns the engine fallback font value, if neither exist (see ThemeDB.fallback_font).
   function Get_Font
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.Font.Font'Class;

   --  Returns true if the Font property defined by Name and Theme_Type exists, or if the default theme font is
   --  set up (see Has_Default_Font).
   --  Returns false if neither exist. Use Set_Font to define the property.
   function Has_Font
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean;

   --  Renames the Font property defined by Old_Name and Theme_Type to Name, if it exists.
   --  Fails if it doesn't exist, or if a similar property with the new name already exists. Use Has_Font to
   --  check for existence, and Clear_Font to remove the existing property.
   procedure Rename_Font
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   --  Removes the Font property defined by Name and Theme_Type, if it exists.
   --  Fails if it doesn't exist. Use Has_Font to check for existence.
   procedure Clear_Font
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   --  Returns a list of names for Font properties defined with Theme_Type. Use Get_Font_Type_List to get a list
   --  of possible theme type names.
   function Get_Font_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray;

   --  Returns a list of all unique theme type names for Font properties. Use Get_Type_List to get a list of all
   --  unique theme types.
   function Get_Font_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray;

   --  Creates or changes the value of the font size property defined by Name and Theme_Type. Use Clear_Font_Size
   --  to remove the property.
   procedure Set_Font_Size
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Font_Size  : Integer);

   --  Returns the font size property defined by Name and Theme_Type, if it exists.
   --  Returns the default theme font size if the property doesn't exist and the default theme font size is set
   --  up (see default_font_size). Use Has_Font_Size to check for existence of the property and
   --  Has_Default_Font_Size to check for existence of the default theme font.
   --  Returns the engine fallback font size value, if neither exist (see ThemeDB.fallback_font_size).
   function Get_Font_Size
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Integer;

   --  Returns true if the font size property defined by Name and Theme_Type exists, or if the default theme font
   --  size is set up (see Has_Default_Font_Size).
   --  Returns false if neither exist. Use Set_Font_Size to define the property.
   function Has_Font_Size
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean;

   --  Renames the font size property defined by Old_Name and Theme_Type to Name, if it exists.
   --  Fails if it doesn't exist, or if a similar property with the new name already exists. Use Has_Font_Size to
   --  check for existence, and Clear_Font_Size to remove the existing property.
   procedure Rename_Font_Size
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   --  Removes the font size property defined by Name and Theme_Type, if it exists.
   --  Fails if it doesn't exist. Use Has_Font_Size to check for existence.
   procedure Clear_Font_Size
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   --  Returns a list of names for font size properties defined with Theme_Type. Use Get_Font_Size_Type_List to
   --  get a list of possible theme type names.
   function Get_Font_Size_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray;

   --  Returns a list of all unique theme type names for font size properties. Use Get_Type_List to get a list of
   --  all unique theme types.
   function Get_Font_Size_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray;

   --  Creates or changes the value of the Color property defined by Name and Theme_Type. Use Clear_Color to
   --  remove the property.
   procedure Set_Color
     (Self        : Godot.Theme.Theme;
      Name        : Godot.StringName;
      Theme_Type  : Godot.StringName;
      Color_Value : Godot.Color);

   --  Returns the Color property defined by Name and Theme_Type, if it exists.
   --  Returns the default color value if the property doesn't exist. Use Has_Color to check for existence.
   function Get_Color
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.Color;

   --  Returns true if the Color property defined by Name and Theme_Type exists.
   --  Returns false if it doesn't exist. Use Set_Color to define it.
   function Has_Color
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean;

   --  Renames the Color property defined by Old_Name and Theme_Type to Name, if it exists.
   --  Fails if it doesn't exist, or if a similar property with the new name already exists. Use Has_Color to
   --  check for existence, and Clear_Color to remove the existing property.
   procedure Rename_Color
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   --  Removes the Color property defined by Name and Theme_Type, if it exists.
   --  Fails if it doesn't exist. Use Has_Color to check for existence.
   procedure Clear_Color
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   --  Returns a list of names for Color properties defined with Theme_Type. Use Get_Color_Type_List to get a
   --  list of possible theme type names.
   function Get_Color_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray;

   --  Returns a list of all unique theme type names for Color properties. Use Get_Type_List to get a list of all
   --  unique theme types.
   function Get_Color_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray;

   --  Creates or changes the value of the constant property defined by Name and Theme_Type. Use Clear_Constant
   --  to remove the property.
   procedure Set_Constant
     (Self           : Godot.Theme.Theme;
      Name           : Godot.StringName;
      Theme_Type     : Godot.StringName;
      Constant_Value : Integer);

   --  Returns the constant property defined by Name and Theme_Type, if it exists.
   --  Returns 0 if the property doesn't exist. Use Has_Constant to check for existence.
   function Get_Constant
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Integer;

   --  Returns true if the constant property defined by Name and Theme_Type exists.
   --  Returns false if it doesn't exist. Use Set_Constant to define it.
   function Has_Constant
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean;

   --  Renames the constant property defined by Old_Name and Theme_Type to Name, if it exists.
   --  Fails if it doesn't exist, or if a similar property with the new name already exists. Use Has_Constant to
   --  check for existence, and Clear_Constant to remove the existing property.
   procedure Rename_Constant
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   --  Removes the constant property defined by Name and Theme_Type, if it exists.
   --  Fails if it doesn't exist. Use Has_Constant to check for existence.
   procedure Clear_Constant
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   --  Returns a list of names for constant properties defined with Theme_Type. Use Get_Constant_Type_List to get
   --  a list of possible theme type names.
   function Get_Constant_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray;

   --  Returns a list of all unique theme type names for constant properties. Use Get_Type_List to get a list of
   --  all unique theme types.
   function Get_Constant_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray;

   --  Creates or changes the value of the sound property defined by Name and Theme_Type. Use Clear_Sound to
   --  remove the property.
   procedure Set_Sound
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Sound      : Godot.AudioStream.AudioStream'Class);

   --  Returns the sound property defined by Name and Theme_Type, if it exists.
   --  Returns the engine fallback sound value if the property doesn't exist (see ThemeDB.fallback_sound). Use
   --  Has_Sound to check for existence.
   function Get_Sound
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.AudioStream.AudioStream'Class;

   --  Returns true if the sound property defined by Name and Theme_Type exists.
   --  Returns false if it doesn't exist. Use Set_Sound to define it.
   function Has_Sound
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean;

   --  Renames the sound property defined by Old_Name and Theme_Type to Name, if it exists.
   --  Fails if it doesn't exist, or if a similar property with the new name already exists. Use Has_Sound to
   --  check for existence, and Clear_Sound to remove the existing property.
   procedure Rename_Sound
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   --  Removes the sound property defined by Name and Theme_Type, if it exists.
   --  Fails if it doesn't exist. Use Has_Sound to check for existence.
   procedure Clear_Sound
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   --  Returns a list of names for sound properties defined with Theme_Type. Use Get_Sound_Type_List to get a
   --  list of possible theme type names.
   function Get_Sound_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray;

   --  Returns a list of all unique theme type names for sound properties. Use Get_Type_List to get a list of all
   --  unique theme types.
   function Get_Sound_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray;

   --  The default base scale factor of this theme resource. Used by some controls to scale their visual
   --  properties based on the global scale factor. If this value is set to 0.0, the global scale factor is used
   --  (see ThemeDB.fallback_base_scale).
   --  Use Has_Default_Base_Scale to check if this value is valid.
   procedure Set_Default_Base_Scale (Self : Godot.Theme.Theme; Base_Scale : Float);

   --  The default base scale factor of this theme resource. Used by some controls to scale their visual
   --  properties based on the global scale factor. If this value is set to 0.0, the global scale factor is used
   --  (see ThemeDB.fallback_base_scale).
   --  Use Has_Default_Base_Scale to check if this value is valid.
   function Get_Default_Base_Scale (Self : Godot.Theme.Theme) return Float;

   --  Returns true if default_base_scale has a valid value.
   --  Returns false if it doesn't. The value must be greater than 0.0 to be considered valid.
   function Has_Default_Base_Scale (Self : Godot.Theme.Theme) return Boolean;

   --  The default font of this theme resource. Used as the default value when trying to fetch a font resource
   --  that doesn't exist in this theme or is in invalid state. If the default font is also missing or invalid,
   --  the engine fallback value is used (see ThemeDB.fallback_font).
   --  Use Has_Default_Font to check if this value is valid.
   procedure Set_Default_Font (Self : Godot.Theme.Theme; Font_Value : Godot.Font.Font'Class);

   --  The default font of this theme resource. Used as the default value when trying to fetch a font resource
   --  that doesn't exist in this theme or is in invalid state. If the default font is also missing or invalid,
   --  the engine fallback value is used (see ThemeDB.fallback_font).
   --  Use Has_Default_Font to check if this value is valid.
   function Get_Default_Font (Self : Godot.Theme.Theme) return Godot.Font.Font'Class;

   --  Returns true if default_font has a valid value.
   --  Returns false if it doesn't.
   function Has_Default_Font (Self : Godot.Theme.Theme) return Boolean;

   --  The default font size of this theme resource. Used as the default value when trying to fetch a font size
   --  value that doesn't exist in this theme or is in invalid state. If the default font size is also missing or
   --  invalid, the engine fallback value is used (see ThemeDB.fallback_font_size).
   --  Values below 1 are invalid and can be used to unset the property. Use Has_Default_Font_Size to check if
   --  this value is valid.
   procedure Set_Default_Font_Size (Self : Godot.Theme.Theme; Font_Size : Integer);

   --  The default font size of this theme resource. Used as the default value when trying to fetch a font size
   --  value that doesn't exist in this theme or is in invalid state. If the default font size is also missing or
   --  invalid, the engine fallback value is used (see ThemeDB.fallback_font_size).
   --  Values below 1 are invalid and can be used to unset the property. Use Has_Default_Font_Size to check if
   --  this value is valid.
   function Get_Default_Font_Size (Self : Godot.Theme.Theme) return Integer;

   --  Returns true if default_font_size has a valid value.
   --  Returns false if it doesn't. The value must be greater than 0 to be considered valid.
   function Has_Default_Font_Size (Self : Godot.Theme.Theme) return Boolean;

   --  Creates or changes the value of the theme property of Data_Type defined by Name and Theme_Type. Use
   --  Clear_Theme_Item to remove the property.
   --  Fails if the Value type is not accepted by Data_Type.
   --  Note: This method is analogous to calling the corresponding data type specific method, but can be used for
   --  more generalized logic.
   procedure Set_Theme_Item
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Value      : Godot.Variant);

   --  Returns the theme property of Data_Type defined by Name and Theme_Type, if it exists.
   --  Returns the engine fallback value if the property doesn't exist (see ThemeDB). Use Has_Theme_Item to check
   --  for existence.
   --  Note: This method is analogous to calling the corresponding data type specific method, but can be used for
   --  more generalized logic.
   function Get_Theme_Item
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.Variant;

   --  Returns true if the theme property of Data_Type defined by Name and Theme_Type exists.
   --  Returns false if it doesn't exist. Use Set_Theme_Item to define it.
   --  Note: This method is analogous to calling the corresponding data type specific method, but can be used for
   --  more generalized logic.
   function Has_Theme_Item
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean;

   --  Renames the theme property of Data_Type defined by Old_Name and Theme_Type to Name, if it exists.
   --  Fails if it doesn't exist, or if a similar property with the new name already exists. Use Has_Theme_Item
   --  to check for existence, and Clear_Theme_Item to remove the existing property.
   --  Note: This method is analogous to calling the corresponding data type specific method, but can be used for
   --  more generalized logic.
   procedure Rename_Theme_Item
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   --  Removes the theme property of Data_Type defined by Name and Theme_Type, if it exists.
   --  Fails if it doesn't exist. Use Has_Theme_Item to check for existence.
   --  Note: This method is analogous to calling the corresponding data type specific method, but can be used for
   --  more generalized logic.
   procedure Clear_Theme_Item
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   --  Returns a list of names for properties of Data_Type defined with Theme_Type. Use Get_Theme_Item_Type_List
   --  to get a list of possible theme type names.
   --  Note: This method is analogous to calling the corresponding data type specific method, but can be used for
   --  more generalized logic.
   function Get_Theme_Item_List
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Theme_Type : Godot.GString) return Godot.PackedStringArray;

   --  Returns a list of all unique theme type names for Data_Type properties. Use Get_Type_List to get a list of
   --  all unique theme types.
   --  Note: This method is analogous to calling the corresponding data type specific method, but can be used for
   --  more generalized logic.
   function Get_Theme_Item_Type_List
     (Self      : Godot.Theme.Theme;
      Data_Type : Godot.Theme.DataType) return Godot.PackedStringArray;

   --  Marks Theme_Type as a variation of Base_Type.
   --  This adds Theme_Type as a suggested option for Control.theme_type_variation on a Control that is of the
   --  Base_Type class.
   --  Variations can also be nested, i.e. Base_Type can be another variation. If a chain of variations ends with
   --  a Base_Type matching the class of the Control, the whole chain is going to be suggested as options.
   procedure Set_Type_Variation
     (Self       : Godot.Theme.Theme;
      Theme_Type : Godot.StringName;
      Base_Type  : Godot.StringName);

   --  Returns true if Theme_Type is marked as a variation of Base_Type.
   function Is_Type_Variation
     (Self       : Godot.Theme.Theme;
      Theme_Type : Godot.StringName;
      Base_Type  : Godot.StringName) return Boolean;

   --  Unmarks Theme_Type as being a variation of another theme type. See Set_Type_Variation.
   procedure Clear_Type_Variation (Self : Godot.Theme.Theme; Theme_Type : Godot.StringName);

   --  Returns the name of the base theme type if Theme_Type is a valid variation type. Returns an empty string
   --  otherwise.
   function Get_Type_Variation_Base (Self : Godot.Theme.Theme; Theme_Type : Godot.StringName) return Godot.StringName;

   --  Returns a list of all type variations for the given Base_Type.
   function Get_Type_Variation_List
     (Self      : Godot.Theme.Theme;
      Base_Type : Godot.StringName) return Godot.PackedStringArray;

   --  Adds an empty theme type for every valid data type.
   --  Note: Empty types are not saved with the theme. This method only exists to perform in-memory changes to
   --  the resource. Use available set_* methods to add theme items.
   procedure Add_Type (Self : Godot.Theme.Theme; Theme_Type : Godot.StringName);

   --  Removes the theme type, gracefully discarding defined theme items. If the type is a variation, this
   --  information is also erased. If the type is a base for type variations, those variations lose their base.
   procedure Remove_Type (Self : Godot.Theme.Theme; Theme_Type : Godot.StringName);

   --  Renames the theme type Old_Theme_Type to Theme_Type, if the old type exists and the new one doesn't exist.
   --  Note: Renaming a theme type to an empty name or a variation to a type associated with a built-in class
   --  removes type variation connections in a way that cannot be undone by reversing the rename alone.
   procedure Rename_Type
     (Self           : Godot.Theme.Theme;
      Old_Theme_Type : Godot.StringName;
      Theme_Type     : Godot.StringName);

   --  Returns a list of all unique theme type names. Use the appropriate get_*_type_list method to get a list of
   --  unique theme types for a single data type.
   function Get_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray;

   --  Adds missing and overrides existing definitions with values from the Other theme resource.
   --  Note: This modifies the current theme. If you want to merge two themes together without modifying either
   --  one, create a new empty theme and merge the other two into it one after another.
   procedure Merge_With (Self : Godot.Theme.Theme; Other : Godot.Theme.Theme'Class);

   --  Removes all the theme properties defined on the theme resource.
   procedure Clear (Self : Godot.Theme.Theme);

   --  Make Extended, an Ada type derived from Theme, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Theme.Theme with private;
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
        (Extended, Name, "Theme", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Theme;
