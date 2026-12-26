--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

package Godot.Marshalls is

   type Marshalls is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return Marshalls;

   --  A new Marshalls, like Marshalls.new () in GDScript.
   function Create return Marshalls'Class;

   function Variant_To_Base_64
     (Self          : Godot.Marshalls.Marshalls;
      Variant_Value : Godot.Variant;
      Full_Objects  : Boolean := False) return Godot.GString;

   function Base_64_To_Variant
     (Self          : Godot.Marshalls.Marshalls;
      Base_64_Str   : Godot.GString;
      Allow_Objects : Boolean := False) return Godot.Variant;

   function Raw_To_Base_64
     (Self        : Godot.Marshalls.Marshalls;
      Array_Value : Godot.PackedByteArray) return Godot.GString;

   function Base_64_To_Raw
     (Self        : Godot.Marshalls.Marshalls;
      Base_64_Str : Godot.GString) return Godot.PackedByteArray;

   function Utf_8_To_Base_64 (Self : Godot.Marshalls.Marshalls; Utf_8_Str : Godot.GString) return Godot.GString;

   function Base_64_To_Utf_8 (Self : Godot.Marshalls.Marshalls; Base_64_Str : Godot.GString) return Godot.GString;

   --  Make Extended, an Ada type derived from Marshalls, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Marshalls.Marshalls with private;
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

end Godot.Marshalls;
