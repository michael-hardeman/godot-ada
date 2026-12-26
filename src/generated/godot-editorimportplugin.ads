--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.ResourceImporter;
with Godot.Signals;

package Godot.EditorImportPlugin is

   type EditorImportPlugin is new Godot.ResourceImporter.ResourceImporter with null record;

   --  A new EditorImportPlugin, like EditorImportPlugin.new () in GDScript.
   function Create return EditorImportPlugin'Class;

   function Append_Import_External_Resource
     (Self                 : Godot.EditorImportPlugin.EditorImportPlugin;
      Path                 : Godot.GString;
      Custom_Options       : Godot.Dictionary := Godot.Empty;
      Custom_Importer      : Godot.GString := "";
      Generator_Parameters : Godot.Variant := Godot.NIL) return Godot.Global_Scope.Error;

   --  Append_Import_External_Resource, raising Godot_Error unless the result is OK.
   procedure Append_Import_External_Resource
     (Self                 : Godot.EditorImportPlugin.EditorImportPlugin;
      Path                 : Godot.GString;
      Custom_Options       : Godot.Dictionary := Godot.Empty;
      Custom_Importer      : Godot.GString := "";
      Generator_Parameters : Godot.Variant := Godot.NIL);

   --  Make Extended, an Ada type derived from EditorImportPlugin, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Importer_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Visible_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Preset_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Preset_Name :
        access function
          (Self         : in out Extended;
           Preset_Index : Integer)
          return Godot.GString := null;
      Get_Recognized_Extensions :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Import_Options :
        access function
          (Self         : in out Extended;
           Path         : Godot.GString;
           Preset_Index : Integer)
          return Godot.GArray := null;
      Get_Save_Extension :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Resource_Type :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Priority :
        access function
          (Self : in out Extended)
          return Float := null;
      Get_Import_Order :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Format_Version :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Option_Visibility :
        access function
          (Self        : in out Extended;
           Path        : Godot.GString;
           Option_Name : Godot.StringName;
           Options     : Godot.Dictionary)
          return Boolean := null;
      Import :
        access function
          (Self              : in out Extended;
           Source_File       : Godot.GString;
           Save_Path         : Godot.GString;
           Options           : Godot.Dictionary;
           Platform_Variants : Godot.GArray;
           Gen_Files         : Godot.GArray)
          return Godot.Global_Scope.Error := null;
      Can_Import_Threaded :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Build_Dependencies :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.PackedStringArray := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "EditorImportPlugin", Runs_In_Editor, Notification);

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

end Godot.EditorImportPlugin;
