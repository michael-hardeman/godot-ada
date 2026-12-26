--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Godot.RefCounted;
with Interfaces;

package Godot.EditorSceneFormatImporter is

   type EditorSceneFormatImporter is new Godot.RefCounted.RefCounted with null record;

   type ImportFlags is new Interfaces.Unsigned_64;
   IMPORT_SCENE                          : constant ImportFlags := 1;
   IMPORT_ANIMATION                      : constant ImportFlags := 2;
   IMPORT_FAIL_ON_MISSING_DEPENDENCIES   : constant ImportFlags := 4;
   IMPORT_GENERATE_TANGENT_ARRAYS        : constant ImportFlags := 8;
   IMPORT_USE_NAMED_SKIN_BINDS           : constant ImportFlags := 16;
   IMPORT_DISCARD_MESHES_AND_MATERIALS   : constant ImportFlags := 32;
   IMPORT_FORCE_DISABLE_MESH_COMPRESSION : constant ImportFlags := 64;

   --  A new EditorSceneFormatImporter, like EditorSceneFormatImporter.new () in GDScript.
   function Create return EditorSceneFormatImporter'Class;

   procedure Add_Import_Option
     (Self  : Godot.EditorSceneFormatImporter.EditorSceneFormatImporter;
      Name  : Godot.GString;
      Value : Godot.Variant);

   procedure Add_Import_Option_Advanced
     (Self          : Godot.EditorSceneFormatImporter.EditorSceneFormatImporter;
      Type_Value    : Godot.Variant_Type;
      Name          : Godot.GString;
      Default_Value : Godot.Variant;
      Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
      Hint_String   : Godot.GString := +"";
      Usage_Flags   : Integer := 6);

   --  Make Extended, an Ada type derived from EditorSceneFormatImporter, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorSceneFormatImporter.EditorSceneFormatImporter with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Extensions :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Import_Scene :
        access function
          (Self    : in out Extended;
           Path    : Godot.GString;
           Flags   : Interfaces.Unsigned_32;
           Options : Godot.Dictionary)
          return Godot.Object.Object'Class := null;
      Get_Import_Options :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
      Get_Option_Visibility :
        access function
          (Self          : in out Extended;
           Path          : Godot.GString;
           For_Animation : Boolean;
           Option        : Godot.GString)
          return Godot.Variant := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorSceneFormatImporter;
