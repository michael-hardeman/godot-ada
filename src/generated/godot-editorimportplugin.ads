--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.ResourceImporter;

package Godot.EditorImportPlugin is

   type EditorImportPlugin is new Godot.ResourceImporter.ResourceImporter with null record;

   --  A new EditorImportPlugin, like EditorImportPlugin.new () in GDScript.
   function Create return EditorImportPlugin'Class;

   function Append_Import_External_Resource
     (Self                 : Godot.EditorImportPlugin.EditorImportPlugin;
      Path                 : Godot.GString;
      Custom_Options       : Godot.Dictionary := Godot.Empty;
      Custom_Importer      : Godot.GString := +"";
      Generator_Parameters : Godot.Variant := Godot.NIL) return Godot.Global_Scope.Error;

   --  Make Extended, an Ada type derived from EditorImportPlugin, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorImportPlugin;
