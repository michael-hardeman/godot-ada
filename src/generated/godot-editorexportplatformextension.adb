--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorExportPreset;
with Godot.Runtime;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.EditorExportPlatformExtension;

package body Godot.EditorExportPlatformExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorExportPlatformExtension.EditorExportPlatformExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorExportPlatformExtension'Class is
   begin
      return EditorExportPlatformExtension'Class (Runtime.Construct_Object ("EditorExportPlatformExtension",
        EditorExportPlatformExtension'Tag));
   end Create;

   Set_Config_Error_Bind : Runtime.Method_Cache;

   procedure Set_Config_Error
     (Self       : Godot.EditorExportPlatformExtension.EditorExportPlatformExtension;
      Error_Text : Godot.GString) is
   begin
      Runtime.Call (Set_Config_Error_Bind, "EditorExportPlatformExtension", "set_config_error", 3089850668,
         Runtime.Not_Null (Godot.Handle (Self)), [Error_Text.Value.Native'Address], System.Null_Address);
   end Set_Config_Error;

   Get_Config_Error_Bind : Runtime.Method_Cache;

   function Get_Config_Error
     (Self : Godot.EditorExportPlatformExtension.EditorExportPlatformExtension) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Config_Error_Bind, "EditorExportPlatformExtension", "get_config_error", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Config_Error;

   Set_Config_Missing_Templates_Bind : Runtime.Method_Cache;

   procedure Set_Config_Missing_Templates
     (Self              : Godot.EditorExportPlatformExtension.EditorExportPlatformExtension;
      Missing_Templates : Boolean) is
      Missing_Templates_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Missing_Templates);
   begin
      Runtime.Call (Set_Config_Missing_Templates_Bind, "EditorExportPlatformExtension",
         "set_config_missing_templates", 1695273946, Runtime.Not_Null (Godot.Handle (Self)),
         [Missing_Templates_Argument'Address], System.Null_Address);
   end Set_Config_Missing_Templates;

   Get_Config_Missing_Templates_Bind : Runtime.Method_Cache;

   function Get_Config_Missing_Templates
     (Self : Godot.EditorExportPlatformExtension.EditorExportPlatformExtension) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Config_Missing_Templates_Bind, "EditorExportPlatformExtension",
         "get_config_missing_templates", 36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Get_Config_Missing_Templates;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Preset_Features_Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class)
          return Godot.PackedStringArray := Get_Preset_Features;
      procedure Get_Preset_Features_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Preset_Features
          (Extended, Get_Preset_Features_Callback);
      Is_Executable_Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Boolean := Is_Executable;
      procedure Is_Executable_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Is_Executable
          (Extended, Is_Executable_Callback);
      Get_Export_Options_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Export_Options;
      procedure Get_Export_Options_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Export_Options
          (Extended, Get_Export_Options_Callback);
      Should_Update_Export_Options_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Should_Update_Export_Options;
      procedure Should_Update_Export_Options_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Should_Update_Export_Options
          (Extended, Should_Update_Export_Options_Callback);
      Get_Export_Option_Visibility_Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Option : Godot.GString)
          return Boolean := Get_Export_Option_Visibility;
      procedure Get_Export_Option_Visibility_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Export_Option_Visibility
          (Extended, Get_Export_Option_Visibility_Callback);
      Get_Export_Option_Warning_Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Option : Godot.StringName)
          return Godot.GString := Get_Export_Option_Warning;
      procedure Get_Export_Option_Warning_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Export_Option_Warning
          (Extended, Get_Export_Option_Warning_Callback);
      Get_Os_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Os_Name;
      procedure Get_Os_Name_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Os_Name
          (Extended, Get_Os_Name_Callback);
      Get_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Name;
      procedure Get_Name_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Name
          (Extended, Get_Name_Callback);
      Get_Logo_Callback :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class := Get_Logo;
      procedure Get_Logo_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Logo
          (Extended, Get_Logo_Callback);
      Poll_Export_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Poll_Export;
      procedure Poll_Export_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Poll_Export
          (Extended, Poll_Export_Callback);
      Get_Options_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Options_Count;
      procedure Get_Options_Count_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Options_Count
          (Extended, Get_Options_Count_Callback);
      Get_Options_Tooltip_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Options_Tooltip;
      procedure Get_Options_Tooltip_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Options_Tooltip
          (Extended, Get_Options_Tooltip_Callback);
      Get_Option_Icon_Callback :
        access function
          (Self   : in out Extended;
           Device : Integer)
          return Godot.Texture2D.Texture2D'Class := Get_Option_Icon;
      procedure Get_Option_Icon_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Option_Icon
          (Extended, Get_Option_Icon_Callback);
      Get_Option_Label_Callback :
        access function
          (Self   : in out Extended;
           Device : Integer)
          return Godot.GString := Get_Option_Label;
      procedure Get_Option_Label_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Option_Label
          (Extended, Get_Option_Label_Callback);
      Get_Option_Tooltip_Callback :
        access function
          (Self   : in out Extended;
           Device : Integer)
          return Godot.GString := Get_Option_Tooltip;
      procedure Get_Option_Tooltip_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Option_Tooltip
          (Extended, Get_Option_Tooltip_Callback);
      Get_Device_Architecture_Callback :
        access function
          (Self   : in out Extended;
           Device : Integer)
          return Godot.GString := Get_Device_Architecture;
      procedure Get_Device_Architecture_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Device_Architecture
          (Extended, Get_Device_Architecture_Callback);
      Cleanup_Callback :
        access procedure
          (Self : in out Extended) := Cleanup;
      procedure Cleanup_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Cleanup
          (Extended, Cleanup_Callback);
      Run_Callback :
        access function
          (Self        : in out Extended;
           Preset      : Godot.EditorExportPreset.EditorExportPreset'Class;
           Device      : Integer;
           Debug_Flags : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := Run;
      procedure Run_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Run
          (Extended, Run_Callback);
      Get_Run_Icon_Callback :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class := Get_Run_Icon;
      procedure Get_Run_Icon_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Run_Icon
          (Extended, Get_Run_Icon_Callback);
      Can_Export_Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean)
          return Boolean := Can_Export;
      procedure Can_Export_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Can_Export
          (Extended, Can_Export_Callback);
      Has_Valid_Export_Configuration_Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean)
          return Boolean := Has_Valid_Export_Configuration;
      procedure Has_Valid_Export_Configuration_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Has_Valid_Export_Configuration
          (Extended, Has_Valid_Export_Configuration_Callback);
      Has_Valid_Project_Configuration_Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class)
          return Boolean := Has_Valid_Project_Configuration;
      procedure Has_Valid_Project_Configuration_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Has_Valid_Project_Configuration
          (Extended, Has_Valid_Project_Configuration_Callback);
      Get_Binary_Extensions_Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class)
          return Godot.PackedStringArray := Get_Binary_Extensions;
      procedure Get_Binary_Extensions_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Binary_Extensions
          (Extended, Get_Binary_Extensions_Callback);
      Export_Project_Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean;
           Path   : Godot.GString;
           Flags  : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := Export_Project;
      procedure Export_Project_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Export_Project
          (Extended, Export_Project_Callback);
      Export_Pack_Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean;
           Path   : Godot.GString;
           Flags  : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := Export_Pack;
      procedure Export_Pack_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Export_Pack
          (Extended, Export_Pack_Callback);
      Export_Zip_Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean;
           Path   : Godot.GString;
           Flags  : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := Export_Zip;
      procedure Export_Zip_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Export_Zip
          (Extended, Export_Zip_Callback);
      Export_Pack_Patch_Callback :
        access function
          (Self    : in out Extended;
           Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug   : Boolean;
           Path    : Godot.GString;
           Patches : Godot.PackedStringArray;
           Flags   : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := Export_Pack_Patch;
      procedure Export_Pack_Patch_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Export_Pack_Patch
          (Extended, Export_Pack_Patch_Callback);
      Export_Zip_Patch_Callback :
        access function
          (Self    : in out Extended;
           Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug   : Boolean;
           Path    : Godot.GString;
           Patches : Godot.PackedStringArray;
           Flags   : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := Export_Zip_Patch;
      procedure Export_Zip_Patch_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Export_Zip_Patch
          (Extended, Export_Zip_Patch_Callback);
      Get_Platform_Features_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Platform_Features;
      procedure Get_Platform_Features_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Platform_Features
          (Extended, Get_Platform_Features_Callback);
      Get_Debug_Protocol_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Debug_Protocol;
      procedure Get_Debug_Protocol_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Get_Debug_Protocol
          (Extended, Get_Debug_Protocol_Callback);
      Initialize_Callback :
        access procedure
          (Self : in out Extended) := Initialize;
      procedure Initialize_Thunk
        is new Godot.Virtuals.EditorExportPlatformExtension.Initialize
          (Extended, Initialize_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorExportPlatformExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Preset_Features /= null then
            Registry.Add_Virtual (Class, "_get_preset_features", Get_Preset_Features_Thunk'Unrestricted_Access);
         end if;
         if Is_Executable /= null then
            Registry.Add_Virtual (Class, "_is_executable", Is_Executable_Thunk'Unrestricted_Access);
         end if;
         if Get_Export_Options /= null then
            Registry.Add_Virtual (Class, "_get_export_options", Get_Export_Options_Thunk'Unrestricted_Access);
         end if;
         if Should_Update_Export_Options /= null then
            Registry.Add_Virtual (Class, "_should_update_export_options",
              Should_Update_Export_Options_Thunk'Unrestricted_Access);
         end if;
         if Get_Export_Option_Visibility /= null then
            Registry.Add_Virtual (Class, "_get_export_option_visibility",
              Get_Export_Option_Visibility_Thunk'Unrestricted_Access);
         end if;
         if Get_Export_Option_Warning /= null then
            Registry.Add_Virtual (Class, "_get_export_option_warning",
              Get_Export_Option_Warning_Thunk'Unrestricted_Access);
         end if;
         if Get_Os_Name /= null then
            Registry.Add_Virtual (Class, "_get_os_name", Get_Os_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Name /= null then
            Registry.Add_Virtual (Class, "_get_name", Get_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Logo /= null then
            Registry.Add_Virtual (Class, "_get_logo", Get_Logo_Thunk'Unrestricted_Access);
         end if;
         if Poll_Export /= null then
            Registry.Add_Virtual (Class, "_poll_export", Poll_Export_Thunk'Unrestricted_Access);
         end if;
         if Get_Options_Count /= null then
            Registry.Add_Virtual (Class, "_get_options_count", Get_Options_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Options_Tooltip /= null then
            Registry.Add_Virtual (Class, "_get_options_tooltip", Get_Options_Tooltip_Thunk'Unrestricted_Access);
         end if;
         if Get_Option_Icon /= null then
            Registry.Add_Virtual (Class, "_get_option_icon", Get_Option_Icon_Thunk'Unrestricted_Access);
         end if;
         if Get_Option_Label /= null then
            Registry.Add_Virtual (Class, "_get_option_label", Get_Option_Label_Thunk'Unrestricted_Access);
         end if;
         if Get_Option_Tooltip /= null then
            Registry.Add_Virtual (Class, "_get_option_tooltip", Get_Option_Tooltip_Thunk'Unrestricted_Access);
         end if;
         if Get_Device_Architecture /= null then
            Registry.Add_Virtual (Class, "_get_device_architecture", Get_Device_Architecture_Thunk'Unrestricted_Access);
         end if;
         if Cleanup /= null then
            Registry.Add_Virtual (Class, "_cleanup", Cleanup_Thunk'Unrestricted_Access);
         end if;
         if Run /= null then
            Registry.Add_Virtual (Class, "_run", Run_Thunk'Unrestricted_Access);
         end if;
         if Get_Run_Icon /= null then
            Registry.Add_Virtual (Class, "_get_run_icon", Get_Run_Icon_Thunk'Unrestricted_Access);
         end if;
         if Can_Export /= null then
            Registry.Add_Virtual (Class, "_can_export", Can_Export_Thunk'Unrestricted_Access);
         end if;
         if Has_Valid_Export_Configuration /= null then
            Registry.Add_Virtual (Class, "_has_valid_export_configuration",
              Has_Valid_Export_Configuration_Thunk'Unrestricted_Access);
         end if;
         if Has_Valid_Project_Configuration /= null then
            Registry.Add_Virtual (Class, "_has_valid_project_configuration",
              Has_Valid_Project_Configuration_Thunk'Unrestricted_Access);
         end if;
         if Get_Binary_Extensions /= null then
            Registry.Add_Virtual (Class, "_get_binary_extensions", Get_Binary_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Export_Project /= null then
            Registry.Add_Virtual (Class, "_export_project", Export_Project_Thunk'Unrestricted_Access);
         end if;
         if Export_Pack /= null then
            Registry.Add_Virtual (Class, "_export_pack", Export_Pack_Thunk'Unrestricted_Access);
         end if;
         if Export_Zip /= null then
            Registry.Add_Virtual (Class, "_export_zip", Export_Zip_Thunk'Unrestricted_Access);
         end if;
         if Export_Pack_Patch /= null then
            Registry.Add_Virtual (Class, "_export_pack_patch", Export_Pack_Patch_Thunk'Unrestricted_Access);
         end if;
         if Export_Zip_Patch /= null then
            Registry.Add_Virtual (Class, "_export_zip_patch", Export_Zip_Patch_Thunk'Unrestricted_Access);
         end if;
         if Get_Platform_Features /= null then
            Registry.Add_Virtual (Class, "_get_platform_features", Get_Platform_Features_Thunk'Unrestricted_Access);
         end if;
         if Get_Debug_Protocol /= null then
            Registry.Add_Virtual (Class, "_get_debug_protocol", Get_Debug_Protocol_Thunk'Unrestricted_Access);
         end if;
         if Initialize /= null then
            Registry.Add_Virtual (Class, "_initialize", Initialize_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorExportPlatformExtension",
        Godot.EditorExportPlatformExtension.EditorExportPlatformExtension'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.EditorExportPlatformExtension;
