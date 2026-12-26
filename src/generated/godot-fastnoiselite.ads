--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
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

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.FastNoiseLite;
