--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.EditorSceneFormatImporter is

   --  Imports scenes from third-parties' 3D files.
   --
   --  EditorSceneFormatImporter allows to define an importer script for a third-party 3D format.
   --  To use EditorSceneFormatImporter, register it using the EditorPlugin.Add_Scene_Format_Importer_Plugin
   --  method first.
   type EditorSceneFormatImporter is new Godot.RefCounted.RefCounted with null record;

   type ImportFlags is new Interfaces.Unsigned_64;
   --  Unused flag (this has no effect when enabled).
   IMPORT_SCENE                          : constant ImportFlags := 1;
   --  Import animations from the 3D scene. When importing a scene as an AnimationLibrary, this flag is always
   --  enabled.
   IMPORT_ANIMATION                      : constant ImportFlags := 2;
   --  Unused flag (this has no effect when enabled).
   IMPORT_FAIL_ON_MISSING_DEPENDENCIES   : constant ImportFlags := 4;
   --  If true, generate vertex tangents using Mikktspace (http://www.mikktspace.com/) if the input meshes don't
   --  have tangent data. When possible, it's recommended to let the 3D modeling software generate tangents on
   --  export instead of relying on this option. Tangents are required for correct display of normal and height
   --  maps, along with any material/shader features that require tangents.
   --  If you don't need material features that require tangents, disabling this can reduce output file size and
   --  speed up importing if the source 3D file doesn't contain tangents.
   IMPORT_GENERATE_TANGENT_ARRAYS        : constant ImportFlags := 8;
   --  If checked, use named Skins for animation. The MeshInstance3D node contains 3 properties of relevance
   --  here: a skeleton NodePath pointing to the Skeleton3D node (usually ..), a mesh, and a skin:
   --  - The Skeleton3D node contains a list of bones with names, their pose and rest, a name, and a parent bone.
   --  - The mesh is all of the raw vertex data needed to display a mesh. In terms of the mesh, it knows how
   --  vertices are weight-painted and uses some internal numbering often imported from 3D modeling software.
   --  - The skin contains the information necessary to bind this mesh onto this Skeleton3D. For each of the
   --  internal bone IDs chosen by the 3D modeling software, it contains two things. Firstly, a matrix known as
   --  the Bind Pose Matrix, Inverse Bind Matrix, or IBM for short. Secondly, the Skin contains each bone's name
   --  (if this flag is enabled), or the bone's index within the Skeleton3D list (if this flag is disabled).
   --  Together, this information is enough to tell Godot how to use the bone poses in the Skeleton3D node to
   --  render the mesh from each MeshInstance3D. Note that each MeshInstance3D may share binds, as is common in
   --  models exported from Blender, or each MeshInstance3D may use a separate Skin object, as is common in
   --  models exported from other tools such as Maya.
   IMPORT_USE_NAMED_SKIN_BINDS           : constant ImportFlags := 16;
   --  Ignore meshes and materials on import. When importing a scene as an AnimationLibrary, this flag is always
   --  enabled.
   IMPORT_DISCARD_MESHES_AND_MATERIALS   : constant ImportFlags := 32;
   --  If true, mesh compression will not be used. Consider enabling if you notice blocky artifacts in your mesh
   --  normals or UVs, or if you have meshes that are larger than a few thousand meters in each direction.
   IMPORT_FORCE_DISABLE_MESH_COMPRESSION : constant ImportFlags := 64;

   --  A new EditorSceneFormatImporter, like EditorSceneFormatImporter.new () in GDScript.
   function Create return EditorSceneFormatImporter'Class;

   --  Add a specific import option (name and default value only). This function can only be called from
   --  Get_Import_Options.
   procedure Add_Import_Option
     (Self  : Godot.EditorSceneFormatImporter.EditorSceneFormatImporter;
      Name  : Godot.GString;
      Value : Godot.Variant);

   --  Add a specific import option. This function can only be called from Get_Import_Options.
   procedure Add_Import_Option_Advanced
     (Self          : Godot.EditorSceneFormatImporter.EditorSceneFormatImporter;
      Type_Value    : Godot.Variant_Type;
      Name          : Godot.GString;
      Default_Value : Godot.Variant;
      Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
      Hint_String   : Godot.GString := "";
      Usage_Flags   : Integer := 6);

   --  Make Extended, an Ada type derived from EditorSceneFormatImporter, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorSceneFormatImporter.EditorSceneFormatImporter with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Return supported file extensions for this scene importer.
      Get_Extensions :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Perform the bulk of the scene import logic here, for example using GLTFDocument or FBXDocument.
      Import_Scene :
        access function
          (Self    : in out Extended;
           Path    : Godot.GString;
           Flags   : Interfaces.Unsigned_32;
           Options : Godot.Dictionary)
          return Godot.Object.Object'Class := null;
      --  Override to add general import options. These will appear in the main import dock on the editor. Add
      --  options via Add_Import_Option and Add_Import_Option_Advanced.
      --  Note: All EditorSceneFormatImporter and EditorScenePostImportPlugin instances will add options for
      --  all files. It is good practice to check the file extension when Path is non-empty.
      --  When the user is editing project settings, Path will be empty. It is recommended to add all options
      --  when Path is empty to allow the user to customize Import Defaults.
      Get_Import_Options :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
      --  Should return true to show the given option, false to hide the given option, or null to ignore.
      Get_Option_Visibility :
        access function
          (Self          : in out Extended;
           Path          : Godot.GString;
           For_Animation : Boolean;
           Option        : Godot.GString)
          return Godot.Variant := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "EditorSceneFormatImporter", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
          Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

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
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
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
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorSceneFormatImporter;
