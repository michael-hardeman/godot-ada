--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Noise;
with Godot.Signals;

package Godot.FastNoiseLite is

   type FastNoiseLite is new Godot.Noise.Noise with null record;

   type NoiseType is
     (TYPE_SIMPLEX,
      TYPE_SIMPLEX_SMOOTH,
      TYPE_CELLULAR,
      TYPE_PERLIN,
      TYPE_VALUE_CUBIC,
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
     (FRACTAL_NONE,
      FRACTAL_FBM,
      FRACTAL_RIDGED,
      FRACTAL_PING_PONG);
   for FractalType use
     (FRACTAL_NONE => 0,
      FRACTAL_FBM => 1,
      FRACTAL_RIDGED => 2,
      FRACTAL_PING_PONG => 3);
   for FractalType'Size use 64;

   type CellularDistanceFunction is
     (DISTANCE_EUCLIDEAN,
      DISTANCE_EUCLIDEAN_SQUARED,
      DISTANCE_MANHATTAN,
      DISTANCE_HYBRID);
   for CellularDistanceFunction use
     (DISTANCE_EUCLIDEAN => 0,
      DISTANCE_EUCLIDEAN_SQUARED => 1,
      DISTANCE_MANHATTAN => 2,
      DISTANCE_HYBRID => 3);
   for CellularDistanceFunction'Size use 64;

   type CellularReturnType is
     (RETURN_CELL_VALUE,
      RETURN_DISTANCE,
      RETURN_DISTANCE2,
      RETURN_DISTANCE2_ADD,
      RETURN_DISTANCE2_SUB,
      RETURN_DISTANCE2_MUL,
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
     (DOMAIN_WARP_SIMPLEX,
      DOMAIN_WARP_SIMPLEX_REDUCED,
      DOMAIN_WARP_BASIC_GRID);
   for DomainWarpType use
     (DOMAIN_WARP_SIMPLEX => 0,
      DOMAIN_WARP_SIMPLEX_REDUCED => 1,
      DOMAIN_WARP_BASIC_GRID => 2);
   for DomainWarpType'Size use 64;

   type DomainWarpFractalType is
     (DOMAIN_WARP_FRACTAL_NONE,
      DOMAIN_WARP_FRACTAL_PROGRESSIVE,
      DOMAIN_WARP_FRACTAL_INDEPENDENT);
   for DomainWarpFractalType use
     (DOMAIN_WARP_FRACTAL_NONE => 0,
      DOMAIN_WARP_FRACTAL_PROGRESSIVE => 1,
      DOMAIN_WARP_FRACTAL_INDEPENDENT => 2);
   for DomainWarpFractalType'Size use 64;

   --  A new FastNoiseLite, like FastNoiseLite.new () in GDScript.
   function Create return FastNoiseLite'Class;

   procedure Set_Noise_Type (Self : Godot.FastNoiseLite.FastNoiseLite; Type_Value : Godot.FastNoiseLite.NoiseType);

   function Get_Noise_Type (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.NoiseType;

   procedure Set_Seed (Self : Godot.FastNoiseLite.FastNoiseLite; Seed : Integer);

   function Get_Seed (Self : Godot.FastNoiseLite.FastNoiseLite) return Integer;

   procedure Set_Frequency (Self : Godot.FastNoiseLite.FastNoiseLite; Freq : Float);

   function Get_Frequency (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   procedure Set_Offset (Self : Godot.FastNoiseLite.FastNoiseLite; Offset : Godot.Vector3);

   function Get_Offset (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.Vector3;

   procedure Set_Fractal_Type
     (Self       : Godot.FastNoiseLite.FastNoiseLite;
      Type_Value : Godot.FastNoiseLite.FractalType);

   function Get_Fractal_Type (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.FractalType;

   procedure Set_Fractal_Octaves (Self : Godot.FastNoiseLite.FastNoiseLite; Octave_Count : Integer);

   function Get_Fractal_Octaves (Self : Godot.FastNoiseLite.FastNoiseLite) return Integer;

   procedure Set_Fractal_Lacunarity (Self : Godot.FastNoiseLite.FastNoiseLite; Lacunarity : Float);

   function Get_Fractal_Lacunarity (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   procedure Set_Fractal_Gain (Self : Godot.FastNoiseLite.FastNoiseLite; Gain : Float);

   function Get_Fractal_Gain (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   procedure Set_Fractal_Weighted_Strength (Self : Godot.FastNoiseLite.FastNoiseLite; Weighted_Strength : Float);

   function Get_Fractal_Weighted_Strength (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   procedure Set_Fractal_Ping_Pong_Strength (Self : Godot.FastNoiseLite.FastNoiseLite; Ping_Pong_Strength : Float);

   function Get_Fractal_Ping_Pong_Strength (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   procedure Set_Cellular_Distance_Function
     (Self : Godot.FastNoiseLite.FastNoiseLite;
      Func : Godot.FastNoiseLite.CellularDistanceFunction);

   function Get_Cellular_Distance_Function
     (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.CellularDistanceFunction;

   procedure Set_Cellular_Jitter (Self : Godot.FastNoiseLite.FastNoiseLite; Jitter : Float);

   function Get_Cellular_Jitter (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   procedure Set_Cellular_Return_Type
     (Self : Godot.FastNoiseLite.FastNoiseLite;
      Ret  : Godot.FastNoiseLite.CellularReturnType);

   function Get_Cellular_Return_Type
     (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.CellularReturnType;

   procedure Set_Domain_Warp_Enabled (Self : Godot.FastNoiseLite.FastNoiseLite; Domain_Warp_Enabled : Boolean);

   function Is_Domain_Warp_Enabled (Self : Godot.FastNoiseLite.FastNoiseLite) return Boolean;

   procedure Set_Domain_Warp_Type
     (Self             : Godot.FastNoiseLite.FastNoiseLite;
      Domain_Warp_Type : Godot.FastNoiseLite.DomainWarpType);

   function Get_Domain_Warp_Type (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.DomainWarpType;

   procedure Set_Domain_Warp_Amplitude (Self : Godot.FastNoiseLite.FastNoiseLite; Domain_Warp_Amplitude : Float);

   function Get_Domain_Warp_Amplitude (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   procedure Set_Domain_Warp_Frequency (Self : Godot.FastNoiseLite.FastNoiseLite; Domain_Warp_Frequency : Float);

   function Get_Domain_Warp_Frequency (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   procedure Set_Domain_Warp_Fractal_Type
     (Self                     : Godot.FastNoiseLite.FastNoiseLite;
      Domain_Warp_Fractal_Type : Godot.FastNoiseLite.DomainWarpFractalType);

   function Get_Domain_Warp_Fractal_Type
     (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.DomainWarpFractalType;

   procedure Set_Domain_Warp_Fractal_Octaves
     (Self                     : Godot.FastNoiseLite.FastNoiseLite;
      Domain_Warp_Octave_Count : Integer);

   function Get_Domain_Warp_Fractal_Octaves (Self : Godot.FastNoiseLite.FastNoiseLite) return Integer;

   procedure Set_Domain_Warp_Fractal_Lacunarity
     (Self                   : Godot.FastNoiseLite.FastNoiseLite;
      Domain_Warp_Lacunarity : Float);

   function Get_Domain_Warp_Fractal_Lacunarity (Self : Godot.FastNoiseLite.FastNoiseLite) return Float;

   procedure Set_Domain_Warp_Fractal_Gain (Self : Godot.FastNoiseLite.FastNoiseLite; Domain_Warp_Gain : Float);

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
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "FastNoiseLite", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.FastNoiseLite;
