--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;
limited with Godot.EditorExportPlatform;
limited with Godot.EditorExportPreset;
limited with Godot.Node;
limited with Godot.Resource;

package Godot.EditorExportPlugin is

   type EditorExportPlugin is new Godot.RefCounted.RefCounted with null record;

   --  A new EditorExportPlugin, like EditorExportPlugin.new () in GDScript.
   function Create return EditorExportPlugin'Class;

   procedure Add_Shared_Object
     (Self   : Godot.EditorExportPlugin.EditorExportPlugin;
      Path   : Godot.GString;
      Tags   : Godot.PackedStringArray;
      Target : Godot.GString);

   procedure Add_File
     (Self  : Godot.EditorExportPlugin.EditorExportPlugin;
      Path  : Godot.GString;
      File  : Godot.PackedByteArray;
      Remap : Boolean);

   procedure Add_Apple_Embedded_Platform_Project_Static_Lib
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Path : Godot.GString);

   procedure Add_Apple_Embedded_Platform_Framework
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Path : Godot.GString);

   procedure Add_Apple_Embedded_Platform_Embedded_Framework
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Path : Godot.GString);

   procedure Add_Apple_Embedded_Platform_Plist_Content
     (Self          : Godot.EditorExportPlugin.EditorExportPlugin;
      Plist_Content : Godot.GString);

   procedure Add_Apple_Embedded_Platform_Linker_Flags
     (Self  : Godot.EditorExportPlugin.EditorExportPlugin;
      Flags : Godot.GString);

   procedure Add_Apple_Embedded_Platform_Bundle_File
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Path : Godot.GString);

   procedure Add_Apple_Embedded_Platform_Cpp_Code
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Code : Godot.GString);

   procedure Add_Apple_Embedded_Platform_Spm_Package
     (Self     : Godot.EditorExportPlugin.EditorExportPlugin;
      Url      : Godot.GString;
      Version  : Godot.GString;
      Products : Godot.PackedStringArray);

   procedure Add_Ios_Project_Static_Lib (Self : Godot.EditorExportPlugin.EditorExportPlugin; Path : Godot.GString);

   procedure Add_Ios_Framework (Self : Godot.EditorExportPlugin.EditorExportPlugin; Path : Godot.GString);

   procedure Add_Ios_Embedded_Framework (Self : Godot.EditorExportPlugin.EditorExportPlugin; Path : Godot.GString);

   procedure Add_Ios_Plist_Content
     (Self          : Godot.EditorExportPlugin.EditorExportPlugin;
      Plist_Content : Godot.GString);

   procedure Add_Ios_Linker_Flags (Self : Godot.EditorExportPlugin.EditorExportPlugin; Flags : Godot.GString);

   procedure Add_Ios_Bundle_File (Self : Godot.EditorExportPlugin.EditorExportPlugin; Path : Godot.GString);

   procedure Add_Ios_Cpp_Code (Self : Godot.EditorExportPlugin.EditorExportPlugin; Code : Godot.GString);

   procedure Add_Macos_Plugin_File (Self : Godot.EditorExportPlugin.EditorExportPlugin; Path : Godot.GString);

   procedure Skip (Self : Godot.EditorExportPlugin.EditorExportPlugin);

   function Get_Option
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Name : Godot.StringName) return Godot.Variant;

   function Get_Export_Preset
     (Self : Godot.EditorExportPlugin.EditorExportPlugin) return Godot.EditorExportPreset.EditorExportPreset'Class;

   function Get_Export_Platform
     (Self : Godot.EditorExportPlugin.EditorExportPlugin)
     return Godot.EditorExportPlatform.EditorExportPlatform'Class;

   --  Make Extended, an Ada type derived from EditorExportPlugin, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Export_File :
        access procedure
          (Self       : in out Extended;
           Path       : Godot.GString;
           Type_Value : Godot.GString;
           Features   : Godot.PackedStringArray) := null;
      Export_Begin :
        access procedure
          (Self     : in out Extended;
           Features : Godot.PackedStringArray;
           Is_Debug : Boolean;
           Path     : Godot.GString;
           Flags    : Interfaces.Unsigned_32) := null;
      Export_End :
        access procedure
          (Self : in out Extended) := null;
      End_Generate_Apple_Embedded_Project :
        access procedure
          (Self               : in out Extended;
           Path               : Godot.GString;
           Will_Build_Archive : Boolean) := null;
      Begin_Customize_Resources :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Features : Godot.PackedStringArray)
          return Boolean := null;
      Customize_Resource :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class;
           Path           : Godot.GString)
          return Godot.Resource.Resource'Class := null;
      Begin_Customize_Scenes :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Features : Godot.PackedStringArray)
          return Boolean := null;
      Customize_Scene :
        access function
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class;
           Path  : Godot.GString)
          return Godot.Node.Node'Class := null;
      Get_Customization_Configuration_Hash :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_64 := null;
      End_Customize_Scenes :
        access procedure
          (Self : in out Extended) := null;
      End_Customize_Resources :
        access procedure
          (Self : in out Extended) := null;
      Get_Export_Options :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class)
          return Godot.GArray := null;
      Get_Export_Options_Overrides :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class)
          return Godot.Dictionary := null;
      Should_Update_Export_Options :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class)
          return Boolean := null;
      Get_Export_Option_Visibility :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Option   : Godot.GString)
          return Boolean := null;
      Get_Export_Option_Warning :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Option   : Godot.GString)
          return Godot.GString := null;
      Get_Export_Features :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.PackedStringArray := null;
      Get_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Supports_Platform :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class)
          return Boolean := null;
      Get_Android_Dependencies :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.PackedStringArray := null;
      Get_Android_Dependencies_Maven_Repos :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.PackedStringArray := null;
      Get_Android_Libraries :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.PackedStringArray := null;
      Get_Android_Manifest_Activity_Element_Contents :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.GString := null;
      Get_Android_Manifest_Application_Element_Contents :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.GString := null;
      Get_Android_Manifest_Element_Contents :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.GString := null;
      Update_Android_Prebuilt_Manifest :
        access function
          (Self          : in out Extended;
           Platform      : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Manifest_Data : Godot.PackedByteArray)
          return Godot.PackedByteArray := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "EditorExportPlugin", Runs_In_Editor, Notification);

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

end Godot.EditorExportPlugin;
