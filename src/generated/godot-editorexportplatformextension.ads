--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorExportPlatform;
with Godot.Global_Scope;
limited with Godot.EditorExportPreset;
limited with Godot.Texture2D;

package Godot.EditorExportPlatformExtension is

   type EditorExportPlatformExtension is new Godot.EditorExportPlatform.EditorExportPlatform with null record;

   --  A new EditorExportPlatformExtension, like EditorExportPlatformExtension.new () in GDScript.
   function Create return EditorExportPlatformExtension'Class;

   procedure Set_Config_Error
     (Self       : Godot.EditorExportPlatformExtension.EditorExportPlatformExtension;
      Error_Text : Godot.GString);

   function Get_Config_Error
     (Self : Godot.EditorExportPlatformExtension.EditorExportPlatformExtension) return Godot.GString;

   procedure Set_Config_Missing_Templates
     (Self              : Godot.EditorExportPlatformExtension.EditorExportPlatformExtension;
      Missing_Templates : Boolean);

   function Get_Config_Missing_Templates
     (Self : Godot.EditorExportPlatformExtension.EditorExportPlatformExtension) return Boolean;

   --  Make Extended, an Ada type derived from EditorExportPlatformExtension, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Preset_Features :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class)
          return Godot.PackedStringArray := null;
      Is_Executable :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Boolean := null;
      Get_Export_Options :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Should_Update_Export_Options :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Export_Option_Visibility :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Option : Godot.GString)
          return Boolean := null;
      Get_Export_Option_Warning :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Option : Godot.StringName)
          return Godot.GString := null;
      Get_Os_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Logo :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class := null;
      Poll_Export :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Options_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Options_Tooltip :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Option_Icon :
        access function
          (Self   : in out Extended;
           Device : Integer)
          return Godot.Texture2D.Texture2D'Class := null;
      Get_Option_Label :
        access function
          (Self   : in out Extended;
           Device : Integer)
          return Godot.GString := null;
      Get_Option_Tooltip :
        access function
          (Self   : in out Extended;
           Device : Integer)
          return Godot.GString := null;
      Get_Device_Architecture :
        access function
          (Self   : in out Extended;
           Device : Integer)
          return Godot.GString := null;
      Cleanup :
        access procedure
          (Self : in out Extended) := null;
      Run :
        access function
          (Self        : in out Extended;
           Preset      : Godot.EditorExportPreset.EditorExportPreset'Class;
           Device      : Integer;
           Debug_Flags : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := null;
      Get_Run_Icon :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class := null;
      Can_Export :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean)
          return Boolean := null;
      Has_Valid_Export_Configuration :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean)
          return Boolean := null;
      Has_Valid_Project_Configuration :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class)
          return Boolean := null;
      Get_Binary_Extensions :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class)
          return Godot.PackedStringArray := null;
      Export_Project :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean;
           Path   : Godot.GString;
           Flags  : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := null;
      Export_Pack :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean;
           Path   : Godot.GString;
           Flags  : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := null;
      Export_Zip :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean;
           Path   : Godot.GString;
           Flags  : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := null;
      Export_Pack_Patch :
        access function
          (Self    : in out Extended;
           Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug   : Boolean;
           Path    : Godot.GString;
           Patches : Godot.PackedStringArray;
           Flags   : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := null;
      Export_Zip_Patch :
        access function
          (Self    : in out Extended;
           Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug   : Boolean;
           Path    : Godot.GString;
           Patches : Godot.PackedStringArray;
           Flags   : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := null;
      Get_Platform_Features :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Debug_Protocol :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Initialize :
        access procedure
          (Self : in out Extended) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorExportPlatformExtension;
