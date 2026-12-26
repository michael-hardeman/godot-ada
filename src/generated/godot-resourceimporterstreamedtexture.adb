--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.ResourceImporter;

package body Godot.ResourceImporterStreamedTexture is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ResourceImporterStreamedTexture.ResourceImporterStreamedTexture do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ResourceImporterStreamedTexture'Class is
   begin
      return ResourceImporterStreamedTexture'Class (Runtime.Construct_Object ("ResourceImporterStreamedTexture",
        ResourceImporterStreamedTexture'Tag));
   end Create;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Build_Dependencies_Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.PackedStringArray := Get_Build_Dependencies;
      procedure Get_Build_Dependencies_Thunk
        is new Godot.Virtuals.ResourceImporter.Get_Build_Dependencies
          (Extended, Get_Build_Dependencies_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Get_Build_Dependencies /= null then
            Shared.Add_Virtual ("_get_build_dependencies", Get_Build_Dependencies_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ResourceImporterStreamedTexture",
        Godot.ResourceImporterStreamedTexture.ResourceImporterStreamedTexture'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.ResourceImporterStreamedTexture;
