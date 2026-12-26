--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;

package Godot.RandomNumberGenerator is

   type RandomNumberGenerator is new Godot.RefCounted.RefCounted with null record;

   --  A new RandomNumberGenerator, like RandomNumberGenerator.new () in GDScript.
   function Create return RandomNumberGenerator'Class;

   procedure Set_Seed (Self : Godot.RandomNumberGenerator.RandomNumberGenerator; Seed : Interfaces.Unsigned_64);

   function Get_Seed (Self : Godot.RandomNumberGenerator.RandomNumberGenerator) return Interfaces.Unsigned_64;

   procedure Set_State (Self : Godot.RandomNumberGenerator.RandomNumberGenerator; State : Interfaces.Unsigned_64);

   function Get_State (Self : Godot.RandomNumberGenerator.RandomNumberGenerator) return Interfaces.Unsigned_64;

   function Randi (Self : Godot.RandomNumberGenerator.RandomNumberGenerator) return Interfaces.Unsigned_32;

   function Randf (Self : Godot.RandomNumberGenerator.RandomNumberGenerator) return Float;

   function Randfn
     (Self      : Godot.RandomNumberGenerator.RandomNumberGenerator;
      Mean      : Float := 0.0;
      Deviation : Float := 1.0) return Float;

   function Randf_Range
     (Self : Godot.RandomNumberGenerator.RandomNumberGenerator;
      From : Float;
      To   : Float) return Float;

   function Randi_Range
     (Self : Godot.RandomNumberGenerator.RandomNumberGenerator;
      From : Integer;
      To   : Integer) return Integer;

   function Rand_Weighted
     (Self    : Godot.RandomNumberGenerator.RandomNumberGenerator;
      Weights : Godot.PackedFloat32Array) return Long_Long_Integer;

   procedure Randomize (Self : Godot.RandomNumberGenerator.RandomNumberGenerator);

   --  Make Extended, an Ada type derived from RandomNumberGenerator, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RandomNumberGenerator.RandomNumberGenerator with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.RandomNumberGenerator;
