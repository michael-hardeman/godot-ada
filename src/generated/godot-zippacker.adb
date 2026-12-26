--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.FileAccess;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ZIPPacker is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ZIPPacker.ZIPPacker do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ZIPPacker'Class is
   begin
      return ZIPPacker'Class (Runtime.Construct_Object ("ZIPPacker", ZIPPacker'Tag, Counted => True));
   end Create;

   Open_Bind : Runtime.Method_Cache;

   function Open
     (Self   : Godot.ZIPPacker.ZIPPacker;
      Path   : Godot.GString;
      Append : Godot.ZIPPacker.ZipAppend := Godot.ZIPPacker.APPEND_CREATE) return Godot.Global_Scope.Error is
      Append_Argument : aliased constant Interfaces.Integer_64 := Godot.ZIPPacker.ZipAppend'Enum_Rep (Append);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Open_Bind, "ZIPPacker", "open", 1936816515, Godot.Handle (Self), [Path.Value.Native'Address,
         Append_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Open;

   Set_Compression_Level_Bind : Runtime.Method_Cache;

   procedure Set_Compression_Level (Self : Godot.ZIPPacker.ZIPPacker; Compression_Level : Integer) is
      Compression_Level_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Compression_Level);
   begin
      Runtime.Call (Set_Compression_Level_Bind, "ZIPPacker", "set_compression_level", 1286410249, Godot.Handle (Self),
         [Compression_Level_Argument'Address], System.Null_Address);
   end Set_Compression_Level;

   Get_Compression_Level_Bind : Runtime.Method_Cache;

   function Get_Compression_Level (Self : Godot.ZIPPacker.ZIPPacker) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Compression_Level_Bind, "ZIPPacker", "get_compression_level", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Compression_Level;

   Add_Directory_Bind : Runtime.Method_Cache;

   function Add_Directory
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Permissions   : Godot.FileAccess.UnixPermissionFlags;
      Modified_Time : Interfaces.Unsigned_64 := 0) return Godot.Global_Scope.Error is
      Permissions_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Permissions));
      Modified_Time_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Modified_Time);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Directory_Bind, "ZIPPacker", "add_directory", 934773537, Godot.Handle (Self),
         [Path.Value.Native'Address, Permissions_Argument'Address, Modified_Time_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Add_Directory;

   Start_File_Bind : Runtime.Method_Cache;

   function Start_File
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Permissions   : Godot.FileAccess.UnixPermissionFlags;
      Modified_Time : Interfaces.Unsigned_64 := 0) return Godot.Global_Scope.Error is
      Permissions_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Permissions));
      Modified_Time_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Modified_Time);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Start_File_Bind, "ZIPPacker", "start_file", 4260848715, Godot.Handle (Self),
         [Path.Value.Native'Address, Permissions_Argument'Address, Modified_Time_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Start_File;

   Write_File_Bind : Runtime.Method_Cache;

   function Write_File
     (Self : Godot.ZIPPacker.ZIPPacker;
      Data : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Write_File_Bind, "ZIPPacker", "write_file", 680677267, Godot.Handle (Self),
         [Data.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Write_File;

   Close_File_Bind : Runtime.Method_Cache;

   function Close_File (Self : Godot.ZIPPacker.ZIPPacker) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Close_File_Bind, "ZIPPacker", "close_file", 166280745, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Close_File;

   Close_Bind : Runtime.Method_Cache;

   function Close (Self : Godot.ZIPPacker.ZIPPacker) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Close_Bind, "ZIPPacker", "close", 166280745, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Close;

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
         Class := Registry.New_Class (Name, "ZIPPacker", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ZIPPacker", Godot.ZIPPacker.ZIPPacker'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ZIPPacker;
