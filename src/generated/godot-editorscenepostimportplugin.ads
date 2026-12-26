--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
limited with Godot.Node;
limited with Godot.Resource;

package Godot.EditorScenePostImportPlugin is

   type EditorScenePostImportPlugin is new Godot.RefCounted.RefCounted with null record;

   type InternalImportCategory is
     (INTERNAL_IMPORT_CATEGORY_NODE,
      INTERNAL_IMPORT_CATEGORY_MESH_3D_NODE,
      INTERNAL_IMPORT_CATEGORY_MESH,
      INTERNAL_IMPORT_CATEGORY_MATERIAL,
      INTERNAL_IMPORT_CATEGORY_ANIMATION,
      INTERNAL_IMPORT_CATEGORY_ANIMATION_NODE,
      INTERNAL_IMPORT_CATEGORY_SKELETON_3D_NODE,
      INTERNAL_IMPORT_CATEGORY_MAX);
   for InternalImportCategory use
     (INTERNAL_IMPORT_CATEGORY_NODE => 0,
      INTERNAL_IMPORT_CATEGORY_MESH_3D_NODE => 1,
      INTERNAL_IMPORT_CATEGORY_MESH => 2,
      INTERNAL_IMPORT_CATEGORY_MATERIAL => 3,
      INTERNAL_IMPORT_CATEGORY_ANIMATION => 4,
      INTERNAL_IMPORT_CATEGORY_ANIMATION_NODE => 5,
      INTERNAL_IMPORT_CATEGORY_SKELETON_3D_NODE => 6,
      INTERNAL_IMPORT_CATEGORY_MAX => 7);
   for InternalImportCategory'Size use 64;

   --  A new EditorScenePostImportPlugin, like EditorScenePostImportPlugin.new () in GDScript.
   function Create return EditorScenePostImportPlugin'Class;

   function Get_Option_Value
     (Self : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin;
      Name : Godot.StringName) return Godot.Variant;

   procedure Add_Import_Option
     (Self  : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin;
      Name  : Godot.GString;
      Value : Godot.Variant);

   procedure Add_Import_Option_Advanced
     (Self          : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin;
      Type_Value    : Godot.Variant_Type;
      Name          : Godot.GString;
      Default_Value : Godot.Variant;
      Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
      Hint_String   : Godot.GString := +"";
      Usage_Flags   : Integer := 6);

   --  Make Extended, an Ada type derived from EditorScenePostImportPlugin, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Internal_Import_Options :
        access procedure
          (Self     : in out Extended;
           Category : Integer) := null;
      Get_Internal_Option_Visibility :
        access function
          (Self          : in out Extended;
           Category      : Integer;
           For_Animation : Boolean;
           Option        : Godot.GString)
          return Godot.Variant := null;
      Get_Internal_Option_Update_View_Required :
        access function
          (Self     : in out Extended;
           Category : Integer;
           Option   : Godot.GString)
          return Godot.Variant := null;
      Internal_Process :
        access procedure
          (Self           : in out Extended;
           Category       : Integer;
           Base_Node      : Godot.Node.Node'Class;
           Node_Value     : Godot.Node.Node'Class;
           Resource_Value : Godot.Resource.Resource'Class) := null;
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
      Pre_Process :
        access procedure
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class) := null;
      Post_Process :
        access procedure
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorScenePostImportPlugin;
