--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.HTTPClient;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.TLSOptions;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;

package body Godot.HTTPRequest is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.HTTPRequest.HTTPRequest do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return HTTPRequest'Class is
   begin
      return HTTPRequest'Class (Runtime.Construct_Object ("HTTPRequest", HTTPRequest'Tag, Counted => False));
   end Create;

   Request_Bind : Runtime.Method_Cache;

   function Request
     (Self           : Godot.HTTPRequest.HTTPRequest;
      Url            : Godot.GString;
      Custom_Headers : Godot.PackedStringArray := Godot.Empty;
      Method_Value   : Godot.HTTPClient.Method;
      Request_Data   : Godot.GString := +"") return Godot.Global_Scope.Error is
      Method_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.HTTPClient.Method'Enum_Rep (Method_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Request_Bind, "HTTPRequest", "request", 3215244323, Godot.Handle (Self),
         [Url.Value.Native'Address, Custom_Headers.Value.Native'Address, Method_Value_Argument'Address,
         Request_Data.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Request;

   Request_Raw_Bind : Runtime.Method_Cache;

   function Request_Raw
     (Self             : Godot.HTTPRequest.HTTPRequest;
      Url              : Godot.GString;
      Custom_Headers   : Godot.PackedStringArray := Godot.Empty;
      Method_Value     : Godot.HTTPClient.Method;
      Request_Data_Raw : Godot.PackedByteArray := Godot.Empty) return Godot.Global_Scope.Error is
      Method_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.HTTPClient.Method'Enum_Rep (Method_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Request_Raw_Bind, "HTTPRequest", "request_raw", 2714829993, Godot.Handle (Self),
         [Url.Value.Native'Address, Custom_Headers.Value.Native'Address, Method_Value_Argument'Address,
         Request_Data_Raw.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Request_Raw;

   Cancel_Request_Bind : Runtime.Method_Cache;

   procedure Cancel_Request (Self : Godot.HTTPRequest.HTTPRequest) is
   begin
      Runtime.Call (Cancel_Request_Bind, "HTTPRequest", "cancel_request", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Cancel_Request;

   Set_Tls_Options_Bind : Runtime.Method_Cache;

   procedure Set_Tls_Options
     (Self           : Godot.HTTPRequest.HTTPRequest;
      Client_Options : Godot.TLSOptions.TLSOptions'Class) is
      Client_Options_Argument : aliased constant System.Address := Godot.Handle (Client_Options);
   begin
      Runtime.Call (Set_Tls_Options_Bind, "HTTPRequest", "set_tls_options", 2210231844, Godot.Handle (Self),
         [Client_Options_Argument'Address], System.Null_Address);
   end Set_Tls_Options;

   Get_Http_Client_Status_Bind : Runtime.Method_Cache;

   function Get_Http_Client_Status (Self : Godot.HTTPRequest.HTTPRequest) return Godot.HTTPClient.Status is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Http_Client_Status_Bind, "HTTPRequest", "get_http_client_status", 1426656811,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.HTTPClient.Status'Enum_Val (Result);
   end Get_Http_Client_Status;

   Set_Use_Threads_Bind : Runtime.Method_Cache;

   procedure Set_Use_Threads (Self : Godot.HTTPRequest.HTTPRequest; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Threads_Bind, "HTTPRequest", "set_use_threads", 2586408642, Godot.Handle (Self),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Threads;

   Is_Using_Threads_Bind : Runtime.Method_Cache;

   function Is_Using_Threads (Self : Godot.HTTPRequest.HTTPRequest) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Threads_Bind, "HTTPRequest", "is_using_threads", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Threads;

   Set_Accept_Gzip_Bind : Runtime.Method_Cache;

   procedure Set_Accept_Gzip (Self : Godot.HTTPRequest.HTTPRequest; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Accept_Gzip_Bind, "HTTPRequest", "set_accept_gzip", 2586408642, Godot.Handle (Self),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Accept_Gzip;

   Is_Accepting_Gzip_Bind : Runtime.Method_Cache;

   function Is_Accepting_Gzip (Self : Godot.HTTPRequest.HTTPRequest) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Accepting_Gzip_Bind, "HTTPRequest", "is_accepting_gzip", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Accepting_Gzip;

   Set_Body_Size_Limit_Bind : Runtime.Method_Cache;

   procedure Set_Body_Size_Limit (Self : Godot.HTTPRequest.HTTPRequest; Bytes : Integer) is
      Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bytes);
   begin
      Runtime.Call (Set_Body_Size_Limit_Bind, "HTTPRequest", "set_body_size_limit", 1286410249, Godot.Handle (Self),
         [Bytes_Argument'Address], System.Null_Address);
   end Set_Body_Size_Limit;

   Get_Body_Size_Limit_Bind : Runtime.Method_Cache;

   function Get_Body_Size_Limit (Self : Godot.HTTPRequest.HTTPRequest) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Body_Size_Limit_Bind, "HTTPRequest", "get_body_size_limit", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Body_Size_Limit;

   Set_Max_Redirects_Bind : Runtime.Method_Cache;

   procedure Set_Max_Redirects (Self : Godot.HTTPRequest.HTTPRequest; Amount : Integer) is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Set_Max_Redirects_Bind, "HTTPRequest", "set_max_redirects", 1286410249, Godot.Handle (Self),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Max_Redirects;

   Get_Max_Redirects_Bind : Runtime.Method_Cache;

   function Get_Max_Redirects (Self : Godot.HTTPRequest.HTTPRequest) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Redirects_Bind, "HTTPRequest", "get_max_redirects", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Redirects;

   Set_Download_File_Bind : Runtime.Method_Cache;

   procedure Set_Download_File (Self : Godot.HTTPRequest.HTTPRequest; Path : Godot.GString) is
   begin
      Runtime.Call (Set_Download_File_Bind, "HTTPRequest", "set_download_file", 83702148, Godot.Handle (Self),
         [Path.Value.Native'Address], System.Null_Address);
   end Set_Download_File;

   Get_Download_File_Bind : Runtime.Method_Cache;

   function Get_Download_File (Self : Godot.HTTPRequest.HTTPRequest) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Download_File_Bind, "HTTPRequest", "get_download_file", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Download_File;

   Set_Keep_Partial_Download_Bind : Runtime.Method_Cache;

   procedure Set_Keep_Partial_Download (Self : Godot.HTTPRequest.HTTPRequest; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Keep_Partial_Download_Bind, "HTTPRequest", "set_keep_partial_download", 2586408642,
         Godot.Handle (Self), [Enabled_Argument'Address], System.Null_Address);
   end Set_Keep_Partial_Download;

   Is_Keeping_Partial_Download_Bind : Runtime.Method_Cache;

   function Is_Keeping_Partial_Download (Self : Godot.HTTPRequest.HTTPRequest) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Keeping_Partial_Download_Bind, "HTTPRequest", "is_keeping_partial_download", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Keeping_Partial_Download;

   Set_Append_To_Download_File_Bind : Runtime.Method_Cache;

   procedure Set_Append_To_Download_File (Self : Godot.HTTPRequest.HTTPRequest; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Append_To_Download_File_Bind, "HTTPRequest", "set_append_to_download_file", 2586408642,
         Godot.Handle (Self), [Enabled_Argument'Address], System.Null_Address);
   end Set_Append_To_Download_File;

   Is_Appending_To_Download_File_Bind : Runtime.Method_Cache;

   function Is_Appending_To_Download_File (Self : Godot.HTTPRequest.HTTPRequest) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Appending_To_Download_File_Bind, "HTTPRequest", "is_appending_to_download_file", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Appending_To_Download_File;

   Get_Downloaded_Bytes_Bind : Runtime.Method_Cache;

   function Get_Downloaded_Bytes (Self : Godot.HTTPRequest.HTTPRequest) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Downloaded_Bytes_Bind, "HTTPRequest", "get_downloaded_bytes", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Downloaded_Bytes;

   Get_Body_Size_Bind : Runtime.Method_Cache;

   function Get_Body_Size (Self : Godot.HTTPRequest.HTTPRequest) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Body_Size_Bind, "HTTPRequest", "get_body_size", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Body_Size;

   Set_Timeout_Bind : Runtime.Method_Cache;

   procedure Set_Timeout (Self : Godot.HTTPRequest.HTTPRequest; Timeout : Long_Float) is
      Timeout_Argument : aliased constant Long_Float := Timeout;
   begin
      Runtime.Call (Set_Timeout_Bind, "HTTPRequest", "set_timeout", 373806689, Godot.Handle (Self),
         [Timeout_Argument'Address], System.Null_Address);
   end Set_Timeout;

   Get_Timeout_Bind : Runtime.Method_Cache;

   function Get_Timeout (Self : Godot.HTTPRequest.HTTPRequest) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Timeout_Bind, "HTTPRequest", "get_timeout", 191475506, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Timeout;

   Set_Download_Chunk_Size_Bind : Runtime.Method_Cache;

   procedure Set_Download_Chunk_Size (Self : Godot.HTTPRequest.HTTPRequest; Chunk_Size : Integer) is
      Chunk_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Chunk_Size);
   begin
      Runtime.Call (Set_Download_Chunk_Size_Bind, "HTTPRequest", "set_download_chunk_size", 1286410249,
         Godot.Handle (Self), [Chunk_Size_Argument'Address], System.Null_Address);
   end Set_Download_Chunk_Size;

   Get_Download_Chunk_Size_Bind : Runtime.Method_Cache;

   function Get_Download_Chunk_Size (Self : Godot.HTTPRequest.HTTPRequest) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Download_Chunk_Size_Bind, "HTTPRequest", "get_download_chunk_size", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Download_Chunk_Size;

   Set_Http_Proxy_Bind : Runtime.Method_Cache;

   procedure Set_Http_Proxy
     (Self : Godot.HTTPRequest.HTTPRequest;
      Host : Godot.GString;
      Port : Integer) is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
   begin
      Runtime.Call (Set_Http_Proxy_Bind, "HTTPRequest", "set_http_proxy", 2956805083, Godot.Handle (Self),
         [Host.Value.Native'Address, Port_Argument'Address], System.Null_Address);
   end Set_Http_Proxy;

   Set_Https_Proxy_Bind : Runtime.Method_Cache;

   procedure Set_Https_Proxy
     (Self : Godot.HTTPRequest.HTTPRequest;
      Host : Godot.GString;
      Port : Integer) is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
   begin
      Runtime.Call (Set_Https_Proxy_Bind, "HTTPRequest", "set_https_proxy", 2956805083, Godot.Handle (Self),
         [Host.Value.Native'Address, Port_Argument'Address], System.Null_Address);
   end Set_Https_Proxy;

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

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "HTTPRequest", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("HTTPRequest", Godot.HTTPRequest.HTTPRequest'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.HTTPRequest;
