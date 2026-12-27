--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;

package Godot.Curve is

   --  A mathematical curve.
   --
   --  This resource describes a mathematical curve by defining a set of points and tangents at each point. By
   --  default, it ranges between 0 and 1 on the X and Y axes, but these ranges can be changed.
   --  Please note that many resources and nodes assume they are given unit curves. A unit curve is a curve whose
   --  domain (the X axis) is between 0 and 1. Some examples of unit curve usage are CPUParticles2D.angle_curve
   --  and Line2D.width_curve.
   type Curve is new Godot.Resource.Resource with null record;

   type TangentMode is
      --  The tangent on this side of the point is user-defined.
     (TANGENT_FREE,
      --  The curve calculates the tangent on this side of the point as the slope halfway towards the adjacent
      --  point.
      TANGENT_LINEAR,
      --  The total number of available tangent modes.
      TANGENT_MODE_COUNT);
   for TangentMode use
     (TANGENT_FREE => 0,
      TANGENT_LINEAR => 1,
      TANGENT_MODE_COUNT => 2);
   for TangentMode'Size use 64;

   --  A new Curve, like Curve.new () in GDScript.
   function Create return Curve'Class;

   --  The number of points describing the curve.
   function Get_Point_Count (Self : Godot.Curve.Curve) return Integer;

   --  The number of points describing the curve.
   procedure Set_Point_Count (Self : Godot.Curve.Curve; Count : Integer);

   --  Adds a point to the curve. For each side, if the *_mode is TANGENT_LINEAR, the *_tangent angle (in
   --  degrees) uses the slope of the curve halfway to the adjacent point. Allows custom assignments to the
   --  *_tangent angle if *_mode is set to TANGENT_FREE.
   function Add_Point
     (Self          : Godot.Curve.Curve;
      Position      : Godot.Vector2;
      Left_Tangent  : Float := 0.0;
      Right_Tangent : Float := 0.0;
      Left_Mode     : Godot.Curve.TangentMode := Godot.Curve.TANGENT_FREE;
      Right_Mode    : Godot.Curve.TangentMode := Godot.Curve.TANGENT_FREE) return Integer;

   --  Removes the point at Index from the curve.
   procedure Remove_Point (Self : Godot.Curve.Curve; Index : Integer);

   --  Removes all points from the curve.
   procedure Clear_Points (Self : Godot.Curve.Curve);

   --  Returns the curve coordinates for the point at Index.
   function Get_Point_Position (Self : Godot.Curve.Curve; Index : Integer) return Godot.Vector2;

   --  Assigns the vertical position Y to the point at Index.
   procedure Set_Point_Value
     (Self  : Godot.Curve.Curve;
      Index : Integer;
      Y     : Float);

   --  Assigns the horizontal position Offset to the point at Index.
   function Set_Point_Offset
     (Self   : Godot.Curve.Curve;
      Index  : Integer;
      Offset : Float) return Integer;

   --  Returns the Y value for the point that would exist at the X position Offset along the curve.
   function Sample (Self : Godot.Curve.Curve; Offset : Float) return Float;

   --  Returns the Y value for the point that would exist at the X position Offset along the curve using the
   --  baked cache. Bakes the curve's points if not already baked.
   function Sample_Baked (Self : Godot.Curve.Curve; Offset : Float) return Float;

   --  Returns the left tangent angle (in degrees) for the point at Index.
   function Get_Point_Left_Tangent (Self : Godot.Curve.Curve; Index : Integer) return Float;

   --  Returns the right tangent angle (in degrees) for the point at Index.
   function Get_Point_Right_Tangent (Self : Godot.Curve.Curve; Index : Integer) return Float;

   --  Returns the left TangentMode for the point at Index.
   function Get_Point_Left_Mode (Self : Godot.Curve.Curve; Index : Integer) return Godot.Curve.TangentMode;

   --  Returns the right TangentMode for the point at Index.
   function Get_Point_Right_Mode (Self : Godot.Curve.Curve; Index : Integer) return Godot.Curve.TangentMode;

   --  Sets the left tangent angle for the point at Index to Tangent.
   procedure Set_Point_Left_Tangent
     (Self    : Godot.Curve.Curve;
      Index   : Integer;
      Tangent : Float);

   --  Sets the right tangent angle for the point at Index to Tangent.
   procedure Set_Point_Right_Tangent
     (Self    : Godot.Curve.Curve;
      Index   : Integer;
      Tangent : Float);

   --  Sets the left TangentMode for the point at Index to Mode.
   procedure Set_Point_Left_Mode
     (Self  : Godot.Curve.Curve;
      Index : Integer;
      Mode  : Godot.Curve.TangentMode);

   --  Sets the right TangentMode for the point at Index to Mode.
   procedure Set_Point_Right_Mode
     (Self  : Godot.Curve.Curve;
      Index : Integer;
      Mode  : Godot.Curve.TangentMode);

   --  The minimum value (y-coordinate) that points can have. Tangents can cause lower values between points.
   function Get_Min_Value (Self : Godot.Curve.Curve) return Float;

   --  The minimum value (y-coordinate) that points can have. Tangents can cause lower values between points.
   procedure Set_Min_Value (Self : Godot.Curve.Curve; Min : Float);

   --  The maximum value (y-coordinate) that points can have. Tangents can cause higher values between points.
   function Get_Max_Value (Self : Godot.Curve.Curve) return Float;

   --  The maximum value (y-coordinate) that points can have. Tangents can cause higher values between points.
   procedure Set_Max_Value (Self : Godot.Curve.Curve; Max : Float);

   --  Returns the difference between min_value and max_value.
   function Get_Value_Range (Self : Godot.Curve.Curve) return Float;

   --  The minimum domain (x-coordinate) that points can have.
   function Get_Min_Domain (Self : Godot.Curve.Curve) return Float;

   --  The minimum domain (x-coordinate) that points can have.
   procedure Set_Min_Domain (Self : Godot.Curve.Curve; Min : Float);

   --  The maximum domain (x-coordinate) that points can have.
   function Get_Max_Domain (Self : Godot.Curve.Curve) return Float;

   --  The maximum domain (x-coordinate) that points can have.
   procedure Set_Max_Domain (Self : Godot.Curve.Curve; Max : Float);

   --  Returns the difference between min_domain and max_domain.
   function Get_Domain_Range (Self : Godot.Curve.Curve) return Float;

   --  Removes duplicate points, i.e. points that are less than 0.00001 units (engine epsilon value) away from
   --  their neighbor on the curve.
   procedure Clean_Dupes (Self : Godot.Curve.Curve);

   --  Recomputes the baked cache of points for the curve.
   procedure Bake (Self : Godot.Curve.Curve);

   --  The number of points to include in the baked (i.e. cached) curve data.
   function Get_Bake_Resolution (Self : Godot.Curve.Curve) return Integer;

   --  The number of points to include in the baked (i.e. cached) curve data.
   procedure Set_Bake_Resolution (Self : Godot.Curve.Curve; Resolution : Integer);

   --  Make Extended, an Ada type derived from Curve, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Curve.Curve with private;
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
        (Extended, Name, "Curve", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Curve;
