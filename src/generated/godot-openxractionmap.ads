--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.OpenXRActionSet;
limited with Godot.OpenXRInteractionProfile;

package Godot.OpenXRActionMap is

   type OpenXRActionMap is new Godot.Resource.Resource with null record;

   --  A new OpenXRActionMap, like OpenXRActionMap.new () in GDScript.
   function Create return OpenXRActionMap'Class;

   procedure Set_Action_Sets (Self : Godot.OpenXRActionMap.OpenXRActionMap; Action_Sets : Godot.GArray);

   function Get_Action_Sets (Self : Godot.OpenXRActionMap.OpenXRActionMap) return Godot.GArray;

   function Get_Action_Set_Count (Self : Godot.OpenXRActionMap.OpenXRActionMap) return Integer;

   function Find_Action_Set
     (Self : Godot.OpenXRActionMap.OpenXRActionMap;
      Name : Godot.GString) return Godot.OpenXRActionSet.OpenXRActionSet'Class;

   function Get_Action_Set
     (Self : Godot.OpenXRActionMap.OpenXRActionMap;
      Idx  : Integer) return Godot.OpenXRActionSet.OpenXRActionSet'Class;

   procedure Add_Action_Set
     (Self       : Godot.OpenXRActionMap.OpenXRActionMap;
      Action_Set : Godot.OpenXRActionSet.OpenXRActionSet'Class);

   procedure Remove_Action_Set
     (Self       : Godot.OpenXRActionMap.OpenXRActionMap;
      Action_Set : Godot.OpenXRActionSet.OpenXRActionSet'Class);

   procedure Set_Interaction_Profiles
     (Self                 : Godot.OpenXRActionMap.OpenXRActionMap;
      Interaction_Profiles : Godot.GArray);

   function Get_Interaction_Profiles (Self : Godot.OpenXRActionMap.OpenXRActionMap) return Godot.GArray;

   function Get_Interaction_Profile_Count (Self : Godot.OpenXRActionMap.OpenXRActionMap) return Integer;

   function Find_Interaction_Profile
     (Self : Godot.OpenXRActionMap.OpenXRActionMap;
      Name : Godot.GString) return Godot.OpenXRInteractionProfile.OpenXRInteractionProfile'Class;

   function Get_Interaction_Profile
     (Self : Godot.OpenXRActionMap.OpenXRActionMap;
      Idx  : Integer) return Godot.OpenXRInteractionProfile.OpenXRInteractionProfile'Class;

   procedure Add_Interaction_Profile
     (Self                : Godot.OpenXRActionMap.OpenXRActionMap;
      Interaction_Profile : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile'Class);

   procedure Remove_Interaction_Profile
     (Self                : Godot.OpenXRActionMap.OpenXRActionMap;
      Interaction_Profile : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile'Class);

   procedure Create_Default_Action_Sets (Self : Godot.OpenXRActionMap.OpenXRActionMap);

   --  Make Extended, an Ada type derived from OpenXRActionMap, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRActionMap.OpenXRActionMap with private;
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

end Godot.OpenXRActionMap;
