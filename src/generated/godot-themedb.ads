--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.AudioStream;
limited with Godot.Font;
limited with Godot.StyleBox;
limited with Godot.Texture2D;
limited with Godot.Theme;

package Godot.ThemeDB is

   --  A singleton that provides access to static information about Theme resources used by the engine and by
   --  your project.
   --
   --  This singleton provides access to static information about Theme resources used by the engine and by your
   --  projects. You can fetch the default engine theme, as well as your project configured theme.
   --  ThemeDB also contains fallback values for theme properties.
   type ThemeDB is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return ThemeDB;

   --  A new ThemeDB, like ThemeDB.new () in GDScript.
   function Create return ThemeDB'Class;

   --  Returns a reference to the default engine Theme. This theme resource is responsible for the out-of-the-box
   --  look of Control nodes and cannot be overridden.
   function Get_Default_Theme (Self : Godot.ThemeDB.ThemeDB) return Godot.Theme.Theme'Class;

   --  Returns a reference to the custom project Theme. This theme resources allows to override the default
   --  engine theme for every control node in the project.
   --  To set the project theme, see ProjectSettings.gui/theme/custom.
   function Get_Project_Theme (Self : Godot.ThemeDB.ThemeDB) return Godot.Theme.Theme'Class;

   --  The fallback base scale factor of every Control node and Theme resource. Used when no other value is
   --  available to the control.
   --  See also Theme.default_base_scale.
   procedure Set_Fallback_Base_Scale (Self : Godot.ThemeDB.ThemeDB; Base_Scale : Float);

   --  The fallback base scale factor of every Control node and Theme resource. Used when no other value is
   --  available to the control.
   --  See also Theme.default_base_scale.
   function Get_Fallback_Base_Scale (Self : Godot.ThemeDB.ThemeDB) return Float;

   --  The fallback font of every Control node and Theme resource. Used when no other value is available to the
   --  control.
   --  See also Theme.default_font.
   procedure Set_Fallback_Font (Self : Godot.ThemeDB.ThemeDB; Font_Value : Godot.Font.Font'Class);

   --  The fallback font of every Control node and Theme resource. Used when no other value is available to the
   --  control.
   --  See also Theme.default_font.
   function Get_Fallback_Font (Self : Godot.ThemeDB.ThemeDB) return Godot.Font.Font'Class;

   --  The fallback font size of every Control node and Theme resource. Used when no other value is available to
   --  the control.
   --  See also Theme.default_font_size.
   procedure Set_Fallback_Font_Size (Self : Godot.ThemeDB.ThemeDB; Font_Size : Integer);

   --  The fallback font size of every Control node and Theme resource. Used when no other value is available to
   --  the control.
   --  See also Theme.default_font_size.
   function Get_Fallback_Font_Size (Self : Godot.ThemeDB.ThemeDB) return Integer;

   --  The fallback icon of every Control node and Theme resource. Used when no other value is available to the
   --  control.
   procedure Set_Fallback_Icon (Self : Godot.ThemeDB.ThemeDB; Icon : Godot.Texture2D.Texture2D'Class);

   --  The fallback icon of every Control node and Theme resource. Used when no other value is available to the
   --  control.
   function Get_Fallback_Icon (Self : Godot.ThemeDB.ThemeDB) return Godot.Texture2D.Texture2D'Class;

   --  The fallback stylebox of every Control node and Theme resource. Used when no other value is available to
   --  the control.
   procedure Set_Fallback_Stylebox (Self : Godot.ThemeDB.ThemeDB; Stylebox_Value : Godot.StyleBox.StyleBox'Class);

   --  The fallback stylebox of every Control node and Theme resource. Used when no other value is available to
   --  the control.
   function Get_Fallback_Stylebox (Self : Godot.ThemeDB.ThemeDB) return Godot.StyleBox.StyleBox'Class;

   --  The fallback sound of every Control node and Theme resource. Used when no other value is available to the
   --  control.
   procedure Set_Fallback_Sound (Self : Godot.ThemeDB.ThemeDB; Audio : Godot.AudioStream.AudioStream'Class);

   --  The fallback sound of every Control node and Theme resource. Used when no other value is available to the
   --  control.
   function Get_Fallback_Sound (Self : Godot.ThemeDB.ThemeDB) return Godot.AudioStream.AudioStream'Class;

   --  The methods above, called on the Singleton.
   function Get_Default_Theme return Godot.Theme.Theme'Class;
   function Get_Project_Theme return Godot.Theme.Theme'Class;
   procedure Set_Fallback_Base_Scale (Base_Scale : Float);
   function Get_Fallback_Base_Scale return Float;
   procedure Set_Fallback_Font (Font_Value : Godot.Font.Font'Class);
   function Get_Fallback_Font return Godot.Font.Font'Class;
   procedure Set_Fallback_Font_Size (Font_Size : Integer);
   function Get_Fallback_Font_Size return Integer;
   procedure Set_Fallback_Icon (Icon : Godot.Texture2D.Texture2D'Class);
   function Get_Fallback_Icon return Godot.Texture2D.Texture2D'Class;
   procedure Set_Fallback_Stylebox (Stylebox_Value : Godot.StyleBox.StyleBox'Class);
   function Get_Fallback_Stylebox return Godot.StyleBox.StyleBox'Class;
   procedure Set_Fallback_Sound (Audio : Godot.AudioStream.AudioStream'Class);
   function Get_Fallback_Sound return Godot.AudioStream.AudioStream'Class;

   --  Make Extended, an Ada type derived from ThemeDB, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ThemeDB.ThemeDB with private;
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
        (Extended, Name, "ThemeDB", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ThemeDB;
