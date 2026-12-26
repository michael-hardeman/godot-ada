--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;

package Godot.PCKPacker is

   type PCKPacker is new Godot.RefCounted.RefCounted with null record;

   --  A new PCKPacker, like PCKPacker.new () in GDScript.
   function Create return PCKPacker'Class;

   function Pck_Start
     (Self              : Godot.PCKPacker.PCKPacker;
      Pck_Path          : Godot.GString;
      Alignment         : Integer := 32;
      Key               : Godot.GString := +"0000000000000000000000000000000000000000000000000000000000000000";
      Encrypt_Directory : Boolean := False) return Godot.Global_Scope.Error;

   function Add_File
     (Self        : Godot.PCKPacker.PCKPacker;
      Target_Path : Godot.GString;
      Source_Path : Godot.GString;
      Encrypt     : Boolean := False) return Godot.Global_Scope.Error;

   function Add_File_From_Buffer
     (Self        : Godot.PCKPacker.PCKPacker;
      Target_Path : Godot.GString;
      Data        : Godot.PackedByteArray;
      Encrypt     : Boolean := False) return Godot.Global_Scope.Error;

   function Add_File_Removal
     (Self        : Godot.PCKPacker.PCKPacker;
      Target_Path : Godot.GString) return Godot.Global_Scope.Error;

   function Flush (Self : Godot.PCKPacker.PCKPacker; Verbose : Boolean := False) return Godot.Global_Scope.Error;

   --  Make Extended, an Ada type derived from PCKPacker, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PCKPacker.PCKPacker with private;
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

end Godot.PCKPacker;
