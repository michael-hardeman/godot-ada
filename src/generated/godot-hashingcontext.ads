--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;

package Godot.HashingContext is

   type HashingContext is new Godot.RefCounted.RefCounted with null record;

   type HashType is
     (HASH_MD5,
      HASH_SHA1,
      HASH_SHA256);
   for HashType use
     (HASH_MD5 => 0,
      HASH_SHA1 => 1,
      HASH_SHA256 => 2);
   for HashType'Size use 64;

   --  A new HashingContext, like HashingContext.new () in GDScript.
   function Create return HashingContext'Class;

   function Start
     (Self       : Godot.HashingContext.HashingContext;
      Type_Value : Godot.HashingContext.HashType) return Godot.Global_Scope.Error;

   function Update
     (Self  : Godot.HashingContext.HashingContext;
      Chunk : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   function Finish (Self : Godot.HashingContext.HashingContext) return Godot.PackedByteArray;

   --  Make Extended, an Ada type derived from HashingContext, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.HashingContext.HashingContext with private;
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

end Godot.HashingContext;
