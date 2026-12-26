--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RDPipelineShader;
with Godot.Runtime;
with Interfaces;
with System;

package body Godot.RDHitGroup is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDHitGroup.RDHitGroup do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDHitGroup'Class is
   begin
      return RDHitGroup'Class (Runtime.Construct_Object ("RDHitGroup", RDHitGroup'Tag));
   end Create;

   Set_Closest_Hit_Shader_Bind : Runtime.Method_Cache;

   procedure Set_Closest_Hit_Shader
     (Self     : Godot.RDHitGroup.RDHitGroup;
      P_Member : Godot.RDPipelineShader.RDPipelineShader'Class) is
      P_Member_Argument : aliased constant System.Address := Godot.Handle (P_Member);
   begin
      Runtime.Call (Set_Closest_Hit_Shader_Bind, "RDHitGroup", "set_closest_hit_shader", 2556777288,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Closest_Hit_Shader;

   Get_Closest_Hit_Shader_Bind : Runtime.Method_Cache;

   function Get_Closest_Hit_Shader
     (Self : Godot.RDHitGroup.RDHitGroup) return Godot.RDPipelineShader.RDPipelineShader'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Closest_Hit_Shader_Bind, "RDHitGroup", "get_closest_hit_shader", 2937716847,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RDPipelineShader.RDPipelineShader'Class (Runtime.Wrap (Result,
         Godot.RDPipelineShader.RDPipelineShader'Tag, Owned => True));
   end Get_Closest_Hit_Shader;

   Set_Any_Hit_Shader_Bind : Runtime.Method_Cache;

   procedure Set_Any_Hit_Shader
     (Self     : Godot.RDHitGroup.RDHitGroup;
      P_Member : Godot.RDPipelineShader.RDPipelineShader'Class) is
      P_Member_Argument : aliased constant System.Address := Godot.Handle (P_Member);
   begin
      Runtime.Call (Set_Any_Hit_Shader_Bind, "RDHitGroup", "set_any_hit_shader", 2556777288,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Any_Hit_Shader;

   Get_Any_Hit_Shader_Bind : Runtime.Method_Cache;

   function Get_Any_Hit_Shader
     (Self : Godot.RDHitGroup.RDHitGroup) return Godot.RDPipelineShader.RDPipelineShader'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Any_Hit_Shader_Bind, "RDHitGroup", "get_any_hit_shader", 2937716847,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RDPipelineShader.RDPipelineShader'Class (Runtime.Wrap (Result,
         Godot.RDPipelineShader.RDPipelineShader'Tag, Owned => True));
   end Get_Any_Hit_Shader;

   Set_Intersection_Shader_Bind : Runtime.Method_Cache;

   procedure Set_Intersection_Shader
     (Self     : Godot.RDHitGroup.RDHitGroup;
      P_Member : Godot.RDPipelineShader.RDPipelineShader'Class) is
      P_Member_Argument : aliased constant System.Address := Godot.Handle (P_Member);
   begin
      Runtime.Call (Set_Intersection_Shader_Bind, "RDHitGroup", "set_intersection_shader", 2556777288,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Intersection_Shader;

   Get_Intersection_Shader_Bind : Runtime.Method_Cache;

   function Get_Intersection_Shader
     (Self : Godot.RDHitGroup.RDHitGroup) return Godot.RDPipelineShader.RDPipelineShader'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Intersection_Shader_Bind, "RDHitGroup", "get_intersection_shader", 2937716847,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RDPipelineShader.RDPipelineShader'Class (Runtime.Wrap (Result,
         Godot.RDPipelineShader.RDPipelineShader'Tag, Owned => True));
   end Get_Intersection_Shader;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDHitGroup", Godot.RDHitGroup.RDHitGroup'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.RDHitGroup;
