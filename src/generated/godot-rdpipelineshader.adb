--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RDPipelineShader is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDPipelineShader.RDPipelineShader do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDPipelineShader'Class is
   begin
      return RDPipelineShader'Class (Runtime.Construct_Object ("RDPipelineShader", RDPipelineShader'Tag,
        Counted => True));
   end Create;

   Set_Shader_Bind : Runtime.Method_Cache;

   procedure Set_Shader (Self : Godot.RDPipelineShader.RDPipelineShader; P_Member : Godot.RID) is
      P_Member_Argument : aliased constant Godot.RID := P_Member;
   begin
      Runtime.Call (Set_Shader_Bind, "RDPipelineShader", "set_shader", 2722037293, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Shader;

   Get_Shader_Bind : Runtime.Method_Cache;

   function Get_Shader (Self : Godot.RDPipelineShader.RDPipelineShader) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Shader_Bind, "RDPipelineShader", "get_shader", 2944877500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Shader;

   Set_Specialization_Constants_Bind : Runtime.Method_Cache;

   procedure Set_Specialization_Constants
     (Self                     : Godot.RDPipelineShader.RDPipelineShader;
      Specialization_Constants : Godot.GArray) is
   begin
      Runtime.Call (Set_Specialization_Constants_Bind, "RDPipelineShader", "set_specialization_constants", 381264803,
         Godot.Handle (Self), [Specialization_Constants.Value.Native'Address], System.Null_Address);
   end Set_Specialization_Constants;

   Get_Specialization_Constants_Bind : Runtime.Method_Cache;

   function Get_Specialization_Constants (Self : Godot.RDPipelineShader.RDPipelineShader) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Specialization_Constants_Bind, "RDPipelineShader", "get_specialization_constants", 3995934104,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Specialization_Constants;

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
         Class := Registry.New_Class (Name, "RDPipelineShader", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDPipelineShader", Godot.RDPipelineShader.RDPipelineShader'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RDPipelineShader;
