--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.LineEdit;
with Godot.Runtime;
with Godot.VBoxContainer;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;
with Godot.Virtuals.Window;

package body Godot.FileDialog is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.FileDialog.FileDialog do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return FileDialog'Class is
   begin
      return FileDialog'Class (Runtime.Construct_Object ("FileDialog", FileDialog'Tag));
   end Create;

   Clear_Filters_Bind : Runtime.Method_Cache;

   procedure Clear_Filters (Self : Godot.FileDialog.FileDialog) is
   begin
      Runtime.Call (Clear_Filters_Bind, "FileDialog", "clear_filters", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Filters;

   Add_Filter_Bind : Runtime.Method_Cache;

   procedure Add_Filter
     (Self        : Godot.FileDialog.FileDialog;
      Filter      : Godot.GString;
      Description : Godot.GString := "";
      Mime_Type   : Godot.GString := "") is
   begin
      Runtime.Call (Add_Filter_Bind, "FileDialog", "add_filter", 914921954, Runtime.Not_Null (Godot.Handle (Self)),
         [Filter.Value.Native'Address, Description.Value.Native'Address, Mime_Type.Value.Native'Address],
         System.Null_Address);
   end Add_Filter;

   Set_Filters_Bind : Runtime.Method_Cache;

   procedure Set_Filters (Self : Godot.FileDialog.FileDialog; Filters : Godot.PackedStringArray) is
   begin
      Runtime.Call (Set_Filters_Bind, "FileDialog", "set_filters", 4015028928, Runtime.Not_Null (Godot.Handle (Self)),
         [Filters.Value.Native'Address], System.Null_Address);
   end Set_Filters;

   Get_Filters_Bind : Runtime.Method_Cache;

   function Get_Filters (Self : Godot.FileDialog.FileDialog) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Filters_Bind, "FileDialog", "get_filters", 1139954409, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Filters;

   Clear_Filename_Filter_Bind : Runtime.Method_Cache;

   procedure Clear_Filename_Filter (Self : Godot.FileDialog.FileDialog) is
   begin
      Runtime.Call (Clear_Filename_Filter_Bind, "FileDialog", "clear_filename_filter", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Filename_Filter;

   Set_Filename_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Filename_Filter (Self : Godot.FileDialog.FileDialog; Filter : Godot.GString) is
   begin
      Runtime.Call (Set_Filename_Filter_Bind, "FileDialog", "set_filename_filter", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Filter.Value.Native'Address], System.Null_Address);
   end Set_Filename_Filter;

   Get_Filename_Filter_Bind : Runtime.Method_Cache;

   function Get_Filename_Filter (Self : Godot.FileDialog.FileDialog) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Filename_Filter_Bind, "FileDialog", "get_filename_filter", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Filename_Filter;

   Get_Option_Name_Bind : Runtime.Method_Cache;

   function Get_Option_Name (Self : Godot.FileDialog.FileDialog; Option : Integer) return Godot.GString is
      Option_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Option);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Option_Name_Bind, "FileDialog", "get_option_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Option_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Option_Name;

   Get_Option_Values_Bind : Runtime.Method_Cache;

   function Get_Option_Values (Self : Godot.FileDialog.FileDialog; Option : Integer) return Godot.PackedStringArray is
      Option_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Option);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Option_Values_Bind, "FileDialog", "get_option_values", 647634434,
         Runtime.Not_Null (Godot.Handle (Self)), [Option_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Option_Values;

   Get_Option_Default_Bind : Runtime.Method_Cache;

   function Get_Option_Default (Self : Godot.FileDialog.FileDialog; Option : Integer) return Integer is
      Option_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Option);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Option_Default_Bind, "FileDialog", "get_option_default", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Option_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Option_Default;

   Set_Option_Name_Bind : Runtime.Method_Cache;

   procedure Set_Option_Name
     (Self   : Godot.FileDialog.FileDialog;
      Option : Integer;
      Name   : Godot.GString) is
      Option_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Option);
   begin
      Runtime.Call (Set_Option_Name_Bind, "FileDialog", "set_option_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Option_Argument'Address, Name.Value.Native'Address],
         System.Null_Address);
   end Set_Option_Name;

   Set_Option_Values_Bind : Runtime.Method_Cache;

   procedure Set_Option_Values
     (Self   : Godot.FileDialog.FileDialog;
      Option : Integer;
      Values : Godot.PackedStringArray) is
      Option_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Option);
   begin
      Runtime.Call (Set_Option_Values_Bind, "FileDialog", "set_option_values", 3353661094,
         Runtime.Not_Null (Godot.Handle (Self)), [Option_Argument'Address, Values.Value.Native'Address],
         System.Null_Address);
   end Set_Option_Values;

   Set_Option_Default_Bind : Runtime.Method_Cache;

   procedure Set_Option_Default
     (Self                : Godot.FileDialog.FileDialog;
      Option              : Integer;
      Default_Value_Index : Integer) is
      Option_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Option);
      Default_Value_Index_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Default_Value_Index);
   begin
      Runtime.Call (Set_Option_Default_Bind, "FileDialog", "set_option_default", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Option_Argument'Address, Default_Value_Index_Argument'Address],
         System.Null_Address);
   end Set_Option_Default;

   Set_Option_Count_Bind : Runtime.Method_Cache;

   procedure Set_Option_Count (Self : Godot.FileDialog.FileDialog; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Option_Count_Bind, "FileDialog", "set_option_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Count_Argument'Address], System.Null_Address);
   end Set_Option_Count;

   Get_Option_Count_Bind : Runtime.Method_Cache;

   function Get_Option_Count (Self : Godot.FileDialog.FileDialog) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Option_Count_Bind, "FileDialog", "get_option_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Option_Count;

   Add_Option_Bind : Runtime.Method_Cache;

   procedure Add_Option
     (Self                : Godot.FileDialog.FileDialog;
      Name                : Godot.GString;
      Values              : Godot.PackedStringArray;
      Default_Value_Index : Integer) is
      Default_Value_Index_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Default_Value_Index);
   begin
      Runtime.Call (Add_Option_Bind, "FileDialog", "add_option", 149592325, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Values.Value.Native'Address, Default_Value_Index_Argument'Address],
         System.Null_Address);
   end Add_Option;

   Get_Selected_Options_Bind : Runtime.Method_Cache;

   function Get_Selected_Options (Self : Godot.FileDialog.FileDialog) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Selected_Options_Bind, "FileDialog", "get_selected_options", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Selected_Options;

   Get_Current_Dir_Bind : Runtime.Method_Cache;

   function Get_Current_Dir (Self : Godot.FileDialog.FileDialog) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Current_Dir_Bind, "FileDialog", "get_current_dir", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_Dir;

   Get_Current_File_Bind : Runtime.Method_Cache;

   function Get_Current_File (Self : Godot.FileDialog.FileDialog) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Current_File_Bind, "FileDialog", "get_current_file", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_File;

   Get_Current_Path_Bind : Runtime.Method_Cache;

   function Get_Current_Path (Self : Godot.FileDialog.FileDialog) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Current_Path_Bind, "FileDialog", "get_current_path", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_Path;

   Set_Current_Dir_Bind : Runtime.Method_Cache;

   procedure Set_Current_Dir (Self : Godot.FileDialog.FileDialog; Dir : Godot.GString) is
   begin
      Runtime.Call (Set_Current_Dir_Bind, "FileDialog", "set_current_dir", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Dir.Value.Native'Address], System.Null_Address);
   end Set_Current_Dir;

   Set_Current_File_Bind : Runtime.Method_Cache;

   procedure Set_Current_File (Self : Godot.FileDialog.FileDialog; File : Godot.GString) is
   begin
      Runtime.Call (Set_Current_File_Bind, "FileDialog", "set_current_file", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [File.Value.Native'Address], System.Null_Address);
   end Set_Current_File;

   Set_Current_Path_Bind : Runtime.Method_Cache;

   procedure Set_Current_Path (Self : Godot.FileDialog.FileDialog; Path : Godot.GString) is
   begin
      Runtime.Call (Set_Current_Path_Bind, "FileDialog", "set_current_path", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], System.Null_Address);
   end Set_Current_Path;

   Set_File_Mode_Bind : Runtime.Method_Cache;

   procedure Set_File_Mode (Self : Godot.FileDialog.FileDialog; Mode : Godot.FileDialog.FileMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.FileDialog.FileMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_File_Mode_Bind, "FileDialog", "set_file_mode", 3654936397,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_File_Mode;

   Get_File_Mode_Bind : Runtime.Method_Cache;

   function Get_File_Mode (Self : Godot.FileDialog.FileDialog) return Godot.FileDialog.FileMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_File_Mode_Bind, "FileDialog", "get_file_mode", 4074825319,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.FileDialog.FileMode'Enum_Val (Result);
   end Get_File_Mode;

   Set_Display_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Display_Mode (Self : Godot.FileDialog.FileDialog; Mode : Godot.FileDialog.DisplayMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.FileDialog.DisplayMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Display_Mode_Bind, "FileDialog", "set_display_mode", 2692197101,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Display_Mode;

   Get_Display_Mode_Bind : Runtime.Method_Cache;

   function Get_Display_Mode (Self : Godot.FileDialog.FileDialog) return Godot.FileDialog.DisplayMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Display_Mode_Bind, "FileDialog", "get_display_mode", 1092104624,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.FileDialog.DisplayMode'Enum_Val (Result);
   end Get_Display_Mode;

   Get_Vbox_Bind : Runtime.Method_Cache;

   function Get_Vbox (Self : Godot.FileDialog.FileDialog) return Godot.VBoxContainer.VBoxContainer'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Vbox_Bind, "FileDialog", "get_vbox", 915758477, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VBoxContainer.VBoxContainer'Class (Runtime.Wrap (Result, Godot.VBoxContainer.VBoxContainer'Tag,
         Owned => False));
   end Get_Vbox;

   Get_Line_Edit_Bind : Runtime.Method_Cache;

   function Get_Line_Edit (Self : Godot.FileDialog.FileDialog) return Godot.LineEdit.LineEdit'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Line_Edit_Bind, "FileDialog", "get_line_edit", 4071694264,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.LineEdit.LineEdit'Class (Runtime.Wrap (Result, Godot.LineEdit.LineEdit'Tag, Owned => False));
   end Get_Line_Edit;

   Set_Access_Bind : Runtime.Method_Cache;

   procedure Set_Access (Self : Godot.FileDialog.FileDialog; Access_Value : Godot.FileDialog.Access_Kind) is
      Access_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.FileDialog.Access_Kind'Enum_Rep (Access_Value);
   begin
      Runtime.Call (Set_Access_Bind, "FileDialog", "set_access", 4104413466, Runtime.Not_Null (Godot.Handle (Self)),
         [Access_Value_Argument'Address], System.Null_Address);
   end Set_Access;

   Get_Access_Bind : Runtime.Method_Cache;

   function Get_Access (Self : Godot.FileDialog.FileDialog) return Godot.FileDialog.Access_Kind is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Access_Bind, "FileDialog", "get_access", 3344081076, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.FileDialog.Access_Kind'Enum_Val (Result);
   end Get_Access;

   Set_Root_Subfolder_Bind : Runtime.Method_Cache;

   procedure Set_Root_Subfolder (Self : Godot.FileDialog.FileDialog; Dir : Godot.GString) is
   begin
      Runtime.Call (Set_Root_Subfolder_Bind, "FileDialog", "set_root_subfolder", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Dir.Value.Native'Address], System.Null_Address);
   end Set_Root_Subfolder;

   Get_Root_Subfolder_Bind : Runtime.Method_Cache;

   function Get_Root_Subfolder (Self : Godot.FileDialog.FileDialog) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Root_Subfolder_Bind, "FileDialog", "get_root_subfolder", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Root_Subfolder;

   Set_Show_Hidden_Files_Bind : Runtime.Method_Cache;

   procedure Set_Show_Hidden_Files (Self : Godot.FileDialog.FileDialog; Show : Boolean) is
      Show_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Show);
   begin
      Runtime.Call (Set_Show_Hidden_Files_Bind, "FileDialog", "set_show_hidden_files", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Show_Argument'Address], System.Null_Address);
   end Set_Show_Hidden_Files;

   Is_Showing_Hidden_Files_Bind : Runtime.Method_Cache;

   function Is_Showing_Hidden_Files (Self : Godot.FileDialog.FileDialog) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Showing_Hidden_Files_Bind, "FileDialog", "is_showing_hidden_files", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Showing_Hidden_Files;

   Set_Use_Native_Dialog_Bind : Runtime.Method_Cache;

   procedure Set_Use_Native_Dialog (Self : Godot.FileDialog.FileDialog; Native : Boolean) is
      Native_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Native);
   begin
      Runtime.Call (Set_Use_Native_Dialog_Bind, "FileDialog", "set_use_native_dialog", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Native_Argument'Address], System.Null_Address);
   end Set_Use_Native_Dialog;

   Get_Use_Native_Dialog_Bind : Runtime.Method_Cache;

   function Get_Use_Native_Dialog (Self : Godot.FileDialog.FileDialog) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Native_Dialog_Bind, "FileDialog", "get_use_native_dialog", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Native_Dialog;

   Set_Customization_Flag_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Customization_Flag_Enabled
     (Self    : Godot.FileDialog.FileDialog;
      Flag    : Godot.FileDialog.Customization;
      Enabled : Boolean) is
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.FileDialog.Customization'Enum_Rep (Flag);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Customization_Flag_Enabled_Bind, "FileDialog", "set_customization_flag_enabled", 3849177100,
         Runtime.Not_Null (Godot.Handle (Self)), [Flag_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Customization_Flag_Enabled;

   Is_Customization_Flag_Enabled_Bind : Runtime.Method_Cache;

   function Is_Customization_Flag_Enabled
     (Self : Godot.FileDialog.FileDialog;
      Flag : Godot.FileDialog.Customization) return Boolean is
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.FileDialog.Customization'Enum_Rep (Flag);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Customization_Flag_Enabled_Bind, "FileDialog", "is_customization_flag_enabled", 3722277863,
         Runtime.Not_Null (Godot.Handle (Self)), [Flag_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Customization_Flag_Enabled;

   Deselect_All_Bind : Runtime.Method_Cache;

   procedure Deselect_All (Self : Godot.FileDialog.FileDialog) is
   begin
      Runtime.Call (Deselect_All_Bind, "FileDialog", "deselect_all", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Deselect_All;

   Set_Favorite_List_Bind : Runtime.Method_Cache;

   procedure Set_Favorite_List (Favorites : Godot.PackedStringArray) is
   begin
      Runtime.Call (Set_Favorite_List_Bind, "FileDialog", "set_favorite_list", 4015028928, System.Null_Address,
         [Favorites.Value.Native'Address], System.Null_Address);
   end Set_Favorite_List;

   Get_Favorite_List_Bind : Runtime.Method_Cache;

   function Get_Favorite_List return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Favorite_List_Bind, "FileDialog", "get_favorite_list", 2981934095, System.Null_Address,
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Favorite_List;

   Set_Recent_List_Bind : Runtime.Method_Cache;

   procedure Set_Recent_List (Recents : Godot.PackedStringArray) is
   begin
      Runtime.Call (Set_Recent_List_Bind, "FileDialog", "set_recent_list", 4015028928, System.Null_Address,
         [Recents.Value.Native'Address], System.Null_Address);
   end Set_Recent_List;

   Get_Recent_List_Bind : Runtime.Method_Cache;

   function Get_Recent_List return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Recent_List_Bind, "FileDialog", "get_recent_list", 2981934095, System.Null_Address,
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Recent_List;

   Set_Get_Icon_Callback_Bind : Runtime.Method_Cache;

   procedure Set_Get_Icon_Callback (Callback : Godot.Callable) is
   begin
      Runtime.Call (Set_Get_Icon_Callback_Bind, "FileDialog", "set_get_icon_callback", 1611583062,
         System.Null_Address, [Callback.Value.Native'Address], System.Null_Address);
   end Set_Get_Icon_Callback;

   Set_Get_Thumbnail_Callback_Bind : Runtime.Method_Cache;

   procedure Set_Get_Thumbnail_Callback (Callback : Godot.Callable) is
   begin
      Runtime.Call (Set_Get_Thumbnail_Callback_Bind, "FileDialog", "set_get_thumbnail_callback", 1611583062,
         System.Null_Address, [Callback.Value.Native'Address], System.Null_Address);
   end Set_Get_Thumbnail_Callback;

   Popup_File_Dialog_Bind : Runtime.Method_Cache;

   procedure Popup_File_Dialog (Self : Godot.FileDialog.FileDialog) is
   begin
      Runtime.Call (Popup_File_Dialog_Bind, "FileDialog", "popup_file_dialog", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Popup_File_Dialog;

   Invalidate_Bind : Runtime.Method_Cache;

   procedure Invalidate (Self : Godot.FileDialog.FileDialog) is
   begin
      Runtime.Call (Invalidate_Bind, "FileDialog", "invalidate", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Invalidate;

   Set_Mode_Overrides_Title_Bind : Runtime.Method_Cache;

   procedure Set_Mode_Overrides_Title (Self : Godot.FileDialog.FileDialog; Override : Boolean) is
      Override_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Override);
   begin
      Runtime.Call (Set_Mode_Overrides_Title_Bind, "FileDialog", "set_mode_overrides_title", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Override_Argument'Address], System.Null_Address);
   end Set_Mode_Overrides_Title;

   Is_Mode_Overriding_Title_Bind : Runtime.Method_Cache;

   function Is_Mode_Overriding_Title (Self : Godot.FileDialog.FileDialog) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Mode_Overriding_Title_Bind, "FileDialog", "is_mode_overriding_title", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Mode_Overriding_Title;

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
      Get_Contents_Minimum_Size_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := Get_Contents_Minimum_Size;
      procedure Get_Contents_Minimum_Size_Thunk
        is new Godot.Virtuals.Window.Get_Contents_Minimum_Size
          (Extended, Get_Contents_Minimum_Size_Callback);
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "FileDialog", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Contents_Minimum_Size /= null then
            Registry.Add_Virtual (Class, "_get_contents_minimum_size",
              Get_Contents_Minimum_Size_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("FileDialog", Godot.FileDialog.FileDialog'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.FileDialog;
