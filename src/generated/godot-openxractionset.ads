--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.OpenXRAction;

package Godot.OpenXRActionSet is

   type OpenXRActionSet is new Godot.Resource.Resource with null record;

   --  A new OpenXRActionSet, like OpenXRActionSet.new () in GDScript.
   function Create return OpenXRActionSet'Class;

   procedure Set_Localized_Name (Self : Godot.OpenXRActionSet.OpenXRActionSet; Localized_Name : Godot.GString);

   function Get_Localized_Name (Self : Godot.OpenXRActionSet.OpenXRActionSet) return Godot.GString;

   procedure Set_Priority (Self : Godot.OpenXRActionSet.OpenXRActionSet; Priority : Integer);

   function Get_Priority (Self : Godot.OpenXRActionSet.OpenXRActionSet) return Integer;

   function Get_Action_Count (Self : Godot.OpenXRActionSet.OpenXRActionSet) return Integer;

   procedure Set_Actions (Self : Godot.OpenXRActionSet.OpenXRActionSet; Actions : Godot.GArray);

   function Get_Actions (Self : Godot.OpenXRActionSet.OpenXRActionSet) return Godot.GArray;

   procedure Add_Action
     (Self   : Godot.OpenXRActionSet.OpenXRActionSet;
      Action : Godot.OpenXRAction.OpenXRAction'Class);

   procedure Remove_Action
     (Self   : Godot.OpenXRActionSet.OpenXRActionSet;
      Action : Godot.OpenXRAction.OpenXRAction'Class);

   --  Make Extended, an Ada type derived from OpenXRActionSet, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRActionSet.OpenXRActionSet with private;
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

end Godot.OpenXRActionSet;
