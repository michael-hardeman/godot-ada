--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      return PCKPacker'Class (Runtime.Construct_Object ("PCKPacker", PCKPacker'Tag, Counted => True));
   end Create;

   Pck_Start_Bind : Runtime.Method_Cache;

   function Pck_Start
     (Self              : Godot.PCKPacker.PCKPacker;
      Pck_Path          : Godot.GString;
      Alignment         : Integer := 32;
      Key               : Godot.GString := +"0000000000000000000000000000000000000000000000000000000000000000";
      Encrypt_Directory : Boolean := False) return Godot.Global_Scope.Error is
      Alignment_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Alignment);
      Encrypt_Directory_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Encrypt_Directory);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Pck_Start_Bind, "PCKPacker", "pck_start", 508410629, Godot.Handle (Self),
         [Pck_Path.Value.Native'Address, Alignment_Argument'Address, Key.Value.Native'Address,
         Encrypt_Directory_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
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
      Runtime.Call (Add_File_Bind, "PCKPacker", "add_file", 2215643711, Godot.Handle (Self),
         [Target_Path.Value.Native'Address, Source_Path.Value.Native'Address, Encrypt_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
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
      Runtime.Call (Add_File_From_Buffer_Bind, "PCKPacker", "add_file_from_buffer", 1131482346, Godot.Handle (Self),
         [Target_Path.Value.Native'Address, Data.Value.Native'Address, Encrypt_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Add_File_From_Buffer;

   Add_File_Removal_Bind : Runtime.Method_Cache;

   function Add_File_Removal
     (Self        : Godot.PCKPacker.PCKPacker;
      Target_Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_File_Removal_Bind, "PCKPacker", "add_file_removal", 166001499, Godot.Handle (Self),
         [Target_Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Add_File_Removal;

   Flush_Bind : Runtime.Method_Cache;

   function Flush (Self : Godot.PCKPacker.PCKPacker; Verbose : Boolean := False) return Godot.Global_Scope.Error is
      Verbose_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Verbose);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Flush_Bind, "PCKPacker", "flush", 1633102583, Godot.Handle (Self), [Verbose_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Flush;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "PCKPacker", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PCKPacker", Godot.PCKPacker.PCKPacker'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PCKPacker;
