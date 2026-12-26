--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.RenderDataRD is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RenderDataRD.RenderDataRD do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RenderDataRD'Class is
   begin
      return RenderDataRD'Class (Runtime.Construct_Object ("RenderDataRD", RenderDataRD'Tag));
   end Create;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RenderDataRD", Godot.RenderDataRD.RenderDataRD'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.RenderDataRD;
