--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.EditorExportPlatformWindows is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorExportPlatformWindows.EditorExportPlatformWindows do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorExportPlatformWindows'Class is
   begin
      return EditorExportPlatformWindows'Class (Runtime.Construct_Object ("EditorExportPlatformWindows",
        EditorExportPlatformWindows'Tag));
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
      Runtime.Register_Class ("EditorExportPlatformWindows",
        Godot.EditorExportPlatformWindows.EditorExportPlatformWindows'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.EditorExportPlatformWindows;
