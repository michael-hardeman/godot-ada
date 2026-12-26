--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.EditorExportPlatformMacOS is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorExportPlatformMacOS.EditorExportPlatformMacOS do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorExportPlatformMacOS'Class is
   begin
      return EditorExportPlatformMacOS'Class (Runtime.Construct_Object ("EditorExportPlatformMacOS",
        EditorExportPlatformMacOS'Tag));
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
      Runtime.Register_Class ("EditorExportPlatformMacOS",
        Godot.EditorExportPlatformMacOS.EditorExportPlatformMacOS'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.EditorExportPlatformMacOS;
