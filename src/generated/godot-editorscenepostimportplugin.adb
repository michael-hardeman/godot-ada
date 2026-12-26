--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node;
with Godot.Resource;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.EditorScenePostImportPlugin;

package body Godot.EditorScenePostImportPlugin is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorScenePostImportPlugin'Class is
   begin
      return EditorScenePostImportPlugin'Class (Runtime.Construct_Object ("EditorScenePostImportPlugin",
        EditorScenePostImportPlugin'Tag, Counted => True));
   end Create;

   Get_Option_Value_Bind : Runtime.Method_Cache;

   function Get_Option_Value
     (Self : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin;
      Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Option_Value_Bind, "EditorScenePostImportPlugin", "get_option_value", 2760726917,
         Godot.Handle (Self), [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Option_Value;

   Add_Import_Option_Bind : Runtime.Method_Cache;

   procedure Add_Import_Option
     (Self  : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin;
      Name  : Godot.GString;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Add_Import_Option_Bind, "EditorScenePostImportPlugin", "add_import_option", 402577236,
         Godot.Handle (Self), [Name.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Add_Import_Option;

   Add_Import_Option_Advanced_Bind : Runtime.Method_Cache;

   procedure Add_Import_Option_Advanced
     (Self          : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin;
      Type_Value    : Godot.Variant_Type;
      Name          : Godot.GString;
      Default_Value : Godot.Variant;
      Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
      Hint_String   : Godot.GString := +"";
      Usage_Flags   : Integer := 6) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Variant_Type'Enum_Rep (Type_Value);
      Hint_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.PropertyHint'Enum_Rep (Hint);
      Usage_Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Usage_Flags);
   begin
      Runtime.Call (Add_Import_Option_Advanced_Bind, "EditorScenePostImportPlugin", "add_import_option_advanced",
         3674075649, Godot.Handle (Self), [Type_Value_Argument'Address, Name.Value.Native'Address,
         Default_Value.Value.Native'Address, Hint_Argument'Address, Hint_String.Value.Native'Address,
         Usage_Flags_Argument'Address], System.Null_Address);
   end Add_Import_Option_Advanced;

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
      Get_Internal_Import_Options_Callback :
        access procedure
          (Self     : in out Extended;
           Category : Integer) := Get_Internal_Import_Options;
      procedure Get_Internal_Import_Options_Thunk
        is new Godot.Virtuals.EditorScenePostImportPlugin.Get_Internal_Import_Options
          (Extended, Get_Internal_Import_Options_Callback);
      Get_Internal_Option_Visibility_Callback :
        access function
          (Self          : in out Extended;
           Category      : Integer;
           For_Animation : Boolean;
           Option        : Godot.GString)
          return Godot.Variant := Get_Internal_Option_Visibility;
      procedure Get_Internal_Option_Visibility_Thunk
        is new Godot.Virtuals.EditorScenePostImportPlugin.Get_Internal_Option_Visibility
          (Extended, Get_Internal_Option_Visibility_Callback);
      Get_Internal_Option_Update_View_Required_Callback :
        access function
          (Self     : in out Extended;
           Category : Integer;
           Option   : Godot.GString)
          return Godot.Variant := Get_Internal_Option_Update_View_Required;
      procedure Get_Internal_Option_Update_View_Required_Thunk
        is new Godot.Virtuals.EditorScenePostImportPlugin.Get_Internal_Option_Update_View_Required
          (Extended, Get_Internal_Option_Update_View_Required_Callback);
      Internal_Process_Callback :
        access procedure
          (Self           : in out Extended;
           Category       : Integer;
           Base_Node      : Godot.Node.Node'Class;
           Node_Value     : Godot.Node.Node'Class;
           Resource_Value : Godot.Resource.Resource'Class) := Internal_Process;
      procedure Internal_Process_Thunk
        is new Godot.Virtuals.EditorScenePostImportPlugin.Internal_Process
          (Extended, Internal_Process_Callback);
      Get_Import_Options_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Get_Import_Options;
      procedure Get_Import_Options_Thunk
        is new Godot.Virtuals.EditorScenePostImportPlugin.Get_Import_Options
          (Extended, Get_Import_Options_Callback);
      Get_Option_Visibility_Callback :
        access function
          (Self          : in out Extended;
           Path          : Godot.GString;
           For_Animation : Boolean;
           Option        : Godot.GString)
          return Godot.Variant := Get_Option_Visibility;
      procedure Get_Option_Visibility_Thunk
        is new Godot.Virtuals.EditorScenePostImportPlugin.Get_Option_Visibility
          (Extended, Get_Option_Visibility_Callback);
      Pre_Process_Callback :
        access procedure
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class) := Pre_Process;
      procedure Pre_Process_Thunk
        is new Godot.Virtuals.EditorScenePostImportPlugin.Pre_Process
          (Extended, Pre_Process_Callback);
      Post_Process_Callback :
        access procedure
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class) := Post_Process;
      procedure Post_Process_Thunk
        is new Godot.Virtuals.EditorScenePostImportPlugin.Post_Process
          (Extended, Post_Process_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorScenePostImportPlugin", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Internal_Import_Options /= null then
            Registry.Add_Virtual (Class, "_get_internal_import_options",
              Get_Internal_Import_Options_Thunk'Unrestricted_Access);
         end if;
         if Get_Internal_Option_Visibility /= null then
            Registry.Add_Virtual (Class, "_get_internal_option_visibility",
              Get_Internal_Option_Visibility_Thunk'Unrestricted_Access);
         end if;
         if Get_Internal_Option_Update_View_Required /= null then
            Registry.Add_Virtual (Class, "_get_internal_option_update_view_required",
              Get_Internal_Option_Update_View_Required_Thunk'Unrestricted_Access);
         end if;
         if Internal_Process /= null then
            Registry.Add_Virtual (Class, "_internal_process", Internal_Process_Thunk'Unrestricted_Access);
         end if;
         if Get_Import_Options /= null then
            Registry.Add_Virtual (Class, "_get_import_options", Get_Import_Options_Thunk'Unrestricted_Access);
         end if;
         if Get_Option_Visibility /= null then
            Registry.Add_Virtual (Class, "_get_option_visibility", Get_Option_Visibility_Thunk'Unrestricted_Access);
         end if;
         if Pre_Process /= null then
            Registry.Add_Virtual (Class, "_pre_process", Pre_Process_Thunk'Unrestricted_Access);
         end if;
         if Post_Process /= null then
            Registry.Add_Virtual (Class, "_post_process", Post_Process_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorScenePostImportPlugin",
        Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EditorScenePostImportPlugin;
