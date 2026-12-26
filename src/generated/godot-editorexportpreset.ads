--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.EditorExportPreset is

   type EditorExportPreset is new Godot.RefCounted.RefCounted with null record;

   type ExportFilter is
     (EXPORT_ALL_RESOURCES,
      EXPORT_SELECTED_SCENES,
      EXPORT_SELECTED_RESOURCES,
      EXCLUDE_SELECTED_RESOURCES,
      EXPORT_CUSTOMIZED);
   for ExportFilter use
     (EXPORT_ALL_RESOURCES => 0,
      EXPORT_SELECTED_SCENES => 1,
      EXPORT_SELECTED_RESOURCES => 2,
      EXCLUDE_SELECTED_RESOURCES => 3,
      EXPORT_CUSTOMIZED => 4);
   for ExportFilter'Size use 64;

   type FileExportMode is
     (MODE_FILE_NOT_CUSTOMIZED,
      MODE_FILE_STRIP,
      MODE_FILE_KEEP,
      MODE_FILE_REMOVE);
   for FileExportMode use
     (MODE_FILE_NOT_CUSTOMIZED => 0,
      MODE_FILE_STRIP => 1,
      MODE_FILE_KEEP => 2,
      MODE_FILE_REMOVE => 3);
   for FileExportMode'Size use 64;

   type ScriptExportMode is
     (MODE_SCRIPT_TEXT,
      MODE_SCRIPT_BINARY_TOKENS,
      MODE_SCRIPT_BINARY_TOKENS_COMPRESSED);
   for ScriptExportMode use
     (MODE_SCRIPT_TEXT => 0,
      MODE_SCRIPT_BINARY_TOKENS => 1,
      MODE_SCRIPT_BINARY_TOKENS_COMPRESSED => 2);
   for ScriptExportMode'Size use 64;

   function Has (Self : Godot.EditorExportPreset.EditorExportPreset; Property : Godot.StringName) return Boolean;

   function Get_Files_To_Export (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.PackedStringArray;

   function Get_Customized_Files (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.Dictionary;

   function Get_Customized_Files_Count (Self : Godot.EditorExportPreset.EditorExportPreset) return Integer;

   function Has_Export_File (Self : Godot.EditorExportPreset.EditorExportPreset; Path : Godot.GString) return Boolean;

   function Get_File_Export_Mode
     (Self    : Godot.EditorExportPreset.EditorExportPreset;
      Path    : Godot.GString;
      Default : Godot.EditorExportPreset.FileExportMode := Godot.EditorExportPreset.MODE_FILE_NOT_CUSTOMIZED)
     return Godot.EditorExportPreset.FileExportMode;

   function Get_Project_Setting
     (Self : Godot.EditorExportPreset.EditorExportPreset;
      Name : Godot.StringName) return Godot.Variant;

   function Get_Preset_Name (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString;

   function Is_Runnable (Self : Godot.EditorExportPreset.EditorExportPreset) return Boolean;

   function Are_Advanced_Options_Enabled (Self : Godot.EditorExportPreset.EditorExportPreset) return Boolean;

   function Is_Dedicated_Server (Self : Godot.EditorExportPreset.EditorExportPreset) return Boolean;

   function Get_Export_Filter
     (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.EditorExportPreset.ExportFilter;

   function Get_Include_Filter (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString;

   function Get_Exclude_Filter (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString;

   function Get_Custom_Features (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString;

   function Get_Patches (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.PackedStringArray;

   function Get_Export_Path (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString;

   function Get_Encryption_In_Filter (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString;

   function Get_Encryption_Ex_Filter (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString;

   function Get_Encrypt_Pck (Self : Godot.EditorExportPreset.EditorExportPreset) return Boolean;

   function Get_Encrypt_Directory (Self : Godot.EditorExportPreset.EditorExportPreset) return Boolean;

   function Get_Encryption_Key (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString;

   function Resolve_Encryption_Key (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.PackedByteArray;

   function Get_Script_Export_Mode
     (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.EditorExportPreset.ScriptExportMode;

   function Get_Or_Env
     (Self    : Godot.EditorExportPreset.EditorExportPreset;
      Name    : Godot.StringName;
      Env_Var : Godot.GString) return Godot.Variant;

   function Get_Version
     (Self            : Godot.EditorExportPreset.EditorExportPreset;
      Name            : Godot.StringName;
      Windows_Version : Boolean) return Godot.GString;

   --  Make Extended, an Ada type derived from EditorExportPreset, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorExportPreset.EditorExportPreset with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorExportPreset;
