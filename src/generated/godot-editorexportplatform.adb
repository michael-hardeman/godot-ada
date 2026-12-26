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
      Runtime.Call (Get_Os_Name_Bind, "EditorExportPlatform", "get_os_name", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Os_Name;

   Create_Preset_Bind : Runtime.Method_Cache;

   function Create_Preset
     (Self : Godot.EditorExportPlatform.EditorExportPlatform)
     return Godot.EditorExportPreset.EditorExportPreset'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Preset_Bind, "EditorExportPlatform", "create_preset", 2572397818, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorExportPreset.EditorExportPreset'Class (Runtime.Wrap (Result,
         Godot.EditorExportPreset.EditorExportPreset'Tag, Counted => True, Owned => True));
   end Create_Preset;

   Find_Export_Template_Bind : Runtime.Method_Cache;

   function Find_Export_Template
     (Self               : Godot.EditorExportPlatform.EditorExportPlatform;
      Template_File_Name : Godot.GString) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Find_Export_Template_Bind, "EditorExportPlatform", "find_export_template", 2248993622,
         Godot.Handle (Self), [Template_File_Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Find_Export_Template;

   Get_Current_Presets_Bind : Runtime.Method_Cache;

   function Get_Current_Presets (Self : Godot.EditorExportPlatform.EditorExportPlatform) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Current_Presets_Bind, "EditorExportPlatform", "get_current_presets", 3995934104,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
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
      Runtime.Call (Save_Pack_Bind, "EditorExportPlatform", "save_pack", 3420080977, Godot.Handle (Self),
         [Preset_Argument'Address, Debug_Argument'Address, Path.Value.Native'Address, Embed_Argument'Address],
         Result.Value.Native'Address);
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
      Runtime.Call (Save_Zip_Bind, "EditorExportPlatform", "save_zip", 1485052307, Godot.Handle (Self),
         [Preset_Argument'Address, Debug_Argument'Address, Path.Value.Native'Address], Result.Value.Native'Address);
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
      Runtime.Call (Save_Pack_Patch_Bind, "EditorExportPlatform", "save_pack_patch", 1485052307, Godot.Handle (Self),
         [Preset_Argument'Address, Debug_Argument'Address, Path.Value.Native'Address], Result.Value.Native'Address);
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
      Runtime.Call (Save_Zip_Patch_Bind, "EditorExportPlatform", "save_zip_patch", 1485052307, Godot.Handle (Self),
         [Preset_Argument'Address, Debug_Argument'Address, Path.Value.Native'Address], Result.Value.Native'Address);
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
         Godot.Handle (Self), [Flags_Argument'Address], Result.Value.Native'Address);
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
         Godot.Handle (Self), [Preset_Argument'Address, Debug_Argument'Address, Save_Cb.Value.Native'Address,
         Shared_Cb.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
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
      Runtime.Call (Export_Project_Bind, "EditorExportPlatform", "export_project", 1201906210, Godot.Handle (Self),
         [Preset_Argument'Address, Debug_Argument'Address, Path.Value.Native'Address, Flags_Argument'Address,
         Notify_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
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
      Runtime.Call (Export_Pack_Bind, "EditorExportPlatform", "export_pack", 3879521245, Godot.Handle (Self),
         [Preset_Argument'Address, Debug_Argument'Address, Path.Value.Native'Address, Flags_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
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
      Runtime.Call (Export_Zip_Bind, "EditorExportPlatform", "export_zip", 3879521245, Godot.Handle (Self),
         [Preset_Argument'Address, Debug_Argument'Address, Path.Value.Native'Address, Flags_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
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
         Godot.Handle (Self), [Preset_Argument'Address, Debug_Argument'Address, Path.Value.Native'Address,
         Patches.Value.Native'Address, Flags_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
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
      Runtime.Call (Export_Zip_Patch_Bind, "EditorExportPlatform", "export_zip_patch", 608021658, Godot.Handle (Self),
         [Preset_Argument'Address, Debug_Argument'Address, Path.Value.Native'Address, Patches.Value.Native'Address,
         Flags_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Export_Zip_Patch;

   Clear_Messages_Bind : Runtime.Method_Cache;

   procedure Clear_Messages (Self : Godot.EditorExportPlatform.EditorExportPlatform) is
   begin
      Runtime.Call (Clear_Messages_Bind, "EditorExportPlatform", "clear_messages", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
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
      Runtime.Call (Add_Message_Bind, "EditorExportPlatform", "add_message", 782767225, Godot.Handle (Self),
         [Type_Value_Argument'Address, Category.Value.Native'Address, Message.Value.Native'Address],
         System.Null_Address);
   end Add_Message;

   Get_Message_Count_Bind : Runtime.Method_Cache;

   function Get_Message_Count (Self : Godot.EditorExportPlatform.EditorExportPlatform) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Message_Count_Bind, "EditorExportPlatform", "get_message_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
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
         Godot.Handle (Self), [Index_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Message_Category;

   Get_Message_Text_Bind : Runtime.Method_Cache;

   function Get_Message_Text
     (Self  : Godot.EditorExportPlatform.EditorExportPlatform;
      Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Message_Text_Bind, "EditorExportPlatform", "get_message_text", 844755477, Godot.Handle (Self),
         [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Message_Text;

   Get_Worst_Message_Type_Bind : Runtime.Method_Cache;

   function Get_Worst_Message_Type
     (Self : Godot.EditorExportPlatform.EditorExportPlatform) return Godot.EditorExportPlatform.ExportMessageType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Worst_Message_Type_Bind, "EditorExportPlatform", "get_worst_message_type", 2580557466,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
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
         Godot.Handle (Self), [Host.Value.Native'Address, Port.Value.Native'Address, Ssh_Arg.Value.Native'Address,
         Cmd_Args.Value.Native'Address, Output.Value.Native'Address, Port_Fwd_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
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
         Godot.Handle (Self), [Host.Value.Native'Address, Port.Value.Native'Address, Ssh_Args.Value.Native'Address,
         Cmd_Args.Value.Native'Address, Port_Fwd_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Host.Value.Native'Address, Port.Value.Native'Address, Scp_Args.Value.Native'Address,
         Src_File.Value.Native'Address, Dst_File.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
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
         Godot.Handle (Self), [Preset_Argument'Address, Debug_Argument'Address], Result.Value.Native'Address);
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
         Class := Registry.New_Class (Name, "EditorExportPlatform", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorExportPlatform", Godot.EditorExportPlatform.EditorExportPlatform'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EditorExportPlatform;
