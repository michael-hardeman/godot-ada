--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      return FramebufferCacheRD'Class (Runtime.Construct_Object ("FramebufferCacheRD", FramebufferCacheRD'Tag,
        Counted => False));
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
         Class := Registry.New_Class (Name, "FramebufferCacheRD", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("FramebufferCacheRD", Godot.FramebufferCacheRD.FramebufferCacheRD'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.FramebufferCacheRD;
