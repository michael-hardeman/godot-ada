--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.EditorExportPlatformExtension is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Get_Preset_Features (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Preset_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self,
        Godot.EditorExportPreset.EditorExportPreset'Class (Runtime.Wrap (Preset_Value,
        Godot.EditorExportPreset.EditorExportPreset'Tag, Counted => True, Owned => False))));
   end Get_Preset_Features;

   procedure Is_Executable (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Is_Executable;

   procedure Get_Export_Options (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Export_Options;

   procedure Should_Update_Export_Options (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Should_Update_Export_Options;

   procedure Get_Export_Option_Visibility (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Preset_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self,
           Godot.EditorExportPreset.EditorExportPreset'Class (Runtime.Wrap (Preset_Value,
           Godot.EditorExportPreset.EditorExportPreset'Tag, Counted => True, Owned => False)),
           Godot.GString_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Get_Export_Option_Visibility;

   procedure Get_Export_Option_Warning (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Preset_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self,
        Godot.EditorExportPreset.EditorExportPreset'Class (Runtime.Wrap (Preset_Value,
        Godot.EditorExportPreset.EditorExportPreset'Tag, Counted => True, Owned => False)),
        Godot.StringName_At (Registry.Argument (Arguments, 2))));
   end Get_Export_Option_Warning;

   procedure Get_Os_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Os_Name;

   procedure Get_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Name;

   procedure Get_Logo (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.Texture2D.Texture2D'Class := Callback (Self);
      begin
         Stored := Godot.Handle (Value);
         if Stored /= System.Null_Address then
            Runtime.Reference (Stored);  --  The engine takes this reference.
         end if;
      end;
   end Get_Logo;

   procedure Poll_Export (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Poll_Export;

   procedure Get_Options_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Options_Count;

   procedure Get_Options_Tooltip (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Options_Tooltip;

   procedure Get_Option_Icon (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Device_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.Texture2D.Texture2D'Class := Callback (Self, Integer (Device_Value));
      begin
         Stored := Godot.Handle (Value);
         if Stored /= System.Null_Address then
            Runtime.Reference (Stored);  --  The engine takes this reference.
         end if;
      end;
   end Get_Option_Icon;

   procedure Get_Option_Label (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Device_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Integer (Device_Value)));
   end Get_Option_Label;

   procedure Get_Option_Tooltip (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Device_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Integer (Device_Value)));
   end Get_Option_Tooltip;

   procedure Get_Device_Architecture (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Device_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Integer (Device_Value)));
   end Get_Device_Architecture;

   procedure Cleanup (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Cleanup;

   procedure Run (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Preset_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Device_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Debug_Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.EditorExportPreset.EditorExportPreset'Class (Runtime.Wrap (Preset_Value,
           Godot.EditorExportPreset.EditorExportPreset'Tag, Counted => True, Owned => False)), Integer (Device_Value),
           Godot.EditorExportPlatform.DebugFlags (Runtime.To_Unsigned_64 (Debug_Flags_Value)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Run;

   procedure Get_Run_Icon (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.Texture2D.Texture2D'Class := Callback (Self);
      begin
         Stored := Godot.Handle (Value);
         if Stored /= System.Null_Address then
            Runtime.Reference (Stored);  --  The engine takes this reference.
         end if;
      end;
   end Get_Run_Icon;

   procedure Can_Export (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Preset_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Debug_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self,
           Godot.EditorExportPreset.EditorExportPreset'Class (Runtime.Wrap (Preset_Value,
           Godot.EditorExportPreset.EditorExportPreset'Tag, Counted => True, Owned => False)), Debug_Value /= 0);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Can_Export;

   procedure Has_Valid_Export_Configuration (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Preset_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Debug_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self,
           Godot.EditorExportPreset.EditorExportPreset'Class (Runtime.Wrap (Preset_Value,
           Godot.EditorExportPreset.EditorExportPreset'Tag, Counted => True, Owned => False)), Debug_Value /= 0);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Has_Valid_Export_Configuration;

   procedure Has_Valid_Project_Configuration (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Preset_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self,
           Godot.EditorExportPreset.EditorExportPreset'Class (Runtime.Wrap (Preset_Value,
           Godot.EditorExportPreset.EditorExportPreset'Tag, Counted => True, Owned => False)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Has_Valid_Project_Configuration;

   procedure Get_Binary_Extensions (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Preset_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self,
        Godot.EditorExportPreset.EditorExportPreset'Class (Runtime.Wrap (Preset_Value,
        Godot.EditorExportPreset.EditorExportPreset'Tag, Counted => True, Owned => False))));
   end Get_Binary_Extensions;

   procedure Export_Project (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Preset_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Debug_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
      Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.EditorExportPreset.EditorExportPreset'Class (Runtime.Wrap (Preset_Value,
           Godot.EditorExportPreset.EditorExportPreset'Tag, Counted => True, Owned => False)), Debug_Value /= 0,
           Godot.GString_At (Registry.Argument (Arguments, 3)),
           Godot.EditorExportPlatform.DebugFlags (Runtime.To_Unsigned_64 (Flags_Value)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Export_Project;

   procedure Export_Pack (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Preset_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Debug_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
      Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.EditorExportPreset.EditorExportPreset'Class (Runtime.Wrap (Preset_Value,
           Godot.EditorExportPreset.EditorExportPreset'Tag, Counted => True, Owned => False)), Debug_Value /= 0,
           Godot.GString_At (Registry.Argument (Arguments, 3)),
           Godot.EditorExportPlatform.DebugFlags (Runtime.To_Unsigned_64 (Flags_Value)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Export_Pack;

   procedure Export_Zip (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Preset_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Debug_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
      Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.EditorExportPreset.EditorExportPreset'Class (Runtime.Wrap (Preset_Value,
           Godot.EditorExportPreset.EditorExportPreset'Tag, Counted => True, Owned => False)), Debug_Value /= 0,
           Godot.GString_At (Registry.Argument (Arguments, 3)),
           Godot.EditorExportPlatform.DebugFlags (Runtime.To_Unsigned_64 (Flags_Value)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Export_Zip;

   procedure Export_Pack_Patch (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Preset_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Debug_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
      Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.EditorExportPreset.EditorExportPreset'Class (Runtime.Wrap (Preset_Value,
           Godot.EditorExportPreset.EditorExportPreset'Tag, Counted => True, Owned => False)), Debug_Value /= 0,
           Godot.GString_At (Registry.Argument (Arguments, 3)),
           Godot.PackedStringArray_At (Registry.Argument (Arguments, 4)),
           Godot.EditorExportPlatform.DebugFlags (Runtime.To_Unsigned_64 (Flags_Value)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Export_Pack_Patch;

   procedure Export_Zip_Patch (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Preset_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Debug_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
      Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.EditorExportPreset.EditorExportPreset'Class (Runtime.Wrap (Preset_Value,
           Godot.EditorExportPreset.EditorExportPreset'Tag, Counted => True, Owned => False)), Debug_Value /= 0,
           Godot.GString_At (Registry.Argument (Arguments, 3)),
           Godot.PackedStringArray_At (Registry.Argument (Arguments, 4)),
           Godot.EditorExportPlatform.DebugFlags (Runtime.To_Unsigned_64 (Flags_Value)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Export_Zip_Patch;

   procedure Get_Platform_Features (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Platform_Features;

   procedure Get_Debug_Protocol (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Debug_Protocol;

   procedure Initialize (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Initialize;

end Godot.Virtuals.EditorExportPlatformExtension;
