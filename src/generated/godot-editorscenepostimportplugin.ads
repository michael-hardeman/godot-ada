--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.Node;
limited with Godot.Resource;

package Godot.EditorScenePostImportPlugin is

   --  Plugin to control and modifying the process of importing a scene.
   --
   --  This plugin type exists to modify the process of importing scenes, allowing to change the content as well
   --  as add importer options at every stage of the process.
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

   --  Query the value of an option. This function can only be called from those querying visibility, or
   --  processing.
   function Get_Option_Value
     (Self : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin;
      Name : Godot.StringName) return Godot.Variant;

   --  Add a specific import option (name and default value only). This function can only be called from
   --  Get_Import_Options and Get_Internal_Import_Options.
   procedure Add_Import_Option
     (Self  : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin;
      Name  : Godot.GString;
      Value : Godot.Variant);

   --  Add a specific import option. This function can only be called from Get_Import_Options and
   --  Get_Internal_Import_Options.
   procedure Add_Import_Option_Advanced
     (Self          : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin;
      Type_Value    : Godot.Variant_Type;
      Name          : Godot.GString;
      Default_Value : Godot.Variant;
      Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
      Hint_String   : Godot.GString := "";
      Usage_Flags   : Integer := 6);

   --  Make Extended, an Ada type derived from EditorScenePostImportPlugin, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin with private;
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
      --  Override to add internal import options. These will appear in the 3D scene import dialog. Add
      --  options via Add_Import_Option and Add_Import_Option_Advanced.
      Get_Internal_Import_Options :
        access procedure
          (Self     : in out Extended;
           Category : Integer) := null;
      --  Should return true to show the given option, false to hide the given option, or null to ignore.
      Get_Internal_Option_Visibility :
        access function
          (Self          : in out Extended;
           Category      : Integer;
           For_Animation : Boolean;
           Option        : Godot.GString)
          return Godot.Variant := null;
      --  Should return true if the 3D view of the import dialog needs to update when changing the given
      --  option.
      Get_Internal_Option_Update_View_Required :
        access function
          (Self     : in out Extended;
           Category : Integer;
           Option   : Godot.GString)
          return Godot.Variant := null;
      --  Process a specific node or resource for a given category.
      Internal_Process :
        access procedure
          (Self           : in out Extended;
           Category       : Integer;
           Base_Node      : Godot.Node.Node'Class;
           Node_Value     : Godot.Node.Node'Class;
           Resource_Value : Godot.Resource.Resource'Class) := null;
      --  Override to add general import options. These will appear in the main import dock on the editor. Add
      --  options via Add_Import_Option and Add_Import_Option_Advanced.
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
      --  Pre-process the scene. This function is called right after the scene format loader loaded the scene
      --  and no changes have been made.
      --  Pre-process may be used to adjust internal import options in the "nodes", "meshes", "animations" or
      --  "materials" keys inside get_option_value("_subresources").
      Pre_Process :
        access procedure
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class) := null;
      --  Post-process the scene. This function is called after the final scene has been configured.
      Post_Process :
        access procedure
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "EditorScenePostImportPlugin", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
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

end Godot.EditorScenePostImportPlugin;
