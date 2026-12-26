--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.EditorExportPlatform;
with Godot.Global_Scope;
with Godot.Signals;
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
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      package Shared is new Godot.Classes (Extended, Name, "EditorExportPlatformExtension", Runs_In_Editor,
        Notification);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorExportPlatformExtension;
