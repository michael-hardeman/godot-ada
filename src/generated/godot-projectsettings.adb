--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ProjectSettings is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ProjectSettings.ProjectSettings do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return ProjectSettings is
   begin
      return ProjectSettings (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "ProjectSettings"),
        ProjectSettings'Tag, Counted => False, Owned => False));
   end Singleton;

   function Create return ProjectSettings'Class is
   begin
      return ProjectSettings'Class (Runtime.Construct_Object ("ProjectSettings", ProjectSettings'Tag,
        Counted => False));
   end Create;

   Has_Setting_Bind : Runtime.Method_Cache;

   function Has_Setting (Self : Godot.ProjectSettings.ProjectSettings; Name : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Setting_Bind, "ProjectSettings", "has_setting", 3927539163, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Setting;

   Set_Setting_Bind : Runtime.Method_Cache;

   procedure Set_Setting
     (Self  : Godot.ProjectSettings.ProjectSettings;
      Name  : Godot.GString;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Set_Setting_Bind, "ProjectSettings", "set_setting", 402577236, Godot.Handle (Self),
         [Name.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Set_Setting;

   Get_Setting_Bind : Runtime.Method_Cache;

   function Get_Setting
     (Self          : Godot.ProjectSettings.ProjectSettings;
      Name          : Godot.GString;
      Default_Value : Godot.Variant := Godot.NIL) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Setting_Bind, "ProjectSettings", "get_setting", 223050753, Godot.Handle (Self),
         [Name.Value.Native'Address, Default_Value.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Setting;

   Get_Setting_With_Override_Bind : Runtime.Method_Cache;

   function Get_Setting_With_Override
     (Self : Godot.ProjectSettings.ProjectSettings;
      Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Setting_With_Override_Bind, "ProjectSettings", "get_setting_with_override", 2760726917,
         Godot.Handle (Self), [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Setting_With_Override;

   Get_Global_Class_List_Bind : Runtime.Method_Cache;

   function Get_Global_Class_List (Self : Godot.ProjectSettings.ProjectSettings) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Global_Class_List_Bind, "ProjectSettings", "get_global_class_list", 2915620761,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Global_Class_List;

   Get_Setting_With_Override_And_Custom_Features_Bind : Runtime.Method_Cache;

   function Get_Setting_With_Override_And_Custom_Features
     (Self     : Godot.ProjectSettings.ProjectSettings;
      Name     : Godot.StringName;
      Features : Godot.PackedStringArray) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Setting_With_Override_And_Custom_Features_Bind, "ProjectSettings",
         "get_setting_with_override_and_custom_features", 2434817427, Godot.Handle (Self), [Name.Value.Native'Address,
         Features.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Setting_With_Override_And_Custom_Features;

   Set_Order_Bind : Runtime.Method_Cache;

   procedure Set_Order
     (Self     : Godot.ProjectSettings.ProjectSettings;
      Name     : Godot.GString;
      Position : Integer) is
      Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Position);
   begin
      Runtime.Call (Set_Order_Bind, "ProjectSettings", "set_order", 2956805083, Godot.Handle (Self),
         [Name.Value.Native'Address, Position_Argument'Address], System.Null_Address);
   end Set_Order;

   Get_Order_Bind : Runtime.Method_Cache;

   function Get_Order (Self : Godot.ProjectSettings.ProjectSettings; Name : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Order_Bind, "ProjectSettings", "get_order", 1321353865, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Get_Order;

   Set_Initial_Value_Bind : Runtime.Method_Cache;

   procedure Set_Initial_Value
     (Self  : Godot.ProjectSettings.ProjectSettings;
      Name  : Godot.GString;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Set_Initial_Value_Bind, "ProjectSettings", "set_initial_value", 402577236, Godot.Handle (Self),
         [Name.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Set_Initial_Value;

   Set_As_Basic_Bind : Runtime.Method_Cache;

   procedure Set_As_Basic
     (Self  : Godot.ProjectSettings.ProjectSettings;
      Name  : Godot.GString;
      Basic : Boolean) is
      Basic_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Basic);
   begin
      Runtime.Call (Set_As_Basic_Bind, "ProjectSettings", "set_as_basic", 2678287736, Godot.Handle (Self),
         [Name.Value.Native'Address, Basic_Argument'Address], System.Null_Address);
   end Set_As_Basic;

   Set_As_Internal_Bind : Runtime.Method_Cache;

   procedure Set_As_Internal
     (Self     : Godot.ProjectSettings.ProjectSettings;
      Name     : Godot.GString;
      Internal : Boolean) is
      Internal_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Internal);
   begin
      Runtime.Call (Set_As_Internal_Bind, "ProjectSettings", "set_as_internal", 2678287736, Godot.Handle (Self),
         [Name.Value.Native'Address, Internal_Argument'Address], System.Null_Address);
   end Set_As_Internal;

   Add_Property_Info_Bind : Runtime.Method_Cache;

   procedure Add_Property_Info (Self : Godot.ProjectSettings.ProjectSettings; Hint : Godot.Dictionary) is
   begin
      Runtime.Call (Add_Property_Info_Bind, "ProjectSettings", "add_property_info", 4155329257, Godot.Handle (Self),
         [Hint.Value.Native'Address], System.Null_Address);
   end Add_Property_Info;

   Set_Restart_If_Changed_Bind : Runtime.Method_Cache;

   procedure Set_Restart_If_Changed
     (Self    : Godot.ProjectSettings.ProjectSettings;
      Name    : Godot.GString;
      Restart : Boolean) is
      Restart_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Restart);
   begin
      Runtime.Call (Set_Restart_If_Changed_Bind, "ProjectSettings", "set_restart_if_changed", 2678287736,
         Godot.Handle (Self), [Name.Value.Native'Address, Restart_Argument'Address], System.Null_Address);
   end Set_Restart_If_Changed;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.ProjectSettings.ProjectSettings; Name : Godot.GString) is
   begin
      Runtime.Call (Clear_Bind, "ProjectSettings", "clear", 83702148, Godot.Handle (Self),
         [Name.Value.Native'Address], System.Null_Address);
   end Clear;

   Localize_Path_Bind : Runtime.Method_Cache;

   function Localize_Path (Self : Godot.ProjectSettings.ProjectSettings; Path : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Localize_Path_Bind, "ProjectSettings", "localize_path", 3135753539, Godot.Handle (Self),
         [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Localize_Path;

   Globalize_Path_Bind : Runtime.Method_Cache;

   function Globalize_Path (Self : Godot.ProjectSettings.ProjectSettings; Path : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Globalize_Path_Bind, "ProjectSettings", "globalize_path", 3135753539, Godot.Handle (Self),
         [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Globalize_Path;

   Save_Bind : Runtime.Method_Cache;

   function Save (Self : Godot.ProjectSettings.ProjectSettings) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Bind, "ProjectSettings", "save", 166280745, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save;

   Load_Resource_Pack_Bind : Runtime.Method_Cache;

   function Load_Resource_Pack
     (Self          : Godot.ProjectSettings.ProjectSettings;
      Pack          : Godot.GString;
      Replace_Files : Boolean := True;
      Offset        : Integer := 0) return Boolean is
      Replace_Files_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Replace_Files);
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Load_Resource_Pack_Bind, "ProjectSettings", "load_resource_pack", 708980503, Godot.Handle (Self),
         [Pack.Value.Native'Address, Replace_Files_Argument'Address, Offset_Argument'Address], Result'Address);
      return Result /= 0;
   end Load_Resource_Pack;

   Save_Custom_Bind : Runtime.Method_Cache;

   function Save_Custom
     (Self : Godot.ProjectSettings.ProjectSettings;
      File : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Custom_Bind, "ProjectSettings", "save_custom", 166001499, Godot.Handle (Self),
         [File.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save_Custom;

   Get_Changed_Settings_Bind : Runtime.Method_Cache;

   function Get_Changed_Settings (Self : Godot.ProjectSettings.ProjectSettings) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Changed_Settings_Bind, "ProjectSettings", "get_changed_settings", 1139954409,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Changed_Settings;

   Check_Changed_Settings_In_Group_Bind : Runtime.Method_Cache;

   function Check_Changed_Settings_In_Group
     (Self           : Godot.ProjectSettings.ProjectSettings;
      Setting_Prefix : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Check_Changed_Settings_In_Group_Bind, "ProjectSettings", "check_changed_settings_in_group",
         3927539163, Godot.Handle (Self), [Setting_Prefix.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Check_Changed_Settings_In_Group;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "ProjectSettings", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ProjectSettings", Godot.ProjectSettings.ProjectSettings'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ProjectSettings;
