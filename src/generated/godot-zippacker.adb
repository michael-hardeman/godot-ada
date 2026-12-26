--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.FileAccess;
with Godot.Runtime;
with System;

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
      return ZIPPacker'Class (Runtime.Construct_Object ("ZIPPacker", ZIPPacker'Tag));
   end Create;

   Open_Bind : Runtime.Method_Cache;

   function Open
     (Self   : Godot.ZIPPacker.ZIPPacker;
      Path   : Godot.GString;
      Append : Godot.ZIPPacker.ZipAppend := Godot.ZIPPacker.APPEND_CREATE) return Godot.Global_Scope.Error is
      Append_Argument : aliased constant Interfaces.Integer_64 := Godot.ZIPPacker.ZipAppend'Enum_Rep (Append);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Open_Bind, "ZIPPacker", "open", 1936816515, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address, Append_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Open;

   procedure Open
     (Self   : Godot.ZIPPacker.ZIPPacker;
      Path   : Godot.GString;
      Append : Godot.ZIPPacker.ZipAppend := Godot.ZIPPacker.APPEND_CREATE) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Open (Self => Self, Path => Path, Append => Append);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ZIPPacker.open: " & Status_Of_Call'Image;
      end if;
   end Open;

   Set_Compression_Level_Bind : Runtime.Method_Cache;

   procedure Set_Compression_Level (Self : Godot.ZIPPacker.ZIPPacker; Compression_Level : Integer) is
      Compression_Level_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Compression_Level);
   begin
      Runtime.Call (Set_Compression_Level_Bind, "ZIPPacker", "set_compression_level", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Compression_Level_Argument'Address], System.Null_Address);
   end Set_Compression_Level;

   Get_Compression_Level_Bind : Runtime.Method_Cache;

   function Get_Compression_Level (Self : Godot.ZIPPacker.ZIPPacker) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Compression_Level_Bind, "ZIPPacker", "get_compression_level", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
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
      Runtime.Call (Add_Directory_Bind, "ZIPPacker", "add_directory", 934773537,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, Permissions_Argument'Address,
         Modified_Time_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Add_Directory;

   procedure Add_Directory
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Permissions   : Godot.FileAccess.UnixPermissionFlags;
      Modified_Time : Interfaces.Unsigned_64 := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Add_Directory (Self => Self, Path => Path,
        Permissions => Permissions, Modified_Time => Modified_Time);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ZIPPacker.add_directory: " & Status_Of_Call'Image;
      end if;
   end Add_Directory;

   function Add_Directory
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Modified_Time : Interfaces.Unsigned_64 := 0) return Godot.Global_Scope.Error is
      Permissions_Argument : aliased constant Interfaces.Integer_64 := 493;
      Modified_Time_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Modified_Time);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Directory_Bind, "ZIPPacker", "add_directory", 934773537,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, Permissions_Argument'Address,
         Modified_Time_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Add_Directory;

   procedure Add_Directory
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Modified_Time : Interfaces.Unsigned_64 := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Add_Directory (Self => Self, Path => Path,
        Modified_Time => Modified_Time);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ZIPPacker.add_directory: " & Status_Of_Call'Image;
      end if;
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
      Runtime.Call (Start_File_Bind, "ZIPPacker", "start_file", 4260848715, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address, Permissions_Argument'Address, Modified_Time_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Start_File;

   procedure Start_File
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Permissions   : Godot.FileAccess.UnixPermissionFlags;
      Modified_Time : Interfaces.Unsigned_64 := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Start_File (Self => Self, Path => Path,
        Permissions => Permissions, Modified_Time => Modified_Time);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ZIPPacker.start_file: " & Status_Of_Call'Image;
      end if;
   end Start_File;

   function Start_File
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Modified_Time : Interfaces.Unsigned_64 := 0) return Godot.Global_Scope.Error is
      Permissions_Argument : aliased constant Interfaces.Integer_64 := 420;
      Modified_Time_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Modified_Time);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Start_File_Bind, "ZIPPacker", "start_file", 4260848715, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address, Permissions_Argument'Address, Modified_Time_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Start_File;

   procedure Start_File
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Modified_Time : Interfaces.Unsigned_64 := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Start_File (Self => Self, Path => Path,
        Modified_Time => Modified_Time);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ZIPPacker.start_file: " & Status_Of_Call'Image;
      end if;
   end Start_File;

   Write_File_Bind : Runtime.Method_Cache;

   function Write_File
     (Self : Godot.ZIPPacker.ZIPPacker;
      Data : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Write_File_Bind, "ZIPPacker", "write_file", 680677267, Runtime.Not_Null (Godot.Handle (Self)),
         [Data.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Write_File;

   procedure Write_File (Self : Godot.ZIPPacker.ZIPPacker; Data : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Write_File (Self => Self, Data => Data);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ZIPPacker.write_file: " & Status_Of_Call'Image;
      end if;
   end Write_File;

   Close_File_Bind : Runtime.Method_Cache;

   function Close_File (Self : Godot.ZIPPacker.ZIPPacker) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Close_File_Bind, "ZIPPacker", "close_file", 166280745, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Close_File;

   procedure Close_File (Self : Godot.ZIPPacker.ZIPPacker) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Close_File (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ZIPPacker.close_file: " & Status_Of_Call'Image;
      end if;
   end Close_File;

   Close_Bind : Runtime.Method_Cache;

   function Close (Self : Godot.ZIPPacker.ZIPPacker) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Close_Bind, "ZIPPacker", "close", 166280745, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Close;

   procedure Close (Self : Godot.ZIPPacker.ZIPPacker) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Close (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ZIPPacker.close: " & Status_Of_Call'Image;
      end if;
   end Close;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ZIPPacker", Godot.ZIPPacker.ZIPPacker'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.ZIPPacker;
