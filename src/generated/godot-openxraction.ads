--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.OpenXRAction is

   type OpenXRAction is new Godot.Resource.Resource with null record;

   type ActionType is
     (OPENXR_ACTION_BOOL,
      OPENXR_ACTION_FLOAT,
      OPENXR_ACTION_VECTOR2,
      OPENXR_ACTION_POSE);
   for ActionType use
     (OPENXR_ACTION_BOOL => 0,
      OPENXR_ACTION_FLOAT => 1,
      OPENXR_ACTION_VECTOR2 => 2,
      OPENXR_ACTION_POSE => 3);
   for ActionType'Size use 64;

   --  A new OpenXRAction, like OpenXRAction.new () in GDScript.
   function Create return OpenXRAction'Class;

   procedure Set_Localized_Name (Self : Godot.OpenXRAction.OpenXRAction; Localized_Name : Godot.GString);

   function Get_Localized_Name (Self : Godot.OpenXRAction.OpenXRAction) return Godot.GString;

   procedure Set_Action_Type (Self : Godot.OpenXRAction.OpenXRAction; Action_Type : Godot.OpenXRAction.ActionType);

   function Get_Action_Type (Self : Godot.OpenXRAction.OpenXRAction) return Godot.OpenXRAction.ActionType;

   procedure Set_Toplevel_Paths (Self : Godot.OpenXRAction.OpenXRAction; Toplevel_Paths : Godot.PackedStringArray);

   function Get_Toplevel_Paths (Self : Godot.OpenXRAction.OpenXRAction) return Godot.PackedStringArray;

   --  Make Extended, an Ada type derived from OpenXRAction, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRAction.OpenXRAction with private;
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

end Godot.OpenXRAction;
