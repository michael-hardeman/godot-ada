--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
with Interfaces;

package Godot.StreamPeer is

   type StreamPeer is new Godot.RefCounted.RefCounted with null record;

   function Put_Data
     (Self : Godot.StreamPeer.StreamPeer;
      Data : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   function Put_Partial_Data (Self : Godot.StreamPeer.StreamPeer; Data : Godot.PackedByteArray) return Godot.GArray;

   function Get_Data (Self : Godot.StreamPeer.StreamPeer; Bytes : Integer) return Godot.GArray;

   function Get_Partial_Data (Self : Godot.StreamPeer.StreamPeer; Bytes : Integer) return Godot.GArray;

   function Get_Available_Bytes (Self : Godot.StreamPeer.StreamPeer) return Integer;

   procedure Set_Big_Endian (Self : Godot.StreamPeer.StreamPeer; Enable : Boolean);

   function Is_Big_Endian_Enabled (Self : Godot.StreamPeer.StreamPeer) return Boolean;

   procedure Put_8 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Integer_8);

   procedure Put_U_8 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Unsigned_8);

   procedure Put_16 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Integer_16);

   procedure Put_U_16 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Unsigned_16);

   procedure Put_32 (Self : Godot.StreamPeer.StreamPeer; Value : Integer);

   procedure Put_U_32 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Unsigned_32);

   procedure Put_64 (Self : Godot.StreamPeer.StreamPeer; Value : Long_Long_Integer);

   procedure Put_U_64 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Unsigned_64);

   procedure Put_Half (Self : Godot.StreamPeer.StreamPeer; Value : Float);

   procedure Put_Float (Self : Godot.StreamPeer.StreamPeer; Value : Float);

   procedure Put_Double (Self : Godot.StreamPeer.StreamPeer; Value : Long_Float);

   procedure Put_String (Self : Godot.StreamPeer.StreamPeer; Value : Godot.GString);

   procedure Put_Utf_8_String (Self : Godot.StreamPeer.StreamPeer; Value : Godot.GString);

   procedure Put_Var
     (Self         : Godot.StreamPeer.StreamPeer;
      Value        : Godot.Variant;
      Full_Objects : Boolean := False);

   function Get_8 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Integer_8;

   function Get_U_8 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Unsigned_8;

   function Get_16 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Integer_16;

   function Get_U_16 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Unsigned_16;

   function Get_32 (Self : Godot.StreamPeer.StreamPeer) return Integer;

   function Get_U_32 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Unsigned_32;

   function Get_64 (Self : Godot.StreamPeer.StreamPeer) return Long_Long_Integer;

   function Get_U_64 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Unsigned_64;

   function Get_Half (Self : Godot.StreamPeer.StreamPeer) return Float;

   function Get_Float (Self : Godot.StreamPeer.StreamPeer) return Float;

   function Get_Double (Self : Godot.StreamPeer.StreamPeer) return Long_Float;

   function Get_String (Self : Godot.StreamPeer.StreamPeer; Bytes : Integer := -1) return Godot.GString;

   function Get_Utf_8_String (Self : Godot.StreamPeer.StreamPeer; Bytes : Integer := -1) return Godot.GString;

   function Get_Var (Self : Godot.StreamPeer.StreamPeer; Allow_Objects : Boolean := False) return Godot.Variant;

   --  Make Extended, an Ada type derived from StreamPeer, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StreamPeer.StreamPeer with private;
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

end Godot.StreamPeer;
