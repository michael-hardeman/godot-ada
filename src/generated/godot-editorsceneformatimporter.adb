--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with System;
with Godot.Virtuals.EditorSceneFormatImporter;

package body Godot.EditorSceneFormatImporter is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorSceneFormatImporter.EditorSceneFormatImporter do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorSceneFormatImporter'Class is
   begin
      return EditorSceneFormatImporter'Class (Runtime.Construct_Object ("EditorSceneFormatImporter",
        EditorSceneFormatImporter'Tag));
   end Create;

   Add_Import_Option_Bind : Runtime.Method_Cache;

   procedure Add_Import_Option
     (Self  : Godot.EditorSceneFormatImporter.EditorSceneFormatImporter;
      Name  : Godot.GString;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Add_Import_Option_Bind, "EditorSceneFormatImporter", "add_import_option", 402577236,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Add_Import_Option;

   Add_Import_Option_Advanced_Bind : Runtime.Method_Cache;

   procedure Add_Import_Option_Advanced
     (Self          : Godot.EditorSceneFormatImporter.EditorSceneFormatImporter;
      Type_Value    : Godot.Variant_Type;
      Name          : Godot.GString;
      Default_Value : Godot.Variant;
      Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
      Hint_String   : Godot.GString := "";
      Usage_Flags   : Integer := 6) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Variant_Type'Enum_Rep (Type_Value);
      Hint_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.PropertyHint'Enum_Rep (Hint);
      Usage_Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Usage_Flags);
   begin
      Runtime.Call (Add_Import_Option_Advanced_Bind, "EditorSceneFormatImporter", "add_import_option_advanced",
         3674075649, Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address, Name.Value.Native'Address,
         Default_Value.Value.Native'Address, Hint_Argument'Address, Hint_String.Value.Native'Address,
         Usage_Flags_Argument'Address], System.Null_Address);
   end Add_Import_Option_Advanced;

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
      Runtime.Register_Class ("EditorSceneFormatImporter",
        Godot.EditorSceneFormatImporter.EditorSceneFormatImporter'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.EditorSceneFormatImporter;
