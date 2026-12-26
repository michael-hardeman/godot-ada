--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;

package Godot.EditorFeatureProfile is

   type EditorFeatureProfile is new Godot.RefCounted.RefCounted with null record;

   type Feature is
     (FEATURE_3D,
      FEATURE_SCRIPT,
      FEATURE_ASSET_LIB,
      FEATURE_SCENE_TREE,
      FEATURE_NODE_DOCK,
      FEATURE_FILESYSTEM_DOCK,
      FEATURE_IMPORT_DOCK,
      FEATURE_HISTORY_DOCK,
      FEATURE_GAME,
      FEATURE_SIGNALS_DOCK,
      FEATURE_GROUPS_DOCK,
      FEATURE_MAX);
   for Feature use
     (FEATURE_3D => 0,
      FEATURE_SCRIPT => 1,
      FEATURE_ASSET_LIB => 2,
      FEATURE_SCENE_TREE => 3,
      FEATURE_NODE_DOCK => 4,
      FEATURE_FILESYSTEM_DOCK => 5,
      FEATURE_IMPORT_DOCK => 6,
      FEATURE_HISTORY_DOCK => 7,
      FEATURE_GAME => 8,
      FEATURE_SIGNALS_DOCK => 9,
      FEATURE_GROUPS_DOCK => 10,
      FEATURE_MAX => 11);
   for Feature'Size use 64;

   --  A new EditorFeatureProfile, like EditorFeatureProfile.new () in GDScript.
   function Create return EditorFeatureProfile'Class;

   procedure Set_Disable_Class
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName;
      Disable    : Boolean);

   function Is_Class_Disabled
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName) return Boolean;

   procedure Set_Disable_Class_Editor
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName;
      Disable    : Boolean);

   function Is_Class_Editor_Disabled
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName) return Boolean;

   procedure Set_Disable_Class_Property
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName;
      Property   : Godot.StringName;
      Disable    : Boolean);

   function Is_Class_Property_Disabled
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName;
      Property   : Godot.StringName) return Boolean;

   procedure Set_Disable_Feature
     (Self          : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Feature_Value : Godot.EditorFeatureProfile.Feature;
      Disable       : Boolean);

   function Is_Feature_Disabled
     (Self          : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Feature_Value : Godot.EditorFeatureProfile.Feature) return Boolean;

   function Get_Feature_Name
     (Self          : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Feature_Value : Godot.EditorFeatureProfile.Feature) return Godot.GString;

   function Save_To_File
     (Self : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Path : Godot.GString) return Godot.Global_Scope.Error;

   function Load_From_File
     (Self : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Make Extended, an Ada type derived from EditorFeatureProfile, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorFeatureProfile.EditorFeatureProfile with private;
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

end Godot.EditorFeatureProfile;
