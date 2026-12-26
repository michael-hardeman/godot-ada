--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRActionSet;
with Godot.OpenXRInteractionProfile;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.OpenXRActionMap is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRActionMap.OpenXRActionMap do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRActionMap'Class is
   begin
      return OpenXRActionMap'Class (Runtime.Construct_Object ("OpenXRActionMap", OpenXRActionMap'Tag));
   end Create;

   Set_Action_Sets_Bind : Runtime.Method_Cache;

   procedure Set_Action_Sets (Self : Godot.OpenXRActionMap.OpenXRActionMap; Action_Sets : Godot.GArray) is
   begin
      Runtime.Call (Set_Action_Sets_Bind, "OpenXRActionMap", "set_action_sets", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Action_Sets.Value.Native'Address], System.Null_Address);
   end Set_Action_Sets;

   Get_Action_Sets_Bind : Runtime.Method_Cache;

   function Get_Action_Sets (Self : Godot.OpenXRActionMap.OpenXRActionMap) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Action_Sets_Bind, "OpenXRActionMap", "get_action_sets", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Action_Sets;

   Get_Action_Set_Count_Bind : Runtime.Method_Cache;

   function Get_Action_Set_Count (Self : Godot.OpenXRActionMap.OpenXRActionMap) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Action_Set_Count_Bind, "OpenXRActionMap", "get_action_set_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Action_Set_Count;

   Find_Action_Set_Bind : Runtime.Method_Cache;

   function Find_Action_Set
     (Self : Godot.OpenXRActionMap.OpenXRActionMap;
      Name : Godot.GString) return Godot.OpenXRActionSet.OpenXRActionSet'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Find_Action_Set_Bind, "OpenXRActionMap", "find_action_set", 1888809267,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Godot.OpenXRActionSet.OpenXRActionSet'Class (Runtime.Wrap (Result,
         Godot.OpenXRActionSet.OpenXRActionSet'Tag, Owned => True));
   end Find_Action_Set;

   Get_Action_Set_Bind : Runtime.Method_Cache;

   function Get_Action_Set
     (Self : Godot.OpenXRActionMap.OpenXRActionMap;
      Idx  : Integer) return Godot.OpenXRActionSet.OpenXRActionSet'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Action_Set_Bind, "OpenXRActionMap", "get_action_set", 1789580336,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Godot.OpenXRActionSet.OpenXRActionSet'Class (Runtime.Wrap (Result,
         Godot.OpenXRActionSet.OpenXRActionSet'Tag, Owned => True));
   end Get_Action_Set;

   Add_Action_Set_Bind : Runtime.Method_Cache;

   procedure Add_Action_Set
     (Self       : Godot.OpenXRActionMap.OpenXRActionMap;
      Action_Set : Godot.OpenXRActionSet.OpenXRActionSet'Class) is
      Action_Set_Argument : aliased constant System.Address := Godot.Handle (Action_Set);
   begin
      Runtime.Call (Add_Action_Set_Bind, "OpenXRActionMap", "add_action_set", 2093310581,
         Runtime.Not_Null (Godot.Handle (Self)), [Action_Set_Argument'Address], System.Null_Address);
   end Add_Action_Set;

   Remove_Action_Set_Bind : Runtime.Method_Cache;

   procedure Remove_Action_Set
     (Self       : Godot.OpenXRActionMap.OpenXRActionMap;
      Action_Set : Godot.OpenXRActionSet.OpenXRActionSet'Class) is
      Action_Set_Argument : aliased constant System.Address := Godot.Handle (Action_Set);
   begin
      Runtime.Call (Remove_Action_Set_Bind, "OpenXRActionMap", "remove_action_set", 2093310581,
         Runtime.Not_Null (Godot.Handle (Self)), [Action_Set_Argument'Address], System.Null_Address);
   end Remove_Action_Set;

   Set_Interaction_Profiles_Bind : Runtime.Method_Cache;

   procedure Set_Interaction_Profiles
     (Self                 : Godot.OpenXRActionMap.OpenXRActionMap;
      Interaction_Profiles : Godot.GArray) is
   begin
      Runtime.Call (Set_Interaction_Profiles_Bind, "OpenXRActionMap", "set_interaction_profiles", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Interaction_Profiles.Value.Native'Address], System.Null_Address);
   end Set_Interaction_Profiles;

   Get_Interaction_Profiles_Bind : Runtime.Method_Cache;

   function Get_Interaction_Profiles (Self : Godot.OpenXRActionMap.OpenXRActionMap) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Interaction_Profiles_Bind, "OpenXRActionMap", "get_interaction_profiles", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Interaction_Profiles;

   Get_Interaction_Profile_Count_Bind : Runtime.Method_Cache;

   function Get_Interaction_Profile_Count (Self : Godot.OpenXRActionMap.OpenXRActionMap) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Interaction_Profile_Count_Bind, "OpenXRActionMap", "get_interaction_profile_count",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Interaction_Profile_Count;

   Find_Interaction_Profile_Bind : Runtime.Method_Cache;

   function Find_Interaction_Profile
     (Self : Godot.OpenXRActionMap.OpenXRActionMap;
      Name : Godot.GString) return Godot.OpenXRInteractionProfile.OpenXRInteractionProfile'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Find_Interaction_Profile_Bind, "OpenXRActionMap", "find_interaction_profile", 3095875538,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Godot.OpenXRInteractionProfile.OpenXRInteractionProfile'Class (Runtime.Wrap (Result,
         Godot.OpenXRInteractionProfile.OpenXRInteractionProfile'Tag, Owned => True));
   end Find_Interaction_Profile;

   Get_Interaction_Profile_Bind : Runtime.Method_Cache;

   function Get_Interaction_Profile
     (Self : Godot.OpenXRActionMap.OpenXRActionMap;
      Idx  : Integer) return Godot.OpenXRInteractionProfile.OpenXRInteractionProfile'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Interaction_Profile_Bind, "OpenXRActionMap", "get_interaction_profile", 2546151210,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Godot.OpenXRInteractionProfile.OpenXRInteractionProfile'Class (Runtime.Wrap (Result,
         Godot.OpenXRInteractionProfile.OpenXRInteractionProfile'Tag, Owned => True));
   end Get_Interaction_Profile;

   Add_Interaction_Profile_Bind : Runtime.Method_Cache;

   procedure Add_Interaction_Profile
     (Self                : Godot.OpenXRActionMap.OpenXRActionMap;
      Interaction_Profile : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile'Class) is
      Interaction_Profile_Argument : aliased constant System.Address := Godot.Handle (Interaction_Profile);
   begin
      Runtime.Call (Add_Interaction_Profile_Bind, "OpenXRActionMap", "add_interaction_profile", 2697953512,
         Runtime.Not_Null (Godot.Handle (Self)), [Interaction_Profile_Argument'Address], System.Null_Address);
   end Add_Interaction_Profile;

   Remove_Interaction_Profile_Bind : Runtime.Method_Cache;

   procedure Remove_Interaction_Profile
     (Self                : Godot.OpenXRActionMap.OpenXRActionMap;
      Interaction_Profile : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile'Class) is
      Interaction_Profile_Argument : aliased constant System.Address := Godot.Handle (Interaction_Profile);
   begin
      Runtime.Call (Remove_Interaction_Profile_Bind, "OpenXRActionMap", "remove_interaction_profile", 2697953512,
         Runtime.Not_Null (Godot.Handle (Self)), [Interaction_Profile_Argument'Address], System.Null_Address);
   end Remove_Interaction_Profile;

   Create_Default_Action_Sets_Bind : Runtime.Method_Cache;

   procedure Create_Default_Action_Sets (Self : Godot.OpenXRActionMap.OpenXRActionMap) is
   begin
      Runtime.Call (Create_Default_Action_Sets_Bind, "OpenXRActionMap", "create_default_action_sets", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Create_Default_Action_Sets;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Setup_Local_To_Scene /= null then
            Shared.Add_Virtual ("_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Shared.Add_Virtual ("_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Shared.Add_Virtual ("_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Shared.Add_Virtual ("_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRActionMap", Godot.OpenXRActionMap.OpenXRActionMap'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRActionMap;
