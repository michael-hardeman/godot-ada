--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.Shortcut;

package Godot.EditorSettings is

   type EditorSettings is new Godot.Resource.Resource with null record;

   NOTIFICATION_EDITOR_SETTINGS_CHANGED : constant := 10000;

   --  A new EditorSettings, like EditorSettings.new () in GDScript.
   function Create return EditorSettings'Class;

   function Has_Setting (Self : Godot.EditorSettings.EditorSettings; Name : Godot.GString) return Boolean;

   procedure Set_Setting
     (Self  : Godot.EditorSettings.EditorSettings;
      Name  : Godot.GString;
      Value : Godot.Variant);

   function Get_Setting (Self : Godot.EditorSettings.EditorSettings; Name : Godot.GString) return Godot.Variant;

   procedure Erase (Self : Godot.EditorSettings.EditorSettings; Property : Godot.GString);

   procedure Set_Initial_Value
     (Self           : Godot.EditorSettings.EditorSettings;
      Name           : Godot.StringName;
      Value          : Godot.Variant;
      Update_Current : Boolean);

   procedure Add_Property_Info (Self : Godot.EditorSettings.EditorSettings; Info : Godot.Dictionary);

   procedure Set_Project_Metadata
     (Self    : Godot.EditorSettings.EditorSettings;
      Section : Godot.GString;
      Key     : Godot.GString;
      Data    : Godot.Variant);

   function Get_Project_Metadata
     (Self    : Godot.EditorSettings.EditorSettings;
      Section : Godot.GString;
      Key     : Godot.GString;
      Default : Godot.Variant := Godot.NIL) return Godot.Variant;

   procedure Set_Favorites (Self : Godot.EditorSettings.EditorSettings; Dirs : Godot.PackedStringArray);

   function Get_Favorites (Self : Godot.EditorSettings.EditorSettings) return Godot.PackedStringArray;

   procedure Set_Recent_Dirs (Self : Godot.EditorSettings.EditorSettings; Dirs : Godot.PackedStringArray);

   function Get_Recent_Dirs (Self : Godot.EditorSettings.EditorSettings) return Godot.PackedStringArray;

   --  Godot types: Actions_List is Array[InputEvent].
   procedure Set_Builtin_Action_Override
     (Self         : Godot.EditorSettings.EditorSettings;
      Name         : Godot.GString;
      Actions_List : Godot.GArray);

   procedure Add_Shortcut
     (Self           : Godot.EditorSettings.EditorSettings;
      Path           : Godot.GString;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class);

   procedure Remove_Shortcut (Self : Godot.EditorSettings.EditorSettings; Path : Godot.GString);

   function Is_Shortcut
     (Self  : Godot.EditorSettings.EditorSettings;
      Path  : Godot.GString;
      Event : Godot.InputEvent.InputEvent'Class) return Boolean;

   function Has_Shortcut (Self : Godot.EditorSettings.EditorSettings; Path : Godot.GString) return Boolean;

   function Get_Shortcut
     (Self : Godot.EditorSettings.EditorSettings;
      Path : Godot.GString) return Godot.Shortcut.Shortcut'Class;

   function Get_Shortcut_List (Self : Godot.EditorSettings.EditorSettings) return Godot.PackedStringArray;

   function Check_Changed_Settings_In_Group
     (Self           : Godot.EditorSettings.EditorSettings;
      Setting_Prefix : Godot.GString) return Boolean;

   function Get_Changed_Settings (Self : Godot.EditorSettings.EditorSettings) return Godot.PackedStringArray;

   procedure Mark_Setting_Changed (Self : Godot.EditorSettings.EditorSettings; Setting : Godot.GString);

   --  Make Extended, an Ada type derived from EditorSettings, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorSettings.EditorSettings with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "EditorSettings", Runs_In_Editor, Notification);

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

end Godot.EditorSettings;
