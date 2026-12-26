--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RDShaderSource is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDShaderSource.RDShaderSource do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDShaderSource'Class is
   begin
      return RDShaderSource'Class (Runtime.Construct_Object ("RDShaderSource", RDShaderSource'Tag, Counted => True));
   end Create;

   Set_Stage_Source_Bind : Runtime.Method_Cache;

   procedure Set_Stage_Source
     (Self   : Godot.RDShaderSource.RDShaderSource;
      Stage  : Godot.RenderingDevice.ShaderStage;
      Source : Godot.GString) is
      Stage_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingDevice.ShaderStage'Enum_Rep (Stage);
   begin
      Runtime.Call (Set_Stage_Source_Bind, "RDShaderSource", "set_stage_source", 620821314, Godot.Handle (Self),
         [Stage_Argument'Address, Source.Value.Native'Address], System.Null_Address);
   end Set_Stage_Source;

   Get_Stage_Source_Bind : Runtime.Method_Cache;

   function Get_Stage_Source
     (Self  : Godot.RDShaderSource.RDShaderSource;
      Stage : Godot.RenderingDevice.ShaderStage) return Godot.GString is
      Stage_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingDevice.ShaderStage'Enum_Rep (Stage);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Stage_Source_Bind, "RDShaderSource", "get_stage_source", 3354920045, Godot.Handle (Self),
         [Stage_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Stage_Source;

   Set_Language_Bind : Runtime.Method_Cache;

   procedure Set_Language
     (Self     : Godot.RDShaderSource.RDShaderSource;
      Language : Godot.RenderingDevice.ShaderLanguage) is
      Language_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.ShaderLanguage'Enum_Rep (Language);
   begin
      Runtime.Call (Set_Language_Bind, "RDShaderSource", "set_language", 3422186742, Godot.Handle (Self),
         [Language_Argument'Address], System.Null_Address);
   end Set_Language;

   Get_Language_Bind : Runtime.Method_Cache;

   function Get_Language (Self : Godot.RDShaderSource.RDShaderSource) return Godot.RenderingDevice.ShaderLanguage is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Language_Bind, "RDShaderSource", "get_language", 1063538261, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.ShaderLanguage'Enum_Val (Result);
   end Get_Language;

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
         Class := Registry.New_Class (Name, "RDShaderSource", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDShaderSource", Godot.RDShaderSource.RDShaderSource'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RDShaderSource;
