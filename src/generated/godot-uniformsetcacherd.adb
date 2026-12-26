--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;

package body Godot.UniformSetCacheRD is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.UniformSetCacheRD.UniformSetCacheRD do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return UniformSetCacheRD'Class is
   begin
      return UniformSetCacheRD'Class (Runtime.Construct_Object ("UniformSetCacheRD", UniformSetCacheRD'Tag));
   end Create;

   Get_Cache_Bind : Runtime.Method_Cache;

   function Get_Cache
     (Shader   : Godot.RID;
      Set      : Interfaces.Unsigned_32;
      Uniforms : Godot.GArray) return Godot.RID is
      Shader_Argument : aliased constant Godot.RID := Shader;
      Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Set);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Cache_Bind, "UniformSetCacheRD", "get_cache", 658571723, System.Null_Address,
         [Shader_Argument'Address, Set_Argument'Address, Uniforms.Value.Native'Address], Result'Address);
      return Result;
   end Get_Cache;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("UniformSetCacheRD", Godot.UniformSetCacheRD.UniformSetCacheRD'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.UniformSetCacheRD;
