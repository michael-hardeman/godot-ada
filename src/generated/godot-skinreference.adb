--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Skin;
with Interfaces;
with System;

package body Godot.SkinReference is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SkinReference.SkinReference do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Get_Skeleton_Bind : Runtime.Method_Cache;

   function Get_Skeleton (Self : Godot.SkinReference.SkinReference) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Skeleton_Bind, "SkinReference", "get_skeleton", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Skeleton;

   Get_Skin_Bind : Runtime.Method_Cache;

   function Get_Skin (Self : Godot.SkinReference.SkinReference) return Godot.Skin.Skin'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Skin_Bind, "SkinReference", "get_skin", 2074563878, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Skin.Skin'Class (Runtime.Wrap (Result, Godot.Skin.Skin'Tag, Owned => True));
   end Get_Skin;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("SkinReference", Godot.SkinReference.SkinReference'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.SkinReference;
