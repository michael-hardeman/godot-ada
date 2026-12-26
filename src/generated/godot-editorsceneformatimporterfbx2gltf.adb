--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with System;
with Godot.Virtuals.EditorSceneFormatImporter;

package body Godot.EditorSceneFormatImporterFBX2GLTF is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorSceneFormatImporterFBX2GLTF.EditorSceneFormatImporterFBX2GLTF do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorSceneFormatImporterFBX2GLTF'Class is
   begin
      return EditorSceneFormatImporterFBX2GLTF'Class (Runtime.Construct_Object ("EditorSceneFormatImporterFBX2GLTF",
        EditorSceneFormatImporterFBX2GLTF'Tag));
   end Create;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Extensions_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Extensions;
      procedure Get_Extensions_Thunk
        is new Godot.Virtuals.EditorSceneFormatImporter.Get_Extensions
          (Extended, Get_Extensions_Callback);
      Import_Scene_Callback :
        access function
          (Self    : in out Extended;
           Path    : Godot.GString;
           Flags   : Interfaces.Unsigned_32;
           Options : Godot.Dictionary)
          return Godot.Object.Object'Class := Import_Scene;
      procedure Import_Scene_Thunk
        is new Godot.Virtuals.EditorSceneFormatImporter.Import_Scene
          (Extended, Import_Scene_Callback);
      Get_Import_Options_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Get_Import_Options;
      procedure Get_Import_Options_Thunk
        is new Godot.Virtuals.EditorSceneFormatImporter.Get_Import_Options
          (Extended, Get_Import_Options_Callback);
      Get_Option_Visibility_Callback :
        access function
          (Self          : in out Extended;
           Path          : Godot.GString;
           For_Animation : Boolean;
           Option        : Godot.GString)
          return Godot.Variant := Get_Option_Visibility;
      procedure Get_Option_Visibility_Thunk
        is new Godot.Virtuals.EditorSceneFormatImporter.Get_Option_Visibility
          (Extended, Get_Option_Visibility_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Get_Extensions /= null then
            Shared.Add_Virtual ("_get_extensions", Get_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Import_Scene /= null then
            Shared.Add_Virtual ("_import_scene", Import_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Import_Options /= null then
            Shared.Add_Virtual ("_get_import_options", Get_Import_Options_Thunk'Unrestricted_Access);
         end if;
         if Get_Option_Visibility /= null then
            Shared.Add_Virtual ("_get_option_visibility", Get_Option_Visibility_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorSceneFormatImporterFBX2GLTF",
        Godot.EditorSceneFormatImporterFBX2GLTF.EditorSceneFormatImporterFBX2GLTF'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.EditorSceneFormatImporterFBX2GLTF;
