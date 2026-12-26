--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.GDScriptWorkspace is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GDScriptWorkspace.GDScriptWorkspace do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GDScriptWorkspace'Class is
   begin
      return GDScriptWorkspace'Class (Runtime.Construct_Object ("GDScriptWorkspace", GDScriptWorkspace'Tag));
   end Create;

   Apply_New_Signal_Bind : Runtime.Method_Cache;

   procedure Apply_New_Signal
     (Self           : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Obj            : Godot.Object.Object'Class;
      Function_Value : Godot.GString;
      Args           : Godot.PackedStringArray) is
      Obj_Argument : aliased constant System.Address := Godot.Handle (Obj);
   begin
      Runtime.Call (Apply_New_Signal_Bind, "GDScriptWorkspace", "apply_new_signal", 3682583557,
         Runtime.Not_Null (Godot.Handle (Self)), [Obj_Argument'Address, Function_Value.Value.Native'Address,
         Args.Value.Native'Address], System.Null_Address);
   end Apply_New_Signal;

   Get_File_Path_Bind : Runtime.Method_Cache;

   function Get_File_Path
     (Self : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Uri  : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_File_Path_Bind, "GDScriptWorkspace", "get_file_path", 1703090593,
         Runtime.Not_Null (Godot.Handle (Self)), [Uri.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_File_Path;

   Get_File_Uri_Bind : Runtime.Method_Cache;

   function Get_File_Uri
     (Self : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Path : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_File_Uri_Bind, "GDScriptWorkspace", "get_file_uri", 3135753539,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_File_Uri;

   Generate_Script_Api_Bind : Runtime.Method_Cache;

   function Generate_Script_Api
     (Self : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Path : Godot.GString) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Generate_Script_Api_Bind, "GDScriptWorkspace", "generate_script_api", 2786125124,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Generate_Script_Api;

   Did_Delete_Files_Bind : Runtime.Method_Cache;

   procedure Did_Delete_Files (Self : Godot.GDScriptWorkspace.GDScriptWorkspace; Params : Godot.Dictionary) is
   begin
      Runtime.Call (Did_Delete_Files_Bind, "GDScriptWorkspace", "didDeleteFiles", 4155329257,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], System.Null_Address);
   end Did_Delete_Files;

   Parse_Script_Bind : Runtime.Method_Cache;

   function Parse_Script
     (Self    : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Path    : Godot.GString;
      Content : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Parse_Script_Bind, "GDScriptWorkspace", "parse_script", 852856452,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, Content.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Parse_Script;

   procedure Parse_Script
     (Self    : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Path    : Godot.GString;
      Content : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Parse_Script (Self => Self, Path => Path,
        Content => Content);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "GDScriptWorkspace.parse_script: " & Status_Of_Call'Image;
      end if;
   end Parse_Script;

   Parse_Local_Script_Bind : Runtime.Method_Cache;

   function Parse_Local_Script
     (Self : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Parse_Local_Script_Bind, "GDScriptWorkspace", "parse_local_script", 166001499,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Parse_Local_Script;

   procedure Parse_Local_Script (Self : Godot.GDScriptWorkspace.GDScriptWorkspace; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Parse_Local_Script (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "GDScriptWorkspace.parse_local_script: " & Status_Of_Call'Image;
      end if;
   end Parse_Local_Script;

   Publish_Diagnostics_Bind : Runtime.Method_Cache;

   procedure Publish_Diagnostics (Self : Godot.GDScriptWorkspace.GDScriptWorkspace; Path : Godot.GString) is
   begin
      Runtime.Call (Publish_Diagnostics_Bind, "GDScriptWorkspace", "publish_diagnostics", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], System.Null_Address);
   end Publish_Diagnostics;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GDScriptWorkspace", Godot.GDScriptWorkspace.GDScriptWorkspace'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.GDScriptWorkspace;
