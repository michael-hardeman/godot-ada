--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
with Interfaces;
limited with Godot.FileAccess;

package Godot.ZIPPacker is

   type ZIPPacker is new Godot.RefCounted.RefCounted with null record;

   type ZipAppend is
     (APPEND_CREATE,
      APPEND_CREATEAFTER,
      APPEND_ADDINZIP);
   for ZipAppend use
     (APPEND_CREATE => 0,
      APPEND_CREATEAFTER => 1,
      APPEND_ADDINZIP => 2);
   for ZipAppend'Size use 64;

   type CompressionLevel is
     (COMPRESSION_DEFAULT,
      COMPRESSION_NONE,
      COMPRESSION_FAST,
      COMPRESSION_BEST);
   for CompressionLevel use
     (COMPRESSION_DEFAULT => -1,
      COMPRESSION_NONE => 0,
      COMPRESSION_FAST => 1,
      COMPRESSION_BEST => 9);
   for CompressionLevel'Size use 64;

   --  A new ZIPPacker, like ZIPPacker.new () in GDScript.
   function Create return ZIPPacker'Class;

   function Open
     (Self   : Godot.ZIPPacker.ZIPPacker;
      Path   : Godot.GString;
      Append : Godot.ZIPPacker.ZipAppend := Godot.ZIPPacker.APPEND_CREATE) return Godot.Global_Scope.Error;

   procedure Set_Compression_Level (Self : Godot.ZIPPacker.ZIPPacker; Compression_Level : Integer);

   function Get_Compression_Level (Self : Godot.ZIPPacker.ZIPPacker) return Integer;

   function Add_Directory
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Permissions   : Godot.FileAccess.UnixPermissionFlags;
      Modified_Time : Interfaces.Unsigned_64 := 0) return Godot.Global_Scope.Error;

   function Start_File
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Permissions   : Godot.FileAccess.UnixPermissionFlags;
      Modified_Time : Interfaces.Unsigned_64 := 0) return Godot.Global_Scope.Error;

   function Write_File
     (Self : Godot.ZIPPacker.ZIPPacker;
      Data : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   function Close_File (Self : Godot.ZIPPacker.ZIPPacker) return Godot.Global_Scope.Error;

   function Close (Self : Godot.ZIPPacker.ZIPPacker) return Godot.Global_Scope.Error;

   --  Make Extended, an Ada type derived from ZIPPacker, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ZIPPacker.ZIPPacker with private;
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

end Godot.ZIPPacker;
