--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;

package Godot.Gradient is

   --  A color transition.
   --
   --  This resource describes a color transition by defining a set of colored points and how to interpolate
   --  between them.
   --  See also Curve which supports more complex easing methods, but does not support colors.
   type Gradient is new Godot.Resource.Resource with null record;

   type InterpolationMode is
      --  Linear interpolation.
     (GRADIENT_INTERPOLATE_LINEAR,
      --  Constant interpolation, color changes abruptly at each point and stays uniform between. This might
      --  cause visible aliasing when used for a gradient texture in some cases.
      GRADIENT_INTERPOLATE_CONSTANT,
      --  Cubic interpolation.
      GRADIENT_INTERPOLATE_CUBIC);
   for InterpolationMode use
     (GRADIENT_INTERPOLATE_LINEAR => 0,
      GRADIENT_INTERPOLATE_CONSTANT => 1,
      GRADIENT_INTERPOLATE_CUBIC => 2);
   for InterpolationMode'Size use 64;

   type ColorSpace is
      --  sRGB color space.
     (GRADIENT_COLOR_SPACE_SRGB,
      --  Linear sRGB color space.
      GRADIENT_COLOR_SPACE_LINEAR_SRGB,
      --  Oklab (https://bottosson.github.io/posts/oklab/) color space. This color space provides a smooth and
      --  uniform-looking transition between colors.
      GRADIENT_COLOR_SPACE_OKLAB);
   for ColorSpace use
     (GRADIENT_COLOR_SPACE_SRGB => 0,
      GRADIENT_COLOR_SPACE_LINEAR_SRGB => 1,
      GRADIENT_COLOR_SPACE_OKLAB => 2);
   for ColorSpace'Size use 64;

   --  A new Gradient, like Gradient.new () in GDScript.
   function Create return Gradient'Class;

   --  Adds the specified color to the gradient, with the specified offset.
   procedure Add_Point
     (Self        : Godot.Gradient.Gradient;
      Offset      : Float;
      Color_Value : Godot.Color);

   --  Removes the color at index Point.
   procedure Remove_Point (Self : Godot.Gradient.Gradient; Point : Integer);

   --  Sets the offset for the gradient color at index Point.
   procedure Set_Offset
     (Self   : Godot.Gradient.Gradient;
      Point  : Integer;
      Offset : Float);

   --  Returns the offset of the gradient color at index Point.
   function Get_Offset (Self : Godot.Gradient.Gradient; Point : Integer) return Float;

   --  Reverses/mirrors the gradient.
   --  Note: This method mirrors all points around the middle of the gradient, which may produce unexpected
   --  results when interpolation_mode is set to GRADIENT_INTERPOLATE_CONSTANT.
   procedure Reverse_Value (Self : Godot.Gradient.Gradient);

   --  Sets the color of the gradient color at index Point.
   procedure Set_Color
     (Self        : Godot.Gradient.Gradient;
      Point       : Integer;
      Color_Value : Godot.Color);

   --  Returns the color of the gradient color at index Point.
   function Get_Color (Self : Godot.Gradient.Gradient; Point : Integer) return Godot.Color;

   --  Returns the interpolated color specified by Offset. Offset should be between 0.0 and 1.0 (inclusive).
   --  Using a value lower than 0.0 will return the same color as 0.0, and using a value higher than 1.0 will
   --  return the same color as 1.0. If your input value is not within this range, consider using
   --  @GlobalScope.Remap on the input value with output values set to 0.0 and 1.0.
   function Sample (Self : Godot.Gradient.Gradient; Offset : Float) return Godot.Color;

   --  Returns the number of colors in the gradient.
   function Get_Point_Count (Self : Godot.Gradient.Gradient) return Integer;

   --  Gradient's offsets as a PackedFloat32Array.
   --  Note: Setting this property updates all offsets at once. To update any offset individually use Set_Offset.
   procedure Set_Offsets (Self : Godot.Gradient.Gradient; Offsets : Godot.PackedFloat32Array);

   --  Gradient's offsets as a PackedFloat32Array.
   --  Note: Setting this property updates all offsets at once. To update any offset individually use Set_Offset.
   function Get_Offsets (Self : Godot.Gradient.Gradient) return Godot.PackedFloat32Array;

   --  Gradient's colors as a PackedColorArray.
   --  Note: Setting this property updates all colors at once. To update any color individually use Set_Color.
   procedure Set_Colors (Self : Godot.Gradient.Gradient; Colors : Godot.PackedColorArray);

   --  Gradient's colors as a PackedColorArray.
   --  Note: Setting this property updates all colors at once. To update any color individually use Set_Color.
   function Get_Colors (Self : Godot.Gradient.Gradient) return Godot.PackedColorArray;

   --  The algorithm used to interpolate between points of the gradient.
   procedure Set_Interpolation_Mode
     (Self               : Godot.Gradient.Gradient;
      Interpolation_Mode : Godot.Gradient.InterpolationMode);

   --  The algorithm used to interpolate between points of the gradient.
   function Get_Interpolation_Mode (Self : Godot.Gradient.Gradient) return Godot.Gradient.InterpolationMode;

   --  The color space used to interpolate between points of the gradient. It does not affect the returned
   --  colors, which will always use nonlinear sRGB encoding.
   --  Note: This setting has no effect when interpolation_mode is set to GRADIENT_INTERPOLATE_CONSTANT.
   procedure Set_Interpolation_Color_Space
     (Self                      : Godot.Gradient.Gradient;
      Interpolation_Color_Space : Godot.Gradient.ColorSpace);

   --  The color space used to interpolate between points of the gradient. It does not affect the returned
   --  colors, which will always use nonlinear sRGB encoding.
   --  Note: This setting has no effect when interpolation_mode is set to GRADIENT_INTERPOLATE_CONSTANT.
   function Get_Interpolation_Color_Space (Self : Godot.Gradient.Gradient) return Godot.Gradient.ColorSpace;

   --  Make Extended, an Ada type derived from Gradient, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Gradient.Gradient with private;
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
        (Extended, Name, "Gradient", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Gradient;
