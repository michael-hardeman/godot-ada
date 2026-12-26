--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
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
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorSettings.EditorSettings with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorSettings;
