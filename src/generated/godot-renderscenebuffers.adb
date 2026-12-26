--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderSceneBuffersConfiguration;
with Godot.Runtime;
with Interfaces;
with System;

package body Godot.RenderSceneBuffers is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RenderSceneBuffers.RenderSceneBuffers do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Configure_Bind : Runtime.Method_Cache;

   procedure Configure
     (Self   : Godot.RenderSceneBuffers.RenderSceneBuffers;
      Config : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration'Class) is
      Config_Argument : aliased constant System.Address := Godot.Handle (Config);
   begin
      Runtime.Call (Configure_Bind, "RenderSceneBuffers", "configure", 3072623270,
         Runtime.Not_Null (Godot.Handle (Self)), [Config_Argument'Address], System.Null_Address);
   end Configure;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RenderSceneBuffers", Godot.RenderSceneBuffers.RenderSceneBuffers'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.RenderSceneBuffers;
