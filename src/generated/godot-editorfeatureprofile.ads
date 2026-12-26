--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;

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

   --  Save_To_File, raising Godot_Error unless the result is OK.
   procedure Save_To_File (Self : Godot.EditorFeatureProfile.EditorFeatureProfile; Path : Godot.GString);

   function Load_From_File
     (Self : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Load_From_File, raising Godot_Error unless the result is OK.
   procedure Load_From_File (Self : Godot.EditorFeatureProfile.EditorFeatureProfile; Path : Godot.GString);

   --  Make Extended, an Ada type derived from EditorFeatureProfile, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorFeatureProfile.EditorFeatureProfile with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "EditorFeatureProfile", Runs_In_Editor, Notification);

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

end Godot.EditorFeatureProfile;
