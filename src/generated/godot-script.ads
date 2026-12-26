--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Godot.Resource;

package Godot.Script is

   type Script is new Godot.Resource.Resource with null record;

   function Can_Instantiate (Self : Godot.Script.Script) return Boolean;

   function Has_Source_Code (Self : Godot.Script.Script) return Boolean;

   function Get_Source_Code (Self : Godot.Script.Script) return Godot.GString;

   procedure Set_Source_Code (Self : Godot.Script.Script; Source : Godot.GString);

   function Reload (Self : Godot.Script.Script; Keep_State : Boolean := False) return Godot.Global_Scope.Error;

   function Get_Base_Script (Self : Godot.Script.Script) return Godot.Script.Script'Class;

   function Get_Instance_Base_Type (Self : Godot.Script.Script) return Godot.StringName;

   function Get_Global_Name (Self : Godot.Script.Script) return Godot.StringName;

   function Has_Script_Method (Self : Godot.Script.Script; Method_Name : Godot.StringName) return Boolean;

   function Has_Script_Signal (Self : Godot.Script.Script; Signal_Name : Godot.StringName) return Boolean;

   function Get_Script_Property_List (Self : Godot.Script.Script) return Godot.GArray;

   function Get_Script_Method_List (Self : Godot.Script.Script) return Godot.GArray;

   function Get_Script_Signal_List (Self : Godot.Script.Script) return Godot.GArray;

   function Get_Script_Constant_Map (Self : Godot.Script.Script) return Godot.Dictionary;

   function Get_Property_Default_Value (Self : Godot.Script.Script; Property : Godot.StringName) return Godot.Variant;

   function Is_Tool (Self : Godot.Script.Script) return Boolean;

   function Is_Abstract (Self : Godot.Script.Script) return Boolean;

   function Get_Rpc_Config (Self : Godot.Script.Script) return Godot.Variant;

   function Instance_Has (Self : Godot.Script.Script; Base_Object : Godot.Object.Object'Class) return Boolean;

   --  Make Extended, an Ada type derived from Script, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Script.Script with private;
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

end Godot.Script;
