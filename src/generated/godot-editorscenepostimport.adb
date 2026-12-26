--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.EditorScenePostImport;

package body Godot.EditorScenePostImport is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorScenePostImport.EditorScenePostImport do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorScenePostImport'Class is
   begin
      return EditorScenePostImport'Class (Runtime.Construct_Object ("EditorScenePostImport",
        EditorScenePostImport'Tag));
   end Create;

   Get_Source_File_Bind : Runtime.Method_Cache;

   function Get_Source_File (Self : Godot.EditorScenePostImport.EditorScenePostImport) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Source_File_Bind, "EditorScenePostImport", "get_source_file", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Source_File;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Post_Import_Callback :
        access function
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class)
          return Godot.Object.Object'Class := Post_Import;
      procedure Post_Import_Thunk
        is new Godot.Virtuals.EditorScenePostImport.Post_Import
          (Extended, Post_Import_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Post_Import /= null then
            Shared.Add_Virtual ("_post_import", Post_Import_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorScenePostImport", Godot.EditorScenePostImport.EditorScenePostImport'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.EditorScenePostImport;
