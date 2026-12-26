--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;

package body Godot.FramebufferCacheRD is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.FramebufferCacheRD.FramebufferCacheRD do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return FramebufferCacheRD'Class is
   begin
      return FramebufferCacheRD'Class (Runtime.Construct_Object ("FramebufferCacheRD", FramebufferCacheRD'Tag));
   end Create;

   Get_Cache_Multipass_Bind : Runtime.Method_Cache;

   function Get_Cache_Multipass
     (Textures : Godot.GArray;
      Passes   : Godot.GArray;
      Views    : Interfaces.Unsigned_32) return Godot.RID is
      Views_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Views);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Cache_Multipass_Bind, "FramebufferCacheRD", "get_cache_multipass", 3437881813,
         System.Null_Address, [Textures.Value.Native'Address, Passes.Value.Native'Address, Views_Argument'Address],
         Result'Address);
      return Result;
   end Get_Cache_Multipass;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("FramebufferCacheRD", Godot.FramebufferCacheRD.FramebufferCacheRD'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.FramebufferCacheRD;
