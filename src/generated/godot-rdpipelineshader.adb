--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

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
      return RDPipelineShader'Class (Runtime.Construct_Object ("RDPipelineShader", RDPipelineShader'Tag));
   end Create;

   Set_Shader_Bind : Runtime.Method_Cache;

   procedure Set_Shader (Self : Godot.RDPipelineShader.RDPipelineShader; P_Member : Godot.RID) is
      P_Member_Argument : aliased constant Godot.RID := P_Member;
   begin
      Runtime.Call (Set_Shader_Bind, "RDPipelineShader", "set_shader", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Shader;

   Get_Shader_Bind : Runtime.Method_Cache;

   function Get_Shader (Self : Godot.RDPipelineShader.RDPipelineShader) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Shader_Bind, "RDPipelineShader", "get_shader", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Shader;

   Set_Specialization_Constants_Bind : Runtime.Method_Cache;

   procedure Set_Specialization_Constants
     (Self                     : Godot.RDPipelineShader.RDPipelineShader;
      Specialization_Constants : Godot.GArray) is
   begin
      Runtime.Call (Set_Specialization_Constants_Bind, "RDPipelineShader", "set_specialization_constants", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Specialization_Constants.Value.Native'Address], System.Null_Address);
   end Set_Specialization_Constants;

   Get_Specialization_Constants_Bind : Runtime.Method_Cache;

   function Get_Specialization_Constants (Self : Godot.RDPipelineShader.RDPipelineShader) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Specialization_Constants_Bind, "RDPipelineShader", "get_specialization_constants", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Specialization_Constants;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDPipelineShader", Godot.RDPipelineShader.RDPipelineShader'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.RDPipelineShader;
