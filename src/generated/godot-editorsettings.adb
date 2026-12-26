--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.Shortcut;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.EditorSettings is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorSettings.EditorSettings do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorSettings'Class is
   begin
      return EditorSettings'Class (Runtime.Construct_Object ("EditorSettings", EditorSettings'Tag, Counted => True));
   end Create;

   Has_Setting_Bind : Runtime.Method_Cache;

   function Has_Setting (Self : Godot.EditorSettings.EditorSettings; Name : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Setting_Bind, "EditorSettings", "has_setting", 3927539163, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Setting;

   Set_Setting_Bind : Runtime.Method_Cache;

   procedure Set_Setting
     (Self  : Godot.EditorSettings.EditorSettings;
      Name  : Godot.GString;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Set_Setting_Bind, "EditorSettings", "set_setting", 402577236, Godot.Handle (Self),
         [Name.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Set_Setting;

   Get_Setting_Bind : Runtime.Method_Cache;

   function Get_Setting (Self : Godot.EditorSettings.EditorSettings; Name : Godot.GString) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Setting_Bind, "EditorSettings", "get_setting", 1868160156, Godot.Handle (Self),
         [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Setting;

   Erase_Bind : Runtime.Method_Cache;

   procedure Erase (Self : Godot.EditorSettings.EditorSettings; Property : Godot.GString) is
   begin
      Runtime.Call (Erase_Bind, "EditorSettings", "erase", 83702148, Godot.Handle (Self),
         [Property.Value.Native'Address], System.Null_Address);
   end Erase;

   Set_Initial_Value_Bind : Runtime.Method_Cache;

   procedure Set_Initial_Value
     (Self           : Godot.EditorSettings.EditorSettings;
      Name           : Godot.StringName;
      Value          : Godot.Variant;
      Update_Current : Boolean) is
      Update_Current_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Update_Current);
   begin
      Runtime.Call (Set_Initial_Value_Bind, "EditorSettings", "set_initial_value", 1529169264, Godot.Handle (Self),
         [Name.Value.Native'Address, Value.Value.Native'Address, Update_Current_Argument'Address], System.Null_Address);
   end Set_Initial_Value;

   Add_Property_Info_Bind : Runtime.Method_Cache;

   procedure Add_Property_Info (Self : Godot.EditorSettings.EditorSettings; Info : Godot.Dictionary) is
   begin
      Runtime.Call (Add_Property_Info_Bind, "EditorSettings", "add_property_info", 4155329257, Godot.Handle (Self),
         [Info.Value.Native'Address], System.Null_Address);
   end Add_Property_Info;

   Set_Project_Metadata_Bind : Runtime.Method_Cache;

   procedure Set_Project_Metadata
     (Self    : Godot.EditorSettings.EditorSettings;
      Section : Godot.GString;
      Key     : Godot.GString;
      Data    : Godot.Variant) is
   begin
      Runtime.Call (Set_Project_Metadata_Bind, "EditorSettings", "set_project_metadata", 2504492430,
         Godot.Handle (Self), [Section.Value.Native'Address, Key.Value.Native'Address, Data.Value.Native'Address],
         System.Null_Address);
   end Set_Project_Metadata;

   Get_Project_Metadata_Bind : Runtime.Method_Cache;

   function Get_Project_Metadata
     (Self    : Godot.EditorSettings.EditorSettings;
      Section : Godot.GString;
      Key     : Godot.GString;
      Default : Godot.Variant := Godot.NIL) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Project_Metadata_Bind, "EditorSettings", "get_project_metadata", 89809366,
         Godot.Handle (Self), [Section.Value.Native'Address, Key.Value.Native'Address, Default.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Project_Metadata;

   Set_Favorites_Bind : Runtime.Method_Cache;

   procedure Set_Favorites (Self : Godot.EditorSettings.EditorSettings; Dirs : Godot.PackedStringArray) is
   begin
      Runtime.Call (Set_Favorites_Bind, "EditorSettings", "set_favorites", 4015028928, Godot.Handle (Self),
         [Dirs.Value.Native'Address], System.Null_Address);
   end Set_Favorites;

   Get_Favorites_Bind : Runtime.Method_Cache;

   function Get_Favorites (Self : Godot.EditorSettings.EditorSettings) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Favorites_Bind, "EditorSettings", "get_favorites", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Favorites;

   Set_Recent_Dirs_Bind : Runtime.Method_Cache;

   procedure Set_Recent_Dirs (Self : Godot.EditorSettings.EditorSettings; Dirs : Godot.PackedStringArray) is
   begin
      Runtime.Call (Set_Recent_Dirs_Bind, "EditorSettings", "set_recent_dirs", 4015028928, Godot.Handle (Self),
         [Dirs.Value.Native'Address], System.Null_Address);
   end Set_Recent_Dirs;

   Get_Recent_Dirs_Bind : Runtime.Method_Cache;

   function Get_Recent_Dirs (Self : Godot.EditorSettings.EditorSettings) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Recent_Dirs_Bind, "EditorSettings", "get_recent_dirs", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Recent_Dirs;

   Set_Builtin_Action_Override_Bind : Runtime.Method_Cache;

   procedure Set_Builtin_Action_Override
     (Self         : Godot.EditorSettings.EditorSettings;
      Name         : Godot.GString;
      Actions_List : Godot.GArray) is
   begin
      Runtime.Call (Set_Builtin_Action_Override_Bind, "EditorSettings", "set_builtin_action_override", 1209351045,
         Godot.Handle (Self), [Name.Value.Native'Address, Actions_List.Value.Native'Address], System.Null_Address);
   end Set_Builtin_Action_Override;

   Add_Shortcut_Bind : Runtime.Method_Cache;

   procedure Add_Shortcut
     (Self           : Godot.EditorSettings.EditorSettings;
      Path           : Godot.GString;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class) is
      Shortcut_Value_Argument : aliased constant System.Address := Godot.Handle (Shortcut_Value);
   begin
      Runtime.Call (Add_Shortcut_Bind, "EditorSettings", "add_shortcut", 4124020929, Godot.Handle (Self),
         [Path.Value.Native'Address, Shortcut_Value_Argument'Address], System.Null_Address);
   end Add_Shortcut;

   Remove_Shortcut_Bind : Runtime.Method_Cache;

   procedure Remove_Shortcut (Self : Godot.EditorSettings.EditorSettings; Path : Godot.GString) is
   begin
      Runtime.Call (Remove_Shortcut_Bind, "EditorSettings", "remove_shortcut", 83702148, Godot.Handle (Self),
         [Path.Value.Native'Address], System.Null_Address);
   end Remove_Shortcut;

   Is_Shortcut_Bind : Runtime.Method_Cache;

   function Is_Shortcut
     (Self  : Godot.EditorSettings.EditorSettings;
      Path  : Godot.GString;
      Event : Godot.InputEvent.InputEvent'Class) return Boolean is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Shortcut_Bind, "EditorSettings", "is_shortcut", 699917945, Godot.Handle (Self),
         [Path.Value.Native'Address, Event_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Shortcut;

   Has_Shortcut_Bind : Runtime.Method_Cache;

   function Has_Shortcut (Self : Godot.EditorSettings.EditorSettings; Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Shortcut_Bind, "EditorSettings", "has_shortcut", 3927539163, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Shortcut;

   Get_Shortcut_Bind : Runtime.Method_Cache;

   function Get_Shortcut
     (Self : Godot.EditorSettings.EditorSettings;
      Path : Godot.GString) return Godot.Shortcut.Shortcut'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Shortcut_Bind, "EditorSettings", "get_shortcut", 1149070301, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Shortcut.Shortcut'Class (Runtime.Wrap (Result, Godot.Shortcut.Shortcut'Tag, Counted => True,
         Owned => True));
   end Get_Shortcut;

   Get_Shortcut_List_Bind : Runtime.Method_Cache;

   function Get_Shortcut_List (Self : Godot.EditorSettings.EditorSettings) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Shortcut_List_Bind, "EditorSettings", "get_shortcut_list", 2981934095, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Shortcut_List;

   Check_Changed_Settings_In_Group_Bind : Runtime.Method_Cache;

   function Check_Changed_Settings_In_Group
     (Self           : Godot.EditorSettings.EditorSettings;
      Setting_Prefix : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Check_Changed_Settings_In_Group_Bind, "EditorSettings", "check_changed_settings_in_group",
         3927539163, Godot.Handle (Self), [Setting_Prefix.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Check_Changed_Settings_In_Group;

   Get_Changed_Settings_Bind : Runtime.Method_Cache;

   function Get_Changed_Settings (Self : Godot.EditorSettings.EditorSettings) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Changed_Settings_Bind, "EditorSettings", "get_changed_settings", 1139954409,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Changed_Settings;

   Mark_Setting_Changed_Bind : Runtime.Method_Cache;

   procedure Mark_Setting_Changed (Self : Godot.EditorSettings.EditorSettings; Setting : Godot.GString) is
   begin
      Runtime.Call (Mark_Setting_Changed_Bind, "EditorSettings", "mark_setting_changed", 83702148,
         Godot.Handle (Self), [Setting.Value.Native'Address], System.Null_Address);
   end Mark_Setting_Changed;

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
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorSettings", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorSettings", Godot.EditorSettings.EditorSettings'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EditorSettings;
