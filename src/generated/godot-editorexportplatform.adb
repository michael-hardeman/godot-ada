--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorExportPreset;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.EditorExportPlatform is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorExportPlatform.EditorExportPlatform do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Get_Os_Name_Bind : Runtime.Method_Cache;

   function Get_Os_Name (Self : Godot.EditorExportPlatform.EditorExportPlatform) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Os_Name_Bind, "EditorExportPlatform", "get_os_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Os_Name;

   Create_Preset_Bind : Runtime.Method_Cache;

   function Create_Preset
     (Self : Godot.EditorExportPlatform.EditorExportPlatform)
     return Godot.EditorExportPreset.EditorExportPreset'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Preset_Bind, "EditorExportPlatform", "create_preset", 2572397818,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorExportPreset.EditorExportPreset'Class (Runtime.Wrap (Result,
         Godot.EditorExportPreset.EditorExportPreset'Tag, Owned => True));
   end Create_Preset;

   Find_Export_Template_Bind : Runtime.Method_Cache;

   function Find_Export_Template
     (Self               : Godot.EditorExportPlatform.EditorExportPlatform;
      Template_File_Name : Godot.GString) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Find_Export_Template_Bind, "EditorExportPlatform", "find_export_template", 2248993622,
         Runtime.Not_Null (Godot.Handle (Self)), [Template_File_Name.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Find_Export_Template;

   Get_Current_Presets_Bind : Runtime.Method_Cache;

   function Get_Current_Presets (Self : Godot.EditorExportPlatform.EditorExportPlatform) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Current_Presets_Bind, "EditorExportPlatform", "get_current_presets", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_Presets;

   Save_Pack_Bind : Runtime.Method_Cache;

   function Save_Pack
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Embed  : Boolean := False) return Godot.Dictionary is
      Preset_Argument : aliased constant System.Address := Godot.Handle (Preset);
      Debug_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Debug);
      Embed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Embed);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Save_Pack_Bind, "EditorExportPlatform", "save_pack", 3420080977,
         Runtime.Not_Null (Godot.Handle (Self)), [Preset_Argument'Address, Debug_Argument'Address,
         Path.Value.Native'Address, Embed_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Save_Pack;

   Save_Zip_Bind : Runtime.Method_Cache;

   function Save_Zip
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString) return Godot.Dictionary is
      Preset_Argument : aliased constant System.Address := Godot.Handle (Preset);
      Debug_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Debug);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Save_Zip_Bind, "EditorExportPlatform", "save_zip", 1485052307,
         Runtime.Not_Null (Godot.Handle (Self)), [Preset_Argument'Address, Debug_Argument'Address,
         Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Save_Zip;

   Save_Pack_Patch_Bind : Runtime.Method_Cache;

   function Save_Pack_Patch
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString) return Godot.Dictionary is
      Preset_Argument : aliased constant System.Address := Godot.Handle (Preset);
      Debug_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Debug);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Save_Pack_Patch_Bind, "EditorExportPlatform", "save_pack_patch", 1485052307,
         Runtime.Not_Null (Godot.Handle (Self)), [Preset_Argument'Address, Debug_Argument'Address,
         Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Save_Pack_Patch;

   Save_Zip_Patch_Bind : Runtime.Method_Cache;

   function Save_Zip_Patch
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString) return Godot.Dictionary is
      Preset_Argument : aliased constant System.Address := Godot.Handle (Preset);
      Debug_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Debug);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Save_Zip_Patch_Bind, "EditorExportPlatform", "save_zip_patch", 1485052307,
         Runtime.Not_Null (Godot.Handle (Self)), [Preset_Argument'Address, Debug_Argument'Address,
         Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Save_Zip_Patch;

   Gen_Export_Flags_Bind : Runtime.Method_Cache;

   function Gen_Export_Flags
     (Self  : Godot.EditorExportPlatform.EditorExportPlatform;
      Flags : Godot.EditorExportPlatform.DebugFlags) return Godot.PackedStringArray is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Gen_Export_Flags_Bind, "EditorExportPlatform", "gen_export_flags", 2976483270,
         Runtime.Not_Null (Godot.Handle (Self)), [Flags_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Gen_Export_Flags;

   Export_Project_Files_Bind : Runtime.Method_Cache;

   function Export_Project_Files
     (Self      : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset    : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug     : Boolean;
      Save_Cb   : Godot.Callable;
      Shared_Cb : Godot.Callable := Godot.Empty) return Godot.Global_Scope.Error is
      Preset_Argument : aliased constant System.Address := Godot.Handle (Preset);
      Debug_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Debug);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Export_Project_Files_Bind, "EditorExportPlatform", "export_project_files", 1063735070,
         Runtime.Not_Null (Godot.Handle (Self)), [Preset_Argument'Address, Debug_Argument'Address,
         Save_Cb.Value.Native'Address, Shared_Cb.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Export_Project_Files;

   procedure Export_Project_Files
     (Self      : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset    : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug     : Boolean;
      Save_Cb   : Godot.Callable;
      Shared_Cb : Godot.Callable := Godot.Empty) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Export_Project_Files (Self => Self, Preset => Preset,
        Debug => Debug, Save_Cb => Save_Cb, Shared_Cb => Shared_Cb);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "EditorExportPlatform.export_project_files: " & Status_Of_Call'Image;
      end if;
   end Export_Project_Files;

   Export_Project_Bind : Runtime.Method_Cache;

   function Export_Project
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0);
      Notify : Boolean := True) return Godot.Global_Scope.Error is
      Preset_Argument : aliased constant System.Address := Godot.Handle (Preset);
      Debug_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Debug);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
      Notify_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Notify);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Export_Project_Bind, "EditorExportPlatform", "export_project", 1201906210,
         Runtime.Not_Null (Godot.Handle (Self)), [Preset_Argument'Address, Debug_Argument'Address,
         Path.Value.Native'Address, Flags_Argument'Address, Notify_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Export_Project;

   procedure Export_Project
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0);
      Notify : Boolean := True) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Export_Project (Self => Self, Preset => Preset,
        Debug => Debug, Path => Path, Flags => Flags, Notify => Notify);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "EditorExportPlatform.export_project: " & Status_Of_Call'Image;
      end if;
   end Export_Project;

   Export_Pack_Bind : Runtime.Method_Cache;

   function Export_Pack
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0))
     return Godot.Global_Scope.Error is
      Preset_Argument : aliased constant System.Address := Godot.Handle (Preset);
      Debug_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Debug);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Export_Pack_Bind, "EditorExportPlatform", "export_pack", 3879521245,
         Runtime.Not_Null (Godot.Handle (Self)), [Preset_Argument'Address, Debug_Argument'Address,
         Path.Value.Native'Address, Flags_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Export_Pack;

   procedure Export_Pack
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0)) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Export_Pack (Self => Self, Preset => Preset,
        Debug => Debug, Path => Path, Flags => Flags);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "EditorExportPlatform.export_pack: " & Status_Of_Call'Image;
      end if;
   end Export_Pack;

   Export_Zip_Bind : Runtime.Method_Cache;

   function Export_Zip
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0))
     return Godot.Global_Scope.Error is
      Preset_Argument : aliased constant System.Address := Godot.Handle (Preset);
      Debug_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Debug);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Export_Zip_Bind, "EditorExportPlatform", "export_zip", 3879521245,
         Runtime.Not_Null (Godot.Handle (Self)), [Preset_Argument'Address, Debug_Argument'Address,
         Path.Value.Native'Address, Flags_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Export_Zip;

   procedure Export_Zip
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0)) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Export_Zip (Self => Self, Preset => Preset, Debug => Debug,
        Path => Path, Flags => Flags);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "EditorExportPlatform.export_zip: " & Status_Of_Call'Image;
      end if;
   end Export_Zip;

   Export_Pack_Patch_Bind : Runtime.Method_Cache;

   function Export_Pack_Patch
     (Self    : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug   : Boolean;
      Path    : Godot.GString;
      Patches : Godot.PackedStringArray := Godot.Empty;
      Flags   : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0))
     return Godot.Global_Scope.Error is
      Preset_Argument : aliased constant System.Address := Godot.Handle (Preset);
      Debug_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Debug);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Export_Pack_Patch_Bind, "EditorExportPlatform", "export_pack_patch", 608021658,
         Runtime.Not_Null (Godot.Handle (Self)), [Preset_Argument'Address, Debug_Argument'Address,
         Path.Value.Native'Address, Patches.Value.Native'Address, Flags_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Export_Pack_Patch;

   procedure Export_Pack_Patch
     (Self    : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug   : Boolean;
      Path    : Godot.GString;
      Patches : Godot.PackedStringArray := Godot.Empty;
      Flags   : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0)) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Export_Pack_Patch (Self => Self, Preset => Preset,
        Debug => Debug, Path => Path, Patches => Patches, Flags => Flags);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "EditorExportPlatform.export_pack_patch: " & Status_Of_Call'Image;
      end if;
   end Export_Pack_Patch;

   Export_Zip_Patch_Bind : Runtime.Method_Cache;

   function Export_Zip_Patch
     (Self    : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug   : Boolean;
      Path    : Godot.GString;
      Patches : Godot.PackedStringArray := Godot.Empty;
      Flags   : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0))
     return Godot.Global_Scope.Error is
      Preset_Argument : aliased constant System.Address := Godot.Handle (Preset);
      Debug_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Debug);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Export_Zip_Patch_Bind, "EditorExportPlatform", "export_zip_patch", 608021658,
         Runtime.Not_Null (Godot.Handle (Self)), [Preset_Argument'Address, Debug_Argument'Address,
         Path.Value.Native'Address, Patches.Value.Native'Address, Flags_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Export_Zip_Patch;

   procedure Export_Zip_Patch
     (Self    : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug   : Boolean;
      Path    : Godot.GString;
      Patches : Godot.PackedStringArray := Godot.Empty;
      Flags   : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0)) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Export_Zip_Patch (Self => Self, Preset => Preset,
        Debug => Debug, Path => Path, Patches => Patches, Flags => Flags);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "EditorExportPlatform.export_zip_patch: " & Status_Of_Call'Image;
      end if;
   end Export_Zip_Patch;

   Clear_Messages_Bind : Runtime.Method_Cache;

   procedure Clear_Messages (Self : Godot.EditorExportPlatform.EditorExportPlatform) is
   begin
      Runtime.Call (Clear_Messages_Bind, "EditorExportPlatform", "clear_messages", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Messages;

   Add_Message_Bind : Runtime.Method_Cache;

   procedure Add_Message
     (Self       : Godot.EditorExportPlatform.EditorExportPlatform;
      Type_Value : Godot.EditorExportPlatform.ExportMessageType;
      Category   : Godot.GString;
      Message    : Godot.GString) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.EditorExportPlatform.ExportMessageType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Add_Message_Bind, "EditorExportPlatform", "add_message", 782767225,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address, Category.Value.Native'Address,
         Message.Value.Native'Address], System.Null_Address);
   end Add_Message;

   Get_Message_Count_Bind : Runtime.Method_Cache;

   function Get_Message_Count (Self : Godot.EditorExportPlatform.EditorExportPlatform) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Message_Count_Bind, "EditorExportPlatform", "get_message_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Message_Count;

   Get_Message_Type_Bind : Runtime.Method_Cache;

   function Get_Message_Type
     (Self  : Godot.EditorExportPlatform.EditorExportPlatform;
      Index : Integer) return Godot.EditorExportPlatform.ExportMessageType is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Message_Type_Bind, "EditorExportPlatform", "get_message_type", 2667287293,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.EditorExportPlatform.ExportMessageType'Enum_Val (Result);
   end Get_Message_Type;

   Get_Message_Category_Bind : Runtime.Method_Cache;

   function Get_Message_Category
     (Self  : Godot.EditorExportPlatform.EditorExportPlatform;
      Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Message_Category_Bind, "EditorExportPlatform", "get_message_category", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Message_Category;

   Get_Message_Text_Bind : Runtime.Method_Cache;

   function Get_Message_Text
     (Self  : Godot.EditorExportPlatform.EditorExportPlatform;
      Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Message_Text_Bind, "EditorExportPlatform", "get_message_text", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Message_Text;

   Get_Worst_Message_Type_Bind : Runtime.Method_Cache;

   function Get_Worst_Message_Type
     (Self : Godot.EditorExportPlatform.EditorExportPlatform) return Godot.EditorExportPlatform.ExportMessageType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Worst_Message_Type_Bind, "EditorExportPlatform", "get_worst_message_type", 2580557466,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorExportPlatform.ExportMessageType'Enum_Val (Result);
   end Get_Worst_Message_Type;

   Ssh_Run_On_Remote_Bind : Runtime.Method_Cache;

   function Ssh_Run_On_Remote
     (Self     : Godot.EditorExportPlatform.EditorExportPlatform;
      Host     : Godot.GString;
      Port     : Godot.GString;
      Ssh_Arg  : Godot.PackedStringArray;
      Cmd_Args : Godot.GString;
      Output   : Godot.GArray := Godot.Empty;
      Port_Fwd : Integer := -1) return Godot.Global_Scope.Error is
      Port_Fwd_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port_Fwd);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Ssh_Run_On_Remote_Bind, "EditorExportPlatform", "ssh_run_on_remote", 3163734797,
         Runtime.Not_Null (Godot.Handle (Self)), [Host.Value.Native'Address, Port.Value.Native'Address,
         Ssh_Arg.Value.Native'Address, Cmd_Args.Value.Native'Address, Output.Value.Native'Address,
         Port_Fwd_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Ssh_Run_On_Remote;

   procedure Ssh_Run_On_Remote
     (Self     : Godot.EditorExportPlatform.EditorExportPlatform;
      Host     : Godot.GString;
      Port     : Godot.GString;
      Ssh_Arg  : Godot.PackedStringArray;
      Cmd_Args : Godot.GString;
      Output   : Godot.GArray := Godot.Empty;
      Port_Fwd : Integer := -1) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Ssh_Run_On_Remote (Self => Self, Host => Host,
        Port => Port, Ssh_Arg => Ssh_Arg, Cmd_Args => Cmd_Args, Output => Output, Port_Fwd => Port_Fwd);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "EditorExportPlatform.ssh_run_on_remote: " & Status_Of_Call'Image;
      end if;
   end Ssh_Run_On_Remote;

   Ssh_Run_On_Remote_No_Wait_Bind : Runtime.Method_Cache;

   function Ssh_Run_On_Remote_No_Wait
     (Self     : Godot.EditorExportPlatform.EditorExportPlatform;
      Host     : Godot.GString;
      Port     : Godot.GString;
      Ssh_Args : Godot.PackedStringArray;
      Cmd_Args : Godot.GString;
      Port_Fwd : Integer := -1) return Long_Long_Integer is
      Port_Fwd_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port_Fwd);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Ssh_Run_On_Remote_No_Wait_Bind, "EditorExportPlatform", "ssh_run_on_remote_no_wait", 3606362233,
         Runtime.Not_Null (Godot.Handle (Self)), [Host.Value.Native'Address, Port.Value.Native'Address,
         Ssh_Args.Value.Native'Address, Cmd_Args.Value.Native'Address, Port_Fwd_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Ssh_Run_On_Remote_No_Wait;

   Ssh_Push_To_Remote_Bind : Runtime.Method_Cache;

   function Ssh_Push_To_Remote
     (Self     : Godot.EditorExportPlatform.EditorExportPlatform;
      Host     : Godot.GString;
      Port     : Godot.GString;
      Scp_Args : Godot.PackedStringArray;
      Src_File : Godot.GString;
      Dst_File : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Ssh_Push_To_Remote_Bind, "EditorExportPlatform", "ssh_push_to_remote", 218756989,
         Runtime.Not_Null (Godot.Handle (Self)), [Host.Value.Native'Address, Port.Value.Native'Address,
         Scp_Args.Value.Native'Address, Src_File.Value.Native'Address, Dst_File.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Ssh_Push_To_Remote;

   procedure Ssh_Push_To_Remote
     (Self     : Godot.EditorExportPlatform.EditorExportPlatform;
      Host     : Godot.GString;
      Port     : Godot.GString;
      Scp_Args : Godot.PackedStringArray;
      Src_File : Godot.GString;
      Dst_File : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Ssh_Push_To_Remote (Self => Self, Host => Host,
        Port => Port, Scp_Args => Scp_Args, Src_File => Src_File, Dst_File => Dst_File);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "EditorExportPlatform.ssh_push_to_remote: " & Status_Of_Call'Image;
      end if;
   end Ssh_Push_To_Remote;

   Get_Internal_Export_Files_Bind : Runtime.Method_Cache;

   function Get_Internal_Export_Files
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean) return Godot.Dictionary is
      Preset_Argument : aliased constant System.Address := Godot.Handle (Preset);
      Debug_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Debug);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Internal_Export_Files_Bind, "EditorExportPlatform", "get_internal_export_files", 89550086,
         Runtime.Not_Null (Godot.Handle (Self)), [Preset_Argument'Address, Debug_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Internal_Export_Files;

   Get_Forced_Export_Files_Bind : Runtime.Method_Cache;

   function Get_Forced_Export_Files
     (Preset : Godot.EditorExportPreset.EditorExportPreset'Class) return Godot.PackedStringArray is
      Preset_Argument : aliased constant System.Address := Godot.Handle (Preset);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Forced_Export_Files_Bind, "EditorExportPlatform", "get_forced_export_files", 1939331020,
         System.Null_Address, [Preset_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Forced_Export_Files;

   function Get_Forced_Export_Files return Godot.PackedStringArray is
      Preset_Argument : aliased constant System.Address := System.Null_Address;
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Forced_Export_Files_Bind, "EditorExportPlatform", "get_forced_export_files", 1939331020,
         System.Null_Address, [Preset_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Forced_Export_Files;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorExportPlatform", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorExportPlatform", Godot.EditorExportPlatform.EditorExportPlatform'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.EditorExportPlatform;
