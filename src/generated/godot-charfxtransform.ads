--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.CharFXTransform is

   --  Controls how an individual character will be displayed in a RichTextEffect.
   --
   --  By setting various properties on this object, you can control how individual characters will be displayed
   --  in a RichTextEffect.
   type CharFXTransform is new Godot.RefCounted.RefCounted with null record;

   --  A new CharFXTransform, like CharFXTransform.new () in GDScript.
   function Create return CharFXTransform'Class;

   --  The current transform of the current glyph. It can be overridden (for example, by driving the position and
   --  rotation from a curve). You can also alter the existing value to apply transforms on top of other effects.
   function Get_Transform (Self : Godot.CharFXTransform.CharFXTransform) return Godot.Transform2D;

   --  The current transform of the current glyph. It can be overridden (for example, by driving the position and
   --  rotation from a curve). You can also alter the existing value to apply transforms on top of other effects.
   procedure Set_Transform (Self : Godot.CharFXTransform.CharFXTransform; Transform : Godot.Transform2D);

   --  Absolute character range in the string, corresponding to the glyph.
   --  Note: Read-only. Setting this property won't affect drawing.
   function Get_Range (Self : Godot.CharFXTransform.CharFXTransform) return Godot.Vector2i;

   --  Absolute character range in the string, corresponding to the glyph.
   --  Note: Read-only. Setting this property won't affect drawing.
   procedure Set_Range (Self : Godot.CharFXTransform.CharFXTransform; Range_Value : Godot.Vector2i);

   --  The time elapsed since the RichTextLabel was added to the scene tree (in seconds). Time stops when the
   --  RichTextLabel is paused (see Node.process_mode). Resets when the text in the RichTextLabel is changed.
   --  Note: Time still passes while the RichTextLabel is hidden.
   function Get_Elapsed_Time (Self : Godot.CharFXTransform.CharFXTransform) return Long_Float;

   --  The time elapsed since the RichTextLabel was added to the scene tree (in seconds). Time stops when the
   --  RichTextLabel is paused (see Node.process_mode). Resets when the text in the RichTextLabel is changed.
   --  Note: Time still passes while the RichTextLabel is hidden.
   procedure Set_Elapsed_Time (Self : Godot.CharFXTransform.CharFXTransform; Time : Long_Float);

   --  If true, the character will be drawn. If false, the character will be hidden. Characters around hidden
   --  characters will reflow to take the space of hidden characters. If this is not desired, set their color to
   --  Color(1, 1, 1, 0) instead.
   function Is_Visible (Self : Godot.CharFXTransform.CharFXTransform) return Boolean;

   --  If true, the character will be drawn. If false, the character will be hidden. Characters around hidden
   --  characters will reflow to take the space of hidden characters. If this is not desired, set their color to
   --  Color(1, 1, 1, 0) instead.
   procedure Set_Visibility (Self : Godot.CharFXTransform.CharFXTransform; Visibility : Boolean);

   --  If true, FX transform is called for outline drawing.
   --  Note: Read-only. Setting this property won't affect drawing.
   function Is_Outline (Self : Godot.CharFXTransform.CharFXTransform) return Boolean;

   --  If true, FX transform is called for outline drawing.
   --  Note: Read-only. Setting this property won't affect drawing.
   procedure Set_Outline (Self : Godot.CharFXTransform.CharFXTransform; Outline : Boolean);

   --  The position offset the character will be drawn with (in pixels).
   function Get_Offset (Self : Godot.CharFXTransform.CharFXTransform) return Godot.Vector2;

   --  The position offset the character will be drawn with (in pixels).
   procedure Set_Offset (Self : Godot.CharFXTransform.CharFXTransform; Offset : Godot.Vector2);

   --  The color the character will be drawn with.
   function Get_Color (Self : Godot.CharFXTransform.CharFXTransform) return Godot.Color;

   --  The color the character will be drawn with.
   procedure Set_Color (Self : Godot.CharFXTransform.CharFXTransform; Color_Value : Godot.Color);

   --  Contains the arguments passed in the opening BBCode tag. By default, arguments are strings; if their
   --  contents match a type such as bool, int or float, they will be converted automatically. Color codes in the
   --  form #rrggbb or #rgb will be converted to an opaque Color. String arguments may not contain spaces, even
   --  if they're quoted. If present, quotes will also be present in the final string.
   --  For example, the opening BBCode tag [example foo=hello bar=true baz=42 color=#ffffff] will map to the
   --  following Dictionary:
   --
   --    {"foo": "hello", "bar": true, "baz": 42, "color": Color(1, 1, 1, 1)}
   function Get_Environment (Self : Godot.CharFXTransform.CharFXTransform) return Godot.Dictionary;

   --  Contains the arguments passed in the opening BBCode tag. By default, arguments are strings; if their
   --  contents match a type such as bool, int or float, they will be converted automatically. Color codes in the
   --  form #rrggbb or #rgb will be converted to an opaque Color. String arguments may not contain spaces, even
   --  if they're quoted. If present, quotes will also be present in the final string.
   --  For example, the opening BBCode tag [example foo=hello bar=true baz=42 color=#ffffff] will map to the
   --  following Dictionary:
   --
   --    {"foo": "hello", "bar": true, "baz": 42, "color": Color(1, 1, 1, 1)}
   procedure Set_Environment (Self : Godot.CharFXTransform.CharFXTransform; Environment : Godot.Dictionary);

   --  Glyph index specific to the font. If you want to replace this glyph, use TextServer.Font_Get_Glyph_Index
   --  with font to get a new glyph index for a single character.
   function Get_Glyph_Index (Self : Godot.CharFXTransform.CharFXTransform) return Interfaces.Unsigned_32;

   --  Glyph index specific to the font. If you want to replace this glyph, use TextServer.Font_Get_Glyph_Index
   --  with font to get a new glyph index for a single character.
   procedure Set_Glyph_Index (Self : Godot.CharFXTransform.CharFXTransform; Glyph_Index : Interfaces.Unsigned_32);

   --  The character offset of the glyph, relative to the current RichTextEffect custom block.
   --  Note: Read-only. Setting this property won't affect drawing.
   function Get_Relative_Index (Self : Godot.CharFXTransform.CharFXTransform) return Integer;

   --  The character offset of the glyph, relative to the current RichTextEffect custom block.
   --  Note: Read-only. Setting this property won't affect drawing.
   procedure Set_Relative_Index (Self : Godot.CharFXTransform.CharFXTransform; Relative_Index : Integer);

   --  Number of glyphs in the grapheme cluster. This value is set in the first glyph of a cluster.
   --  Note: Read-only. Setting this property won't affect drawing.
   function Get_Glyph_Count (Self : Godot.CharFXTransform.CharFXTransform) return Interfaces.Unsigned_8;

   --  Number of glyphs in the grapheme cluster. This value is set in the first glyph of a cluster.
   --  Note: Read-only. Setting this property won't affect drawing.
   procedure Set_Glyph_Count (Self : Godot.CharFXTransform.CharFXTransform; Glyph_Count : Interfaces.Unsigned_8);

   --  Glyph flags. See TextServer.GraphemeFlag for more info.
   --  Note: Read-only. Setting this property won't affect drawing.
   function Get_Glyph_Flags (Self : Godot.CharFXTransform.CharFXTransform) return Interfaces.Unsigned_16;

   --  Glyph flags. See TextServer.GraphemeFlag for more info.
   --  Note: Read-only. Setting this property won't affect drawing.
   procedure Set_Glyph_Flags (Self : Godot.CharFXTransform.CharFXTransform; Glyph_Flags : Interfaces.Unsigned_16);

   --  TextServer RID of the font used to render glyph, this value can be used with TextServer.font_* methods to
   --  retrieve font information.
   --  Note: Read-only. Setting this property won't affect drawing.
   function Get_Font (Self : Godot.CharFXTransform.CharFXTransform) return Godot.RID;

   --  TextServer RID of the font used to render glyph, this value can be used with TextServer.font_* methods to
   --  retrieve font information.
   --  Note: Read-only. Setting this property won't affect drawing.
   procedure Set_Font (Self : Godot.CharFXTransform.CharFXTransform; Font : Godot.RID);

   --  Make Extended, an Ada type derived from CharFXTransform, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CharFXTransform.CharFXTransform with private;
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
        (Extended, Name, "CharFXTransform", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.CharFXTransform;
