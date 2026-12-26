--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;

package Godot.AESContext is

   type AESContext is new Godot.RefCounted.RefCounted with null record;

   type Mode is
     (MODE_ECB_ENCRYPT,
      MODE_ECB_DECRYPT,
      MODE_CBC_ENCRYPT,
      MODE_CBC_DECRYPT,
      MODE_MAX);
   for Mode use
     (MODE_ECB_ENCRYPT => 0,
      MODE_ECB_DECRYPT => 1,
      MODE_CBC_ENCRYPT => 2,
      MODE_CBC_DECRYPT => 3,
      MODE_MAX => 4);
   for Mode'Size use 64;

   --  A new AESContext, like AESContext.new () in GDScript.
   function Create return AESContext'Class;

   function Start
     (Self       : Godot.AESContext.AESContext;
      Mode_Value : Godot.AESContext.Mode;
      Key        : Godot.PackedByteArray;
      Iv         : Godot.PackedByteArray := Godot.Empty) return Godot.Global_Scope.Error;

   function Update (Self : Godot.AESContext.AESContext; Src : Godot.PackedByteArray) return Godot.PackedByteArray;

   function Get_Iv_State (Self : Godot.AESContext.AESContext) return Godot.PackedByteArray;

   procedure Finish (Self : Godot.AESContext.AESContext);

   --  Make Extended, an Ada type derived from AESContext, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AESContext.AESContext with private;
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

end Godot.AESContext;
