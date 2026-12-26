--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RDPipelineShader;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      return RDHitGroup'Class (Runtime.Construct_Object ("RDHitGroup", RDHitGroup'Tag, Counted => True));
   end Create;

   Set_Closest_Hit_Shader_Bind : Runtime.Method_Cache;

   procedure Set_Closest_Hit_Shader
     (Self     : Godot.RDHitGroup.RDHitGroup;
      P_Member : Godot.RDPipelineShader.RDPipelineShader'Class) is
      P_Member_Argument : aliased constant System.Address := Godot.Handle (P_Member);
   begin
      Runtime.Call (Set_Closest_Hit_Shader_Bind, "RDHitGroup", "set_closest_hit_shader", 2556777288,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Closest_Hit_Shader;

   Get_Closest_Hit_Shader_Bind : Runtime.Method_Cache;

   function Get_Closest_Hit_Shader
     (Self : Godot.RDHitGroup.RDHitGroup) return Godot.RDPipelineShader.RDPipelineShader'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Closest_Hit_Shader_Bind, "RDHitGroup", "get_closest_hit_shader", 2937716847,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RDPipelineShader.RDPipelineShader'Class (Runtime.Wrap (Result,
         Godot.RDPipelineShader.RDPipelineShader'Tag, Counted => True, Owned => True));
   end Get_Closest_Hit_Shader;

   Set_Any_Hit_Shader_Bind : Runtime.Method_Cache;

   procedure Set_Any_Hit_Shader
     (Self     : Godot.RDHitGroup.RDHitGroup;
      P_Member : Godot.RDPipelineShader.RDPipelineShader'Class) is
      P_Member_Argument : aliased constant System.Address := Godot.Handle (P_Member);
   begin
      Runtime.Call (Set_Any_Hit_Shader_Bind, "RDHitGroup", "set_any_hit_shader", 2556777288, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Any_Hit_Shader;

   Get_Any_Hit_Shader_Bind : Runtime.Method_Cache;

   function Get_Any_Hit_Shader
     (Self : Godot.RDHitGroup.RDHitGroup) return Godot.RDPipelineShader.RDPipelineShader'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Any_Hit_Shader_Bind, "RDHitGroup", "get_any_hit_shader", 2937716847, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RDPipelineShader.RDPipelineShader'Class (Runtime.Wrap (Result,
         Godot.RDPipelineShader.RDPipelineShader'Tag, Counted => True, Owned => True));
   end Get_Any_Hit_Shader;

   Set_Intersection_Shader_Bind : Runtime.Method_Cache;

   procedure Set_Intersection_Shader
     (Self     : Godot.RDHitGroup.RDHitGroup;
      P_Member : Godot.RDPipelineShader.RDPipelineShader'Class) is
      P_Member_Argument : aliased constant System.Address := Godot.Handle (P_Member);
   begin
      Runtime.Call (Set_Intersection_Shader_Bind, "RDHitGroup", "set_intersection_shader", 2556777288,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Intersection_Shader;

   Get_Intersection_Shader_Bind : Runtime.Method_Cache;

   function Get_Intersection_Shader
     (Self : Godot.RDHitGroup.RDHitGroup) return Godot.RDPipelineShader.RDPipelineShader'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Intersection_Shader_Bind, "RDHitGroup", "get_intersection_shader", 2937716847,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RDPipelineShader.RDPipelineShader'Class (Runtime.Wrap (Result,
         Godot.RDPipelineShader.RDPipelineShader'Tag, Counted => True, Owned => True));
   end Get_Intersection_Shader;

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
         Class := Registry.New_Class (Name, "RDHitGroup", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDHitGroup", Godot.RDHitGroup.RDHitGroup'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RDHitGroup;
