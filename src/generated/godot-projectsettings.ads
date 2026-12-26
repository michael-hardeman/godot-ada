--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;

package Godot.ProjectSettings is

   type ProjectSettings is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return ProjectSettings;

   --  A new ProjectSettings, like ProjectSettings.new () in GDScript.
   function Create return ProjectSettings'Class;

   function Has_Setting (Self : Godot.ProjectSettings.ProjectSettings; Name : Godot.GString) return Boolean;

   procedure Set_Setting
     (Self  : Godot.ProjectSettings.ProjectSettings;
      Name  : Godot.GString;
      Value : Godot.Variant);

   function Get_Setting
     (Self          : Godot.ProjectSettings.ProjectSettings;
      Name          : Godot.GString;
      Default_Value : Godot.Variant := Godot.NIL) return Godot.Variant;

   function Get_Setting_With_Override
     (Self : Godot.ProjectSettings.ProjectSettings;
      Name : Godot.StringName) return Godot.Variant;

   --  Godot types: the result is Array[Dictionary].
   function Get_Global_Class_List (Self : Godot.ProjectSettings.ProjectSettings) return Godot.GArray;

   function Get_Setting_With_Override_And_Custom_Features
     (Self     : Godot.ProjectSettings.ProjectSettings;
      Name     : Godot.StringName;
      Features : Godot.PackedStringArray) return Godot.Variant;

   procedure Set_Order
     (Self     : Godot.ProjectSettings.ProjectSettings;
      Name     : Godot.GString;
      Position : Integer);

   function Get_Order (Self : Godot.ProjectSettings.ProjectSettings; Name : Godot.GString) return Integer;

   procedure Set_Initial_Value
     (Self  : Godot.ProjectSettings.ProjectSettings;
      Name  : Godot.GString;
      Value : Godot.Variant);

   procedure Set_As_Basic
     (Self  : Godot.ProjectSettings.ProjectSettings;
      Name  : Godot.GString;
      Basic : Boolean);

   procedure Set_As_Internal
     (Self     : Godot.ProjectSettings.ProjectSettings;
      Name     : Godot.GString;
      Internal : Boolean);

   procedure Add_Property_Info (Self : Godot.ProjectSettings.ProjectSettings; Hint : Godot.Dictionary);

   procedure Set_Restart_If_Changed
     (Self    : Godot.ProjectSettings.ProjectSettings;
      Name    : Godot.GString;
      Restart : Boolean);

   procedure Clear (Self : Godot.ProjectSettings.ProjectSettings; Name : Godot.GString);

   function Localize_Path (Self : Godot.ProjectSettings.ProjectSettings; Path : Godot.GString) return Godot.GString;

   function Globalize_Path (Self : Godot.ProjectSettings.ProjectSettings; Path : Godot.GString) return Godot.GString;

   function Save (Self : Godot.ProjectSettings.ProjectSettings) return Godot.Global_Scope.Error;

   --  Save, raising Godot_Error unless the result is OK.
   procedure Save (Self : Godot.ProjectSettings.ProjectSettings);

   function Load_Resource_Pack
     (Self          : Godot.ProjectSettings.ProjectSettings;
      Pack          : Godot.GString;
      Replace_Files : Boolean := True;
      Offset        : Integer := 0) return Boolean;

   function Save_Custom
     (Self : Godot.ProjectSettings.ProjectSettings;
      File : Godot.GString) return Godot.Global_Scope.Error;

   --  Save_Custom, raising Godot_Error unless the result is OK.
   procedure Save_Custom (Self : Godot.ProjectSettings.ProjectSettings; File : Godot.GString);

   function Get_Changed_Settings (Self : Godot.ProjectSettings.ProjectSettings) return Godot.PackedStringArray;

   function Check_Changed_Settings_In_Group
     (Self           : Godot.ProjectSettings.ProjectSettings;
      Setting_Prefix : Godot.GString) return Boolean;

   --  The methods above, called on the Singleton.
   function Has_Setting (Name : Godot.GString) return Boolean;
   procedure Set_Setting (Name : Godot.GString; Value : Godot.Variant);
   function Get_Setting (Name : Godot.GString; Default_Value : Godot.Variant := Godot.NIL) return Godot.Variant;
   function Get_Setting_With_Override (Name : Godot.StringName) return Godot.Variant;
   function Get_Global_Class_List return Godot.GArray;
   function Get_Setting_With_Override_And_Custom_Features
     (Name     : Godot.StringName;
      Features : Godot.PackedStringArray) return Godot.Variant;
   procedure Set_Order (Name : Godot.GString; Position : Integer);
   function Get_Order (Name : Godot.GString) return Integer;
   procedure Set_Initial_Value (Name : Godot.GString; Value : Godot.Variant);
   procedure Set_As_Basic (Name : Godot.GString; Basic : Boolean);
   procedure Set_As_Internal (Name : Godot.GString; Internal : Boolean);
   procedure Add_Property_Info (Hint : Godot.Dictionary);
   procedure Set_Restart_If_Changed (Name : Godot.GString; Restart : Boolean);
   procedure Clear (Name : Godot.GString);
   function Localize_Path (Path : Godot.GString) return Godot.GString;
   function Globalize_Path (Path : Godot.GString) return Godot.GString;
   function Save return Godot.Global_Scope.Error;
   procedure Save;
   function Load_Resource_Pack
     (Pack          : Godot.GString;
      Replace_Files : Boolean := True;
      Offset        : Integer := 0) return Boolean;
   function Save_Custom (File : Godot.GString) return Godot.Global_Scope.Error;
   procedure Save_Custom (File : Godot.GString);
   function Get_Changed_Settings return Godot.PackedStringArray;
   function Check_Changed_Settings_In_Group (Setting_Prefix : Godot.GString) return Boolean;

   --  Make Extended, an Ada type derived from ProjectSettings, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ProjectSettings.ProjectSettings with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ProjectSettings;
