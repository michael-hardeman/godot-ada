--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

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
        ProjectSettings'Tag, Owned => False));
   end Singleton;

   function Create return ProjectSettings'Class is
   begin
      return ProjectSettings'Class (Runtime.Construct_Object ("ProjectSettings", ProjectSettings'Tag));
   end Create;

   Has_Setting_Bind : Runtime.Method_Cache;

   function Has_Setting (Self : Godot.ProjectSettings.ProjectSettings; Name : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Setting_Bind, "ProjectSettings", "has_setting", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Setting;

   Set_Setting_Bind : Runtime.Method_Cache;

   procedure Set_Setting
     (Self  : Godot.ProjectSettings.ProjectSettings;
      Name  : Godot.GString;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Set_Setting_Bind, "ProjectSettings", "set_setting", 402577236,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Set_Setting;

   Get_Setting_Bind : Runtime.Method_Cache;

   function Get_Setting
     (Self          : Godot.ProjectSettings.ProjectSettings;
      Name          : Godot.GString;
      Default_Value : Godot.Variant := Godot.NIL) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Setting_Bind, "ProjectSettings", "get_setting", 223050753,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Default_Value.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Setting;

   Get_Setting_With_Override_Bind : Runtime.Method_Cache;

   function Get_Setting_With_Override
     (Self : Godot.ProjectSettings.ProjectSettings;
      Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Setting_With_Override_Bind, "ProjectSettings", "get_setting_with_override", 2760726917,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Setting_With_Override;

   Get_Global_Class_List_Bind : Runtime.Method_Cache;

   function Get_Global_Class_List (Self : Godot.ProjectSettings.ProjectSettings) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Global_Class_List_Bind, "ProjectSettings", "get_global_class_list", 2915620761,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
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
         "get_setting_with_override_and_custom_features", 2434817427, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Features.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Setting_With_Override_And_Custom_Features;

   Set_Order_Bind : Runtime.Method_Cache;

   procedure Set_Order
     (Self     : Godot.ProjectSettings.ProjectSettings;
      Name     : Godot.GString;
      Position : Integer) is
      Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Position);
   begin
      Runtime.Call (Set_Order_Bind, "ProjectSettings", "set_order", 2956805083,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Position_Argument'Address],
         System.Null_Address);
   end Set_Order;

   Get_Order_Bind : Runtime.Method_Cache;

   function Get_Order (Self : Godot.ProjectSettings.ProjectSettings; Name : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Order_Bind, "ProjectSettings", "get_order", 1321353865,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Get_Order;

   Set_Initial_Value_Bind : Runtime.Method_Cache;

   procedure Set_Initial_Value
     (Self  : Godot.ProjectSettings.ProjectSettings;
      Name  : Godot.GString;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Set_Initial_Value_Bind, "ProjectSettings", "set_initial_value", 402577236,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Set_Initial_Value;

   Set_As_Basic_Bind : Runtime.Method_Cache;

   procedure Set_As_Basic
     (Self  : Godot.ProjectSettings.ProjectSettings;
      Name  : Godot.GString;
      Basic : Boolean) is
      Basic_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Basic);
   begin
      Runtime.Call (Set_As_Basic_Bind, "ProjectSettings", "set_as_basic", 2678287736,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Basic_Argument'Address],
         System.Null_Address);
   end Set_As_Basic;

   Set_As_Internal_Bind : Runtime.Method_Cache;

   procedure Set_As_Internal
     (Self     : Godot.ProjectSettings.ProjectSettings;
      Name     : Godot.GString;
      Internal : Boolean) is
      Internal_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Internal);
   begin
      Runtime.Call (Set_As_Internal_Bind, "ProjectSettings", "set_as_internal", 2678287736,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Internal_Argument'Address],
         System.Null_Address);
   end Set_As_Internal;

   Add_Property_Info_Bind : Runtime.Method_Cache;

   procedure Add_Property_Info (Self : Godot.ProjectSettings.ProjectSettings; Hint : Godot.Dictionary) is
   begin
      Runtime.Call (Add_Property_Info_Bind, "ProjectSettings", "add_property_info", 4155329257,
         Runtime.Not_Null (Godot.Handle (Self)), [Hint.Value.Native'Address], System.Null_Address);
   end Add_Property_Info;

   Set_Restart_If_Changed_Bind : Runtime.Method_Cache;

   procedure Set_Restart_If_Changed
     (Self    : Godot.ProjectSettings.ProjectSettings;
      Name    : Godot.GString;
      Restart : Boolean) is
      Restart_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Restart);
   begin
      Runtime.Call (Set_Restart_If_Changed_Bind, "ProjectSettings", "set_restart_if_changed", 2678287736,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Restart_Argument'Address],
         System.Null_Address);
   end Set_Restart_If_Changed;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.ProjectSettings.ProjectSettings; Name : Godot.GString) is
   begin
      Runtime.Call (Clear_Bind, "ProjectSettings", "clear", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], System.Null_Address);
   end Clear;

   Localize_Path_Bind : Runtime.Method_Cache;

   function Localize_Path (Self : Godot.ProjectSettings.ProjectSettings; Path : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Localize_Path_Bind, "ProjectSettings", "localize_path", 3135753539,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Localize_Path;

   Globalize_Path_Bind : Runtime.Method_Cache;

   function Globalize_Path (Self : Godot.ProjectSettings.ProjectSettings; Path : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Globalize_Path_Bind, "ProjectSettings", "globalize_path", 3135753539,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Globalize_Path;

   Save_Bind : Runtime.Method_Cache;

   function Save (Self : Godot.ProjectSettings.ProjectSettings) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Bind, "ProjectSettings", "save", 166280745, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save;

   procedure Save (Self : Godot.ProjectSettings.ProjectSettings) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Save (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ProjectSettings.save: " & Status_Of_Call'Image;
      end if;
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
      Runtime.Call (Load_Resource_Pack_Bind, "ProjectSettings", "load_resource_pack", 708980503,
         Runtime.Not_Null (Godot.Handle (Self)), [Pack.Value.Native'Address, Replace_Files_Argument'Address,
         Offset_Argument'Address], Result'Address);
      return Result /= 0;
   end Load_Resource_Pack;

   Save_Custom_Bind : Runtime.Method_Cache;

   function Save_Custom
     (Self : Godot.ProjectSettings.ProjectSettings;
      File : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Custom_Bind, "ProjectSettings", "save_custom", 166001499,
         Runtime.Not_Null (Godot.Handle (Self)), [File.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save_Custom;

   procedure Save_Custom (Self : Godot.ProjectSettings.ProjectSettings; File : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Save_Custom (Self => Self, File => File);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ProjectSettings.save_custom: " & Status_Of_Call'Image;
      end if;
   end Save_Custom;

   Get_Changed_Settings_Bind : Runtime.Method_Cache;

   function Get_Changed_Settings (Self : Godot.ProjectSettings.ProjectSettings) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Changed_Settings_Bind, "ProjectSettings", "get_changed_settings", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Changed_Settings;

   Check_Changed_Settings_In_Group_Bind : Runtime.Method_Cache;

   function Check_Changed_Settings_In_Group
     (Self           : Godot.ProjectSettings.ProjectSettings;
      Setting_Prefix : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Check_Changed_Settings_In_Group_Bind, "ProjectSettings", "check_changed_settings_in_group",
         3927539163, Runtime.Not_Null (Godot.Handle (Self)), [Setting_Prefix.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Check_Changed_Settings_In_Group;

   function Has_Setting (Name : Godot.GString) return Boolean is
   begin
      return Has_Setting (Singleton, Name => Name);
   end Has_Setting;

   procedure Set_Setting (Name : Godot.GString; Value : Godot.Variant) is
   begin
      Set_Setting (Singleton, Name => Name, Value => Value);
   end Set_Setting;

   function Get_Setting (Name : Godot.GString; Default_Value : Godot.Variant := Godot.NIL) return Godot.Variant is
   begin
      return Get_Setting (Singleton, Name => Name, Default_Value => Default_Value);
   end Get_Setting;

   function Get_Setting_With_Override (Name : Godot.StringName) return Godot.Variant is
   begin
      return Get_Setting_With_Override (Singleton, Name => Name);
   end Get_Setting_With_Override;

   function Get_Global_Class_List return Godot.GArray is
   begin
      return Get_Global_Class_List (Singleton);
   end Get_Global_Class_List;

   function Get_Setting_With_Override_And_Custom_Features
     (Name     : Godot.StringName;
      Features : Godot.PackedStringArray) return Godot.Variant is
   begin
      return Get_Setting_With_Override_And_Custom_Features (Singleton, Name => Name, Features => Features);
   end Get_Setting_With_Override_And_Custom_Features;

   procedure Set_Order (Name : Godot.GString; Position : Integer) is
   begin
      Set_Order (Singleton, Name => Name, Position => Position);
   end Set_Order;

   function Get_Order (Name : Godot.GString) return Integer is
   begin
      return Get_Order (Singleton, Name => Name);
   end Get_Order;

   procedure Set_Initial_Value (Name : Godot.GString; Value : Godot.Variant) is
   begin
      Set_Initial_Value (Singleton, Name => Name, Value => Value);
   end Set_Initial_Value;

   procedure Set_As_Basic (Name : Godot.GString; Basic : Boolean) is
   begin
      Set_As_Basic (Singleton, Name => Name, Basic => Basic);
   end Set_As_Basic;

   procedure Set_As_Internal (Name : Godot.GString; Internal : Boolean) is
   begin
      Set_As_Internal (Singleton, Name => Name, Internal => Internal);
   end Set_As_Internal;

   procedure Add_Property_Info (Hint : Godot.Dictionary) is
   begin
      Add_Property_Info (Singleton, Hint => Hint);
   end Add_Property_Info;

   procedure Set_Restart_If_Changed (Name : Godot.GString; Restart : Boolean) is
   begin
      Set_Restart_If_Changed (Singleton, Name => Name, Restart => Restart);
   end Set_Restart_If_Changed;

   procedure Clear (Name : Godot.GString) is
   begin
      Clear (Singleton, Name => Name);
   end Clear;

   function Localize_Path (Path : Godot.GString) return Godot.GString is
   begin
      return Localize_Path (Singleton, Path => Path);
   end Localize_Path;

   function Globalize_Path (Path : Godot.GString) return Godot.GString is
   begin
      return Globalize_Path (Singleton, Path => Path);
   end Globalize_Path;

   function Save return Godot.Global_Scope.Error is
   begin
      return Save (Singleton);
   end Save;

   procedure Save is
   begin
      Save (Singleton);
   end Save;

   function Load_Resource_Pack
     (Pack          : Godot.GString;
      Replace_Files : Boolean := True;
      Offset        : Integer := 0) return Boolean is
   begin
      return Load_Resource_Pack (Singleton, Pack => Pack, Replace_Files => Replace_Files, Offset => Offset);
   end Load_Resource_Pack;

   function Save_Custom (File : Godot.GString) return Godot.Global_Scope.Error is
   begin
      return Save_Custom (Singleton, File => File);
   end Save_Custom;

   procedure Save_Custom (File : Godot.GString) is
   begin
      Save_Custom (Singleton, File => File);
   end Save_Custom;

   function Get_Changed_Settings return Godot.PackedStringArray is
   begin
      return Get_Changed_Settings (Singleton);
   end Get_Changed_Settings;

   function Check_Changed_Settings_In_Group (Setting_Prefix : Godot.GString) return Boolean is
   begin
      return Check_Changed_Settings_In_Group (Singleton, Setting_Prefix => Setting_Prefix);
   end Check_Changed_Settings_In_Group;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ProjectSettings", Godot.ProjectSettings.ProjectSettings'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.ProjectSettings;
