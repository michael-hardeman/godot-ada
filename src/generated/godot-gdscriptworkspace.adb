--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      return GDScriptWorkspace'Class (Runtime.Construct_Object ("GDScriptWorkspace", GDScriptWorkspace'Tag,
        Counted => True));
   end Create;

   Apply_New_Signal_Bind : Runtime.Method_Cache;

   procedure Apply_New_Signal
     (Self           : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Obj            : Godot.Object.Object'Class;
      Function_Value : Godot.GString;
      Args           : Godot.PackedStringArray) is
      Obj_Argument : aliased constant System.Address := Godot.Handle (Obj);
   begin
      Runtime.Call (Apply_New_Signal_Bind, "GDScriptWorkspace", "apply_new_signal", 3682583557, Godot.Handle (Self),
         [Obj_Argument'Address, Function_Value.Value.Native'Address, Args.Value.Native'Address], System.Null_Address);
   end Apply_New_Signal;

   Get_File_Path_Bind : Runtime.Method_Cache;

   function Get_File_Path
     (Self : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Uri  : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_File_Path_Bind, "GDScriptWorkspace", "get_file_path", 1703090593, Godot.Handle (Self),
         [Uri.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_File_Path;

   Get_File_Uri_Bind : Runtime.Method_Cache;

   function Get_File_Uri
     (Self : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Path : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_File_Uri_Bind, "GDScriptWorkspace", "get_file_uri", 3135753539, Godot.Handle (Self),
         [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_File_Uri;

   Generate_Script_Api_Bind : Runtime.Method_Cache;

   function Generate_Script_Api
     (Self : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Path : Godot.GString) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Generate_Script_Api_Bind, "GDScriptWorkspace", "generate_script_api", 2786125124,
         Godot.Handle (Self), [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Generate_Script_Api;

   Did_Delete_Files_Bind : Runtime.Method_Cache;

   procedure Did_Delete_Files (Self : Godot.GDScriptWorkspace.GDScriptWorkspace; Params : Godot.Dictionary) is
   begin
      Runtime.Call (Did_Delete_Files_Bind, "GDScriptWorkspace", "didDeleteFiles", 4155329257, Godot.Handle (Self),
         [Params.Value.Native'Address], System.Null_Address);
   end Did_Delete_Files;

   Parse_Script_Bind : Runtime.Method_Cache;

   function Parse_Script
     (Self    : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Path    : Godot.GString;
      Content : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Parse_Script_Bind, "GDScriptWorkspace", "parse_script", 852856452, Godot.Handle (Self),
         [Path.Value.Native'Address, Content.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Parse_Script;

   Parse_Local_Script_Bind : Runtime.Method_Cache;

   function Parse_Local_Script
     (Self : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Parse_Local_Script_Bind, "GDScriptWorkspace", "parse_local_script", 166001499,
         Godot.Handle (Self), [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Parse_Local_Script;

   Publish_Diagnostics_Bind : Runtime.Method_Cache;

   procedure Publish_Diagnostics (Self : Godot.GDScriptWorkspace.GDScriptWorkspace; Path : Godot.GString) is
   begin
      Runtime.Call (Publish_Diagnostics_Bind, "GDScriptWorkspace", "publish_diagnostics", 83702148,
         Godot.Handle (Self), [Path.Value.Native'Address], System.Null_Address);
   end Publish_Diagnostics;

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
         Class := Registry.New_Class (Name, "GDScriptWorkspace", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GDScriptWorkspace", Godot.GDScriptWorkspace.GDScriptWorkspace'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.GDScriptWorkspace;
