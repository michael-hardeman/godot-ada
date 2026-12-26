--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.EditorExportPlugin is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Export_File (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
        Godot.GString_At (Registry.Argument (Arguments, 2)), Godot.PackedStringArray_At (Registry.Argument (Arguments,
        3)));
   end Export_File;

   procedure Export_Begin (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Is_Debug_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
      Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.PackedStringArray_At (Registry.Argument (Arguments, 1)), Is_Debug_Value /= 0,
        Godot.GString_At (Registry.Argument (Arguments, 3)), Interfaces.Unsigned_32 (Flags_Value));
   end Export_Begin;

   procedure Export_End (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Export_End;

   procedure End_Generate_Apple_Embedded_Project (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Will_Build_Archive_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)), Will_Build_Archive_Value /= 0);
   end End_Generate_Apple_Embedded_Project;

   procedure Begin_Customize_Resources (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Platform_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self,
           Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Platform_Value,
           Godot.EditorExportPlatform.EditorExportPlatform'Tag, Counted => True, Owned => False)),
           Godot.PackedStringArray_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Begin_Customize_Resources;

   procedure Customize_Resource (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Resource_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.Resource.Resource'Class := Callback (Self,
           Godot.Resource.Resource'Class (Runtime.Wrap (Resource_Value_Value, Godot.Resource.Resource'Tag,
           Counted => True, Owned => False)), Godot.GString_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Godot.Handle (Value);
         if Stored /= System.Null_Address then
            Runtime.Reference (Stored);  --  The engine takes this reference.
         end if;
      end;
   end Customize_Resource;

   procedure Begin_Customize_Scenes (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Platform_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self,
           Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Platform_Value,
           Godot.EditorExportPlatform.EditorExportPlatform'Tag, Counted => True, Owned => False)),
           Godot.PackedStringArray_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Begin_Customize_Scenes;

   procedure Customize_Scene (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Scene_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.Node.Node'Class := Callback (Self, Godot.Node.Node'Class (Runtime.Wrap (Scene_Value,
           Godot.Node.Node'Tag, Counted => False, Owned => False)), Godot.GString_At (Registry.Argument (Arguments,
           2)));
      begin
         Stored := Godot.Handle (Value);
      end;
   end Customize_Scene;

   procedure Get_Customization_Configuration_Hash (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Get_Customization_Configuration_Hash;

   procedure End_Customize_Scenes (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end End_Customize_Scenes;

   procedure End_Customize_Resources (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end End_Customize_Resources;

   procedure Get_Export_Options (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Platform_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self,
        Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Platform_Value,
        Godot.EditorExportPlatform.EditorExportPlatform'Tag, Counted => True, Owned => False))));
   end Get_Export_Options;

   procedure Get_Export_Options_Overrides (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Platform_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self,
        Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Platform_Value,
        Godot.EditorExportPlatform.EditorExportPlatform'Tag, Counted => True, Owned => False))));
   end Get_Export_Options_Overrides;

   procedure Should_Update_Export_Options (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Platform_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self,
           Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Platform_Value,
           Godot.EditorExportPlatform.EditorExportPlatform'Tag, Counted => True, Owned => False)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Should_Update_Export_Options;

   procedure Get_Export_Option_Visibility (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Platform_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self,
           Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Platform_Value,
           Godot.EditorExportPlatform.EditorExportPlatform'Tag, Counted => True, Owned => False)),
           Godot.GString_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Get_Export_Option_Visibility;

   procedure Get_Export_Option_Warning (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Platform_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self,
        Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Platform_Value,
        Godot.EditorExportPlatform.EditorExportPlatform'Tag, Counted => True, Owned => False)),
        Godot.GString_At (Registry.Argument (Arguments, 2))));
   end Get_Export_Option_Warning;

   procedure Get_Export_Features (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Platform_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Debug_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self,
        Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Platform_Value,
        Godot.EditorExportPlatform.EditorExportPlatform'Tag, Counted => True, Owned => False)), Debug_Value /= 0));
   end Get_Export_Features;

   procedure Get_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Name;

   procedure Supports_Platform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Platform_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self,
           Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Platform_Value,
           Godot.EditorExportPlatform.EditorExportPlatform'Tag, Counted => True, Owned => False)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Supports_Platform;

   procedure Get_Android_Dependencies (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Platform_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Debug_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self,
        Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Platform_Value,
        Godot.EditorExportPlatform.EditorExportPlatform'Tag, Counted => True, Owned => False)), Debug_Value /= 0));
   end Get_Android_Dependencies;

   procedure Get_Android_Dependencies_Maven_Repos (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Platform_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Debug_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self,
        Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Platform_Value,
        Godot.EditorExportPlatform.EditorExportPlatform'Tag, Counted => True, Owned => False)), Debug_Value /= 0));
   end Get_Android_Dependencies_Maven_Repos;

   procedure Get_Android_Libraries (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Platform_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Debug_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self,
        Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Platform_Value,
        Godot.EditorExportPlatform.EditorExportPlatform'Tag, Counted => True, Owned => False)), Debug_Value /= 0));
   end Get_Android_Libraries;

   procedure Get_Android_Manifest_Activity_Element_Contents (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Platform_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Debug_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self,
        Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Platform_Value,
        Godot.EditorExportPlatform.EditorExportPlatform'Tag, Counted => True, Owned => False)), Debug_Value /= 0));
   end Get_Android_Manifest_Activity_Element_Contents;

   procedure Get_Android_Manifest_Application_Element_Contents (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Platform_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Debug_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self,
        Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Platform_Value,
        Godot.EditorExportPlatform.EditorExportPlatform'Tag, Counted => True, Owned => False)), Debug_Value /= 0));
   end Get_Android_Manifest_Application_Element_Contents;

   procedure Get_Android_Manifest_Element_Contents (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Platform_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Debug_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self,
        Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Platform_Value,
        Godot.EditorExportPlatform.EditorExportPlatform'Tag, Counted => True, Owned => False)), Debug_Value /= 0));
   end Get_Android_Manifest_Element_Contents;

   procedure Update_Android_Prebuilt_Manifest (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Platform_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self,
        Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Platform_Value,
        Godot.EditorExportPlatform.EditorExportPlatform'Tag, Counted => True, Owned => False)),
        Godot.PackedByteArray_At (Registry.Argument (Arguments, 2))));
   end Update_Android_Prebuilt_Manifest;

end Godot.Virtuals.EditorExportPlugin;
