--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Godot.Script;
with System;
limited with Godot.ScriptLanguage;

package Godot.ScriptExtension is

   type ScriptExtension is new Godot.Script.Script with null record;

   --  A new ScriptExtension, like ScriptExtension.new () in GDScript.
   function Create return ScriptExtension'Class;

   --  Make Extended, an Ada type derived from ScriptExtension, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Editor_Can_Reload_From_File :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Placeholder_Erased :
        access procedure
          (Self        : in out Extended;
           Placeholder : System.Address) := null;
      Can_Instantiate :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Base_Script :
        access function
          (Self : in out Extended)
          return Godot.Script.Script'Class := null;
      Get_Global_Name :
        access function
          (Self : in out Extended)
          return Godot.StringName := null;
      Inherits_Script :
        access function
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class)
          return Boolean := null;
      Get_Instance_Base_Type :
        access function
          (Self : in out Extended)
          return Godot.StringName := null;
      Instance_Create :
        access function
          (Self       : in out Extended;
           For_Object : Godot.Object.Object'Class)
          return System.Address := null;
      Placeholder_Instance_Create :
        access function
          (Self       : in out Extended;
           For_Object : Godot.Object.Object'Class)
          return System.Address := null;
      Has_Source_Code :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Source_Code :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Set_Source_Code :
        access procedure
          (Self : in out Extended;
           Code : Godot.GString) := null;
      Reload :
        access function
          (Self       : in out Extended;
           Keep_State : Boolean)
          return Godot.Global_Scope.Error := null;
      Get_Doc_Class_Name :
        access function
          (Self : in out Extended)
          return Godot.StringName := null;
      Get_Documentation :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Class_Icon_Path :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Has_Method :
        access function
          (Self   : in out Extended;
           Method : Godot.StringName)
          return Boolean := null;
      Has_Static_Method :
        access function
          (Self   : in out Extended;
           Method : Godot.StringName)
          return Boolean := null;
      Get_Script_Method_Argument_Count :
        access function
          (Self   : in out Extended;
           Method : Godot.StringName)
          return Godot.Variant := null;
      Get_Method_Info :
        access function
          (Self   : in out Extended;
           Method : Godot.StringName)
          return Godot.Dictionary := null;
      Is_Tool :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Is_Valid :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Is_Abstract :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Language :
        access function
          (Self : in out Extended)
          return Godot.ScriptLanguage.ScriptLanguage'Class := null;
      Has_Script_Signal :
        access function
          (Self   : in out Extended;
           Signal : Godot.StringName)
          return Boolean := null;
      Get_Script_Signal_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Has_Property_Default_Value :
        access function
          (Self     : in out Extended;
           Property : Godot.StringName)
          return Boolean := null;
      Get_Property_Default_Value :
        access function
          (Self     : in out Extended;
           Property : Godot.StringName)
          return Godot.Variant := null;
      Update_Exports :
        access procedure
          (Self : in out Extended) := null;
      Get_Script_Method_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Script_Property_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Member_Line :
        access function
          (Self   : in out Extended;
           Member : Godot.StringName)
          return Integer := null;
      Get_Constants :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      Get_Members :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Is_Placeholder_Fallback_Enabled :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Rpc_Config :
        access function
          (Self : in out Extended)
          return Godot.Variant := null;
      Instance_Has :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class)
          return Boolean := null;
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

end Godot.ScriptExtension;
