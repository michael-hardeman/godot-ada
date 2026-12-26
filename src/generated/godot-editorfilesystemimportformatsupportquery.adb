--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.EditorFileSystemImportFormatSupportQuery;

package body Godot.EditorFileSystemImportFormatSupportQuery is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorFileSystemImportFormatSupportQuery.EditorFileSystemImportFormatSupportQuery do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorFileSystemImportFormatSupportQuery'Class is
   begin
      return EditorFileSystemImportFormatSupportQuery'Class (Runtime.Construct_Object
        ("EditorFileSystemImportFormatSupportQuery", EditorFileSystemImportFormatSupportQuery'Tag));
   end Create;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Is_Active_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Active;
      procedure Is_Active_Thunk
        is new Godot.Virtuals.EditorFileSystemImportFormatSupportQuery.Is_Active
          (Extended, Is_Active_Callback);
      Get_File_Extensions_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_File_Extensions;
      procedure Get_File_Extensions_Thunk
        is new Godot.Virtuals.EditorFileSystemImportFormatSupportQuery.Get_File_Extensions
          (Extended, Get_File_Extensions_Callback);
      Query_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Query;
      procedure Query_Thunk
        is new Godot.Virtuals.EditorFileSystemImportFormatSupportQuery.Query
          (Extended, Query_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Is_Active /= null then
            Shared.Add_Virtual ("_is_active", Is_Active_Thunk'Unrestricted_Access);
         end if;
         if Get_File_Extensions /= null then
            Shared.Add_Virtual ("_get_file_extensions", Get_File_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Query /= null then
            Shared.Add_Virtual ("_query", Query_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorFileSystemImportFormatSupportQuery",
        Godot.EditorFileSystemImportFormatSupportQuery.EditorFileSystemImportFormatSupportQuery'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.EditorFileSystemImportFormatSupportQuery;
