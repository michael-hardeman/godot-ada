--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.RandomNumberGenerator is

   --  Provides methods for generating pseudo-random numbers.
   --
   --  RandomNumberGenerator is a class for generating pseudo-random numbers. It currently uses PCG32
   --  (https://www.pcg-random.org/).
   --  Note: The underlying algorithm is an implementation detail and should not be depended upon.
   --  To generate a random float number (within a given range) based on a time-dependent seed:
   --
   --    var rng = RandomNumberGenerator.new()
   --    func _ready():
   --        var my_random_number = rng.randf_range(-10.0, 10.0)
   type RandomNumberGenerator is new Godot.RefCounted.RefCounted with null record;

   --  A new RandomNumberGenerator, like RandomNumberGenerator.new () in GDScript.
   function Create return RandomNumberGenerator'Class;

   --  Initializes the random number generator state based on the given seed value. A given seed will give a
   --  reproducible sequence of pseudo-random numbers.
   --  Note: The RNG does not have an avalanche effect, and can output similar random streams given similar
   --  seeds. Consider using a hash function to improve your seed quality if they're sourced externally.
   --  Note: The default value of this property is pseudo-random, and changes when calling Randomize. The 0 value
   --  documented here is a placeholder, and not the actual default seed.
   --  Note: Setting this property produces a side effect of changing the internal state, so make sure to
   --  initialize the seed before modifying the state:
   --
   --    var rng = RandomNumberGenerator.new()
   --    rng.seed = hash("Godot")
   --    rng.state = 100 # Restore to some previously saved state.
   procedure Set_Seed (Self : Godot.RandomNumberGenerator.RandomNumberGenerator; Seed : Interfaces.Unsigned_64);

   --  Initializes the random number generator state based on the given seed value. A given seed will give a
   --  reproducible sequence of pseudo-random numbers.
   --  Note: The RNG does not have an avalanche effect, and can output similar random streams given similar
   --  seeds. Consider using a hash function to improve your seed quality if they're sourced externally.
   --  Note: The default value of this property is pseudo-random, and changes when calling Randomize. The 0 value
   --  documented here is a placeholder, and not the actual default seed.
   --  Note: Setting this property produces a side effect of changing the internal state, so make sure to
   --  initialize the seed before modifying the state:
   --
   --    var rng = RandomNumberGenerator.new()
   --    rng.seed = hash("Godot")
   --    rng.state = 100 # Restore to some previously saved state.
   function Get_Seed (Self : Godot.RandomNumberGenerator.RandomNumberGenerator) return Interfaces.Unsigned_64;

   --  The current state of the random number generator. Save and restore this property to restore the generator
   --  to a previous state:
   --
   --    var rng = RandomNumberGenerator.new()
   --    print(rng.randf())
   --    var saved_state = rng.state # Store current state.
   --    print(rng.randf()) # Advance internal state.
   --    rng.state = saved_state # Restore the state.
   --    print(rng.randf()) # Prints the same value as previously.
   --
   --  Note: Do not set state to arbitrary values, since the random number generator requires the state to have
   --  certain qualities to behave properly. It should only be set to values that came from the state property
   --  itself. To initialize the random number generator with arbitrary input, use seed instead.
   --  Note: The default value of this property is pseudo-random, and changes when calling Randomize. The 0 value
   --  documented here is a placeholder, and not the actual default state.
   procedure Set_State (Self : Godot.RandomNumberGenerator.RandomNumberGenerator; State : Interfaces.Unsigned_64);

   --  The current state of the random number generator. Save and restore this property to restore the generator
   --  to a previous state:
   --
   --    var rng = RandomNumberGenerator.new()
   --    print(rng.randf())
   --    var saved_state = rng.state # Store current state.
   --    print(rng.randf()) # Advance internal state.
   --    rng.state = saved_state # Restore the state.
   --    print(rng.randf()) # Prints the same value as previously.
   --
   --  Note: Do not set state to arbitrary values, since the random number generator requires the state to have
   --  certain qualities to behave properly. It should only be set to values that came from the state property
   --  itself. To initialize the random number generator with arbitrary input, use seed instead.
   --  Note: The default value of this property is pseudo-random, and changes when calling Randomize. The 0 value
   --  documented here is a placeholder, and not the actual default state.
   function Get_State (Self : Godot.RandomNumberGenerator.RandomNumberGenerator) return Interfaces.Unsigned_64;

   --  Returns a pseudo-random 32-bit unsigned integer between 0 and 4294967295 (inclusive).
   function Randi (Self : Godot.RandomNumberGenerator.RandomNumberGenerator) return Interfaces.Unsigned_32;

   --  Returns a pseudo-random float between 0.0 and 1.0 (inclusive).
   function Randf (Self : Godot.RandomNumberGenerator.RandomNumberGenerator) return Float;

   --  Returns a normally-distributed (https://en.wikipedia.org/wiki/Normal_distribution), pseudo-random
   --  floating-point number from the specified Mean and a standard Deviation. This is also known as a Gaussian
   --  distribution.
   --  Note: This method uses the Box-Muller transform
   --  (https://en.wikipedia.org/wiki/Box%E2%80%93Muller_transform) algorithm.
   function Randfn
     (Self      : Godot.RandomNumberGenerator.RandomNumberGenerator;
      Mean      : Float := 0.0;
      Deviation : Float := 1.0) return Float;

   --  Returns a pseudo-random float between From and To (inclusive).
   function Randf_Range
     (Self : Godot.RandomNumberGenerator.RandomNumberGenerator;
      From : Float;
      To   : Float) return Float;

   --  Returns a pseudo-random 32-bit signed integer between From and To (inclusive).
   function Randi_Range
     (Self : Godot.RandomNumberGenerator.RandomNumberGenerator;
      From : Integer;
      To   : Integer) return Integer;

   --  Returns a random integer between 0 and the size of the array that is passed as a parameter. Each value in
   --  the array should be a non-negative floating-point number that represents the relative likelihood that it
   --  will be returned as an index. A higher value means the value is more likely to be returned as an index,
   --  while a value of 0 means it will never be returned as an index.
   --  For example, if [code skip-lint][0.5, 1, 1, 2][/code] is passed as a parameter, then the method is twice
   --  as likely to return 3 (the index of the value 2) and twice as unlikely to return 0 (the index of the value
   --  0.5) compared to the indices 1 and 2.
   --  Prints an error and returns -1 if the array is empty or contains any negative values.
   --
   --    var rng = RandomNumberGenerator.new()
   --
   --    var my_array = ["one", "two", "three", "four"]
   --    var weights = PackedFloat32Array([0.5, 1, 1, 2])
   --
   --    # Prints one of the four elements in `my_array`.
   --    # It is more likely to print "four", and less likely to print "one".
   --    print(my_array[rng.rand_weighted(weights)])
   function Rand_Weighted
     (Self    : Godot.RandomNumberGenerator.RandomNumberGenerator;
      Weights : Godot.PackedFloat32Array) return Long_Long_Integer;

   --  Sets up a time-based seed for this RandomNumberGenerator instance. Unlike the [@GlobalScope] random number
   --  generation functions, different RandomNumberGenerator instances can use different seeds.
   procedure Randomize (Self : Godot.RandomNumberGenerator.RandomNumberGenerator);

   --  Make Extended, an Ada type derived from RandomNumberGenerator, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RandomNumberGenerator.RandomNumberGenerator with private;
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
        (Extended, Name, "RandomNumberGenerator", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.RandomNumberGenerator;
