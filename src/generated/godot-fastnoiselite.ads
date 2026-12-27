--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Noise;
with Godot.Properties;
with Godot.Signals;

package Godot.FastNoiseLite is

   --  Generates noise using the FastNoiseLite library.
   --
   --  This class generates noise using the FastNoiseLite library, which is a collection of several noise
   --  algorithms including Cellular, Perlin, Value, and more.
   --  Most generated noise values are in the range of [-1, 1], but not always. Some of the cellular noise
   --  algorithms return results above 1.
   type FastNoiseLite is new Godot.Noise.Noise with null record;

   type NoiseType is
      --  As opposed to TYPE_PERLIN, gradients exist in a simplex lattice rather than a grid lattice, avoiding
      --  directional artifacts. Internally uses FastNoiseLite's OpenSimplex2 noise type.
     (TYPE_SIMPLEX,
      --  Modified, higher quality version of TYPE_SIMPLEX, but slower. Internally uses FastNoiseLite's
      --  OpenSimplex2S noise type.
      TYPE_SIMPLEX_SMOOTH,
      --  Cellular includes both Worley noise and Voronoi diagrams which creates various regions of the same
      --  value.
      TYPE_CELLULAR,
      --  A lattice of random gradients. Their dot products are interpolated to obtain values in between the
      --  lattices.
      TYPE_PERLIN,
      --  Similar to value noise (TYPE_VALUE), but slower. Has more variance in peaks and valleys.
      --  Cubic noise can be used to avoid certain artifacts when using value noise to create a bumpmap. In
      --  general, you should always use this mode if the value noise is being used for a heightmap or
      --  bumpmap.
      TYPE_VALUE_CUBIC,
      --  A lattice of points are assigned random values then interpolated based on neighboring values.
      TYPE_VALUE);
   for NoiseType use
     (TYPE_SIMPLEX => 0,
      TYPE_SIMPLEX_SMOOTH => 1,
      TYPE_CELLULAR => 2,
      TYPE_PERLIN => 3,
      TYPE_VALUE_CUBIC => 4,
      TYPE_VALUE => 5);
   for NoiseType'Size use 64;

   type FractalType is
      --  No fractal noise.
     (FRACTAL_NONE,
      --  Method using Fractional Brownian Motion to combine octaves into a fractal.
      FRACTAL_FBM,
      --  Method of combining octaves into a fractal resulting in a "ridged" look.
      FRACTAL_RIDGED,
      --  Method of combining octaves into a fractal with a ping pong effect.
      FRACTAL_PING_PONG);
   for FractalType use
     (FRACTAL_NONE => 0,
      FRACTAL_FBM => 1,
      FRACTAL_RIDGED => 2,
      FRACTAL_PING_PONG => 3);
   for FractalType'Size use 64;

   type CellularDistanceFunction is
      --  Euclidean distance to the nearest point.
     (DISTANCE_EUCLIDEAN,
      --  Squared Euclidean distance to the nearest point.
      DISTANCE_EUCLIDEAN_SQUARED,
      --  Manhattan distance (taxicab metric) to the nearest point.
      DISTANCE_MANHATTAN,
      --  Blend of DISTANCE_EUCLIDEAN and DISTANCE_MANHATTAN to give curved cell boundaries.
      DISTANCE_HYBRID);
   for CellularDistanceFunction use
     (DISTANCE_EUCLIDEAN => 0,
      DISTANCE_EUCLIDEAN_SQUARED => 1,
      DISTANCE_MANHATTAN => 2,
      DISTANCE_HYBRID => 3);
   for CellularDistanceFunction'Size use 64;

   type CellularReturnType is
      --  The cellular distance function will return the same value for all points within a cell.
     (RETURN_CELL_VALUE,
      --  The cellular distance function will return a value determined by the distance to the nearest point.
      RETURN_DISTANCE,
      --  The cellular distance function returns the distance to the second-nearest point.
      RETURN_DISTANCE2,
      --  The distance to the nearest point is added to the distance to the second-nearest point.
      RETURN_DISTANCE2_ADD,
      --  The distance to the nearest point is subtracted from the distance to the second-nearest point.
      RETURN_DISTANCE2_SUB,
      --  The distance to the nearest point is multiplied with the distance to the second-nearest point.
      RETURN_DISTANCE2_MUL,
      --  The distance to the nearest point is divided by the distance to the second-nearest point.
      RETURN_DISTANCE2_DIV);
   for CellularReturnType use
     (RETURN_CELL_VALUE => 0,
      RETURN_DISTANCE => 1,
      RETURN_DISTANCE2 => 2,
      RETURN_DISTANCE2_ADD => 3,
      RETURN_DISTANCE2_SUB => 4,
      RETURN_DISTANCE2_MUL => 5,
      RETURN_DISTANCE2_DIV => 6);
   for CellularReturnType'Size use 64;

   type DomainWarpType is
      --  The domain is warped using the simplex noise algorithm.
     (DOMAIN_WARP_SIMPLEX,
      --  The domain is warped using a simplified version of the simplex noise algorithm.
      DOMAIN_WARP_SIMPLEX_REDUCED,
      --  The domain is warped using a simple noise grid (not as smooth as the other methods, but more
      --  performant).
      DOMAIN_WARP_BASIC_GRID);
   for DomainWarpType use
     (DOMAIN_WARP_SIMPLEX => 0,
      DOMAIN_WARP_SIMPLEX_REDUCED => 1,
      DOMAIN_WARP_BASIC_GRID => 2);
   for DomainWarpType'Size use 64;

   type DomainWarpFractalType is
      --  No fractal noise for warping the space.
     (DOMAIN_WARP_FRACTAL_NONE,
      --  Warping the space progressively, octave for octave, resulting in a more "liquified" distortion.
      DOMAIN_WARP_FRACTAL_PROGRESSIVE,
      --  Warping the space independently for each octave, resulting in a more chaotic distortion.
      DOMAIN_WARP_FRACTAL_INDEPENDENT);
   for DomainWarpFractalType use
     (DOMAIN_WARP_FRACTAL_NONE => 0,
      DOMAIN_WARP_FRACTAL_PROGRESSIVE => 1,
      DOMAIN_WARP_FRACTAL_INDEPENDENT => 2);
   for DomainWarpFractalType'Size use 64;

   --  A new FastNoiseLite, like FastNoiseLite.new () in GDScript.
   function Create return FastNoiseLite'Class;

   --  The noise algorithm used.
   procedure Set_Noise_Type (Self : Godot.FastNoiseLite.FastNoiseLite; Type_Value : Godot.FastNoiseLite.NoiseType);

   --  The noise algorithm used.
   function Get_Noise_Type (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.NoiseType;

   --  The random number seed for all noise types.
   procedure Set_Seed (Self : Godot.FastNoiseLite.FastNoiseLite; Seed : Integer);

   --  The random number seed for all noise types.
   function Get_Seed (Self : Godot.FastNoiseLite.FastNoiseLite) return Integer;

   --  The frequency for all noise types. Low frequency results in smooth noise while high frequency results in
   --  rougher, more granular noise.
   procedure Set_Frequency (Self : Godot.FastNoiseLite.FastNoiseLite; Freq : Float);

   --  The frequency for all noise types. Low frequency results in smooth noise while high frequency results in
   --  rougher, more granular noise.
   function Get_Frequency (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   --  Translate the noise input coordinates by the given Vector3.
   procedure Set_Offset (Self : Godot.FastNoiseLite.FastNoiseLite; Offset : Godot.Vector3);

   --  Translate the noise input coordinates by the given Vector3.
   function Get_Offset (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.Vector3;

   --  The method for combining octaves into a fractal.
   procedure Set_Fractal_Type
     (Self       : Godot.FastNoiseLite.FastNoiseLite;
      Type_Value : Godot.FastNoiseLite.FractalType);

   --  The method for combining octaves into a fractal.
   function Get_Fractal_Type (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.FractalType;

   --  The number of noise layers that are sampled to get the final value for fractal noise types.
   procedure Set_Fractal_Octaves (Self : Godot.FastNoiseLite.FastNoiseLite; Octave_Count : Integer);

   --  The number of noise layers that are sampled to get the final value for fractal noise types.
   function Get_Fractal_Octaves (Self : Godot.FastNoiseLite.FastNoiseLite) return Integer;

   --  Frequency multiplier between subsequent octaves. Increasing this value results in higher octaves producing
   --  noise with finer details and a rougher appearance.
   procedure Set_Fractal_Lacunarity (Self : Godot.FastNoiseLite.FastNoiseLite; Lacunarity : Float);

   --  Frequency multiplier between subsequent octaves. Increasing this value results in higher octaves producing
   --  noise with finer details and a rougher appearance.
   function Get_Fractal_Lacunarity (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   --  Determines the strength of each subsequent layer of noise in fractal noise.
   --  A low value places more emphasis on the lower frequency base layers, while a high value puts more emphasis
   --  on the higher frequency layers.
   procedure Set_Fractal_Gain (Self : Godot.FastNoiseLite.FastNoiseLite; Gain : Float);

   --  Determines the strength of each subsequent layer of noise in fractal noise.
   --  A low value places more emphasis on the lower frequency base layers, while a high value puts more emphasis
   --  on the higher frequency layers.
   function Get_Fractal_Gain (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   --  Higher weighting means higher octaves have less impact if lower octaves have a large impact.
   procedure Set_Fractal_Weighted_Strength (Self : Godot.FastNoiseLite.FastNoiseLite; Weighted_Strength : Float);

   --  Higher weighting means higher octaves have less impact if lower octaves have a large impact.
   function Get_Fractal_Weighted_Strength (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   --  Sets the strength of the fractal ping pong type.
   procedure Set_Fractal_Ping_Pong_Strength (Self : Godot.FastNoiseLite.FastNoiseLite; Ping_Pong_Strength : Float);

   --  Sets the strength of the fractal ping pong type.
   function Get_Fractal_Ping_Pong_Strength (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   --  Determines how the distance to the nearest/second-nearest point is computed.
   procedure Set_Cellular_Distance_Function
     (Self : Godot.FastNoiseLite.FastNoiseLite;
      Func : Godot.FastNoiseLite.CellularDistanceFunction);

   --  Determines how the distance to the nearest/second-nearest point is computed.
   function Get_Cellular_Distance_Function
     (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.CellularDistanceFunction;

   --  Maximum distance a point can move off of its grid position. Set to 0 for an even grid.
   procedure Set_Cellular_Jitter (Self : Godot.FastNoiseLite.FastNoiseLite; Jitter : Float);

   --  Maximum distance a point can move off of its grid position. Set to 0 for an even grid.
   function Get_Cellular_Jitter (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   --  Return type from cellular noise calculations.
   procedure Set_Cellular_Return_Type
     (Self : Godot.FastNoiseLite.FastNoiseLite;
      Ret  : Godot.FastNoiseLite.CellularReturnType);

   --  Return type from cellular noise calculations.
   function Get_Cellular_Return_Type
     (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.CellularReturnType;

   --  If enabled, another FastNoiseLite instance is used to warp the space, resulting in a distortion of the
   --  noise.
   procedure Set_Domain_Warp_Enabled (Self : Godot.FastNoiseLite.FastNoiseLite; Domain_Warp_Enabled : Boolean);

   --  If enabled, another FastNoiseLite instance is used to warp the space, resulting in a distortion of the
   --  noise.
   function Is_Domain_Warp_Enabled (Self : Godot.FastNoiseLite.FastNoiseLite) return Boolean;

   --  The warp algorithm.
   procedure Set_Domain_Warp_Type
     (Self             : Godot.FastNoiseLite.FastNoiseLite;
      Domain_Warp_Type : Godot.FastNoiseLite.DomainWarpType);

   --  The warp algorithm.
   function Get_Domain_Warp_Type (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.DomainWarpType;

   --  Sets the maximum warp distance from the origin.
   procedure Set_Domain_Warp_Amplitude (Self : Godot.FastNoiseLite.FastNoiseLite; Domain_Warp_Amplitude : Float);

   --  Sets the maximum warp distance from the origin.
   function Get_Domain_Warp_Amplitude (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   --  Frequency of the noise which warps the space. Low frequency results in smooth noise while high frequency
   --  results in rougher, more granular noise.
   procedure Set_Domain_Warp_Frequency (Self : Godot.FastNoiseLite.FastNoiseLite; Domain_Warp_Frequency : Float);

   --  Frequency of the noise which warps the space. Low frequency results in smooth noise while high frequency
   --  results in rougher, more granular noise.
   function Get_Domain_Warp_Frequency (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   --  The method for combining octaves into a fractal which is used to warp the space.
   procedure Set_Domain_Warp_Fractal_Type
     (Self                     : Godot.FastNoiseLite.FastNoiseLite;
      Domain_Warp_Fractal_Type : Godot.FastNoiseLite.DomainWarpFractalType);

   --  The method for combining octaves into a fractal which is used to warp the space.
   function Get_Domain_Warp_Fractal_Type
     (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.DomainWarpFractalType;

   --  The number of noise layers that are sampled to get the final value for the fractal noise which warps the
   --  space.
   procedure Set_Domain_Warp_Fractal_Octaves
     (Self                     : Godot.FastNoiseLite.FastNoiseLite;
      Domain_Warp_Octave_Count : Integer);

   --  The number of noise layers that are sampled to get the final value for the fractal noise which warps the
   --  space.
   function Get_Domain_Warp_Fractal_Octaves (Self : Godot.FastNoiseLite.FastNoiseLite) return Integer;

   --  The change in frequency between octaves, also known as "lacunarity", of the fractal noise which warps the
   --  space. Increasing this value results in higher octaves, producing noise with finer details and a rougher
   --  appearance.
   procedure Set_Domain_Warp_Fractal_Lacunarity
     (Self                   : Godot.FastNoiseLite.FastNoiseLite;
      Domain_Warp_Lacunarity : Float);

   --  The change in frequency between octaves, also known as "lacunarity", of the fractal noise which warps the
   --  space. Increasing this value results in higher octaves, producing noise with finer details and a rougher
   --  appearance.
   function Get_Domain_Warp_Fractal_Lacunarity (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   --  Determines the strength of each subsequent layer of the noise which is used to warp the space.
   --  A low value places more emphasis on the lower frequency base layers, while a high value puts more emphasis
   --  on the higher frequency layers.
   procedure Set_Domain_Warp_Fractal_Gain (Self : Godot.FastNoiseLite.FastNoiseLite; Domain_Warp_Gain : Float);

   --  Determines the strength of each subsequent layer of the noise which is used to warp the space.
   --  A low value places more emphasis on the lower frequency base layers, while a high value puts more emphasis
   --  on the higher frequency layers.
   function Get_Domain_Warp_Fractal_Gain (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   --  Make Extended, an Ada type derived from FastNoiseLite, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.FastNoiseLite.FastNoiseLite with private;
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
        (Extended, Name, "FastNoiseLite", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.FastNoiseLite;
