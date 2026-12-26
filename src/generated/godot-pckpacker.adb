--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.PCKPacker is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PCKPacker.PCKPacker do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PCKPacker'Class is
   begin
      return PCKPacker'Class (Runtime.Construct_Object ("PCKPacker", PCKPacker'Tag));
   end Create;

   Pck_Start_Bind : Runtime.Method_Cache;

   function Pck_Start
     (Self              : Godot.PCKPacker.PCKPacker;
      Pck_Path          : Godot.GString;
      Alignment         : Integer := 32;
      Key               : Godot.GString := "0000000000000000000000000000000000000000000000000000000000000000";
      Encrypt_Directory : Boolean := False) return Godot.Global_Scope.Error is
      Alignment_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Alignment);
      Encrypt_Directory_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Encrypt_Directory);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Pck_Start_Bind, "PCKPacker", "pck_start", 508410629, Runtime.Not_Null (Godot.Handle (Self)),
         [Pck_Path.Value.Native'Address, Alignment_Argument'Address, Key.Value.Native'Address,
         Encrypt_Directory_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Pck_Start;

   procedure Pck_Start
     (Self              : Godot.PCKPacker.PCKPacker;
      Pck_Path          : Godot.GString;
      Alignment         : Integer := 32;
      Key               : Godot.GString := "0000000000000000000000000000000000000000000000000000000000000000";
      Encrypt_Directory : Boolean := False) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Pck_Start (Self => Self, Pck_Path => Pck_Path,
        Alignment => Alignment, Key => Key, Encrypt_Directory => Encrypt_Directory);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "PCKPacker.pck_start: " & Status_Of_Call'Image;
      end if;
   end Pck_Start;

   Add_File_Bind : Runtime.Method_Cache;

   function Add_File
     (Self        : Godot.PCKPacker.PCKPacker;
      Target_Path : Godot.GString;
      Source_Path : Godot.GString;
      Encrypt     : Boolean := False) return Godot.Global_Scope.Error is
      Encrypt_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Encrypt);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_File_Bind, "PCKPacker", "add_file", 2215643711, Runtime.Not_Null (Godot.Handle (Self)),
         [Target_Path.Value.Native'Address, Source_Path.Value.Native'Address, Encrypt_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Add_File;

   procedure Add_File
     (Self        : Godot.PCKPacker.PCKPacker;
      Target_Path : Godot.GString;
      Source_Path : Godot.GString;
      Encrypt     : Boolean := False) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Add_File (Self => Self, Target_Path => Target_Path,
        Source_Path => Source_Path, Encrypt => Encrypt);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "PCKPacker.add_file: " & Status_Of_Call'Image;
      end if;
   end Add_File;

   Add_File_From_Buffer_Bind : Runtime.Method_Cache;

   function Add_File_From_Buffer
     (Self        : Godot.PCKPacker.PCKPacker;
      Target_Path : Godot.GString;
      Data        : Godot.PackedByteArray;
      Encrypt     : Boolean := False) return Godot.Global_Scope.Error is
      Encrypt_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Encrypt);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_File_From_Buffer_Bind, "PCKPacker", "add_file_from_buffer", 1131482346,
         Runtime.Not_Null (Godot.Handle (Self)), [Target_Path.Value.Native'Address, Data.Value.Native'Address,
         Encrypt_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Add_File_From_Buffer;

   procedure Add_File_From_Buffer
     (Self        : Godot.PCKPacker.PCKPacker;
      Target_Path : Godot.GString;
      Data        : Godot.PackedByteArray;
      Encrypt     : Boolean := False) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Add_File_From_Buffer (Self => Self,
        Target_Path => Target_Path, Data => Data, Encrypt => Encrypt);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "PCKPacker.add_file_from_buffer: " & Status_Of_Call'Image;
      end if;
   end Add_File_From_Buffer;

   Add_File_Removal_Bind : Runtime.Method_Cache;

   function Add_File_Removal
     (Self        : Godot.PCKPacker.PCKPacker;
      Target_Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_File_Removal_Bind, "PCKPacker", "add_file_removal", 166001499,
         Runtime.Not_Null (Godot.Handle (Self)), [Target_Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Add_File_Removal;

   procedure Add_File_Removal (Self : Godot.PCKPacker.PCKPacker; Target_Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Add_File_Removal (Self => Self, Target_Path => Target_Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "PCKPacker.add_file_removal: " & Status_Of_Call'Image;
      end if;
   end Add_File_Removal;

   Flush_Bind : Runtime.Method_Cache;

   function Flush (Self : Godot.PCKPacker.PCKPacker; Verbose : Boolean := False) return Godot.Global_Scope.Error is
      Verbose_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Verbose);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Flush_Bind, "PCKPacker", "flush", 1633102583, Runtime.Not_Null (Godot.Handle (Self)),
         [Verbose_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Flush;

   procedure Flush (Self : Godot.PCKPacker.PCKPacker; Verbose : Boolean := False) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Flush (Self => Self, Verbose => Verbose);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "PCKPacker.flush: " & Status_Of_Call'Image;
      end if;
   end Flush;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PCKPacker", Godot.PCKPacker.PCKPacker'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.PCKPacker;
