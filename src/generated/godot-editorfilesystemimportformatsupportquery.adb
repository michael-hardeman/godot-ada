--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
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
        ("EditorFileSystemImportFormatSupportQuery", EditorFileSystemImportFormatSupportQuery'Tag, Counted => True));
   end Create;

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
         Class := Registry.New_Class (Name, "EditorFileSystemImportFormatSupportQuery",
           New_Instance'Unrestricted_Access, Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Is_Active /= null then
            Registry.Add_Virtual (Class, "_is_active", Is_Active_Thunk'Unrestricted_Access);
         end if;
         if Get_File_Extensions /= null then
            Registry.Add_Virtual (Class, "_get_file_extensions", Get_File_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Query /= null then
            Registry.Add_Virtual (Class, "_query", Query_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorFileSystemImportFormatSupportQuery",
        Godot.EditorFileSystemImportFormatSupportQuery.EditorFileSystemImportFormatSupportQuery'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EditorFileSystemImportFormatSupportQuery;
