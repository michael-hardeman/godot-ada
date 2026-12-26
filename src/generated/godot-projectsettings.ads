--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;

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

   function Load_Resource_Pack
     (Self          : Godot.ProjectSettings.ProjectSettings;
      Pack          : Godot.GString;
      Replace_Files : Boolean := True;
      Offset        : Integer := 0) return Boolean;

   function Save_Custom
     (Self : Godot.ProjectSettings.ProjectSettings;
      File : Godot.GString) return Godot.Global_Scope.Error;

   function Get_Changed_Settings (Self : Godot.ProjectSettings.ProjectSettings) return Godot.PackedStringArray;

   function Check_Changed_Settings_In_Group
     (Self           : Godot.ProjectSettings.ProjectSettings;
      Setting_Prefix : Godot.GString) return Boolean;

   --  Make Extended, an Ada type derived from ProjectSettings, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ProjectSettings.ProjectSettings with private;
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

end Godot.ProjectSettings;
