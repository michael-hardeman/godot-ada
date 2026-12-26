--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
limited with Godot.HashingContext;

package Godot.HMACContext is

   type HMACContext is new Godot.RefCounted.RefCounted with null record;

   --  A new HMACContext, like HMACContext.new () in GDScript.
   function Create return HMACContext'Class;

   function Start
     (Self      : Godot.HMACContext.HMACContext;
      Hash_Type : Godot.HashingContext.HashType;
      Key       : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   function Update
     (Self : Godot.HMACContext.HMACContext;
      Data : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   function Finish (Self : Godot.HMACContext.HMACContext) return Godot.PackedByteArray;

   --  Make Extended, an Ada type derived from HMACContext, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.HMACContext.HMACContext with private;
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

end Godot.HMACContext;
