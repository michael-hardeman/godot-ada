--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRAction;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.OpenXRActionSet is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRActionSet.OpenXRActionSet do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRActionSet'Class is
   begin
      return OpenXRActionSet'Class (Runtime.Construct_Object ("OpenXRActionSet", OpenXRActionSet'Tag));
   end Create;

   Set_Localized_Name_Bind : Runtime.Method_Cache;

   procedure Set_Localized_Name (Self : Godot.OpenXRActionSet.OpenXRActionSet; Localized_Name : Godot.GString) is
   begin
      Runtime.Call (Set_Localized_Name_Bind, "OpenXRActionSet", "set_localized_name", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Localized_Name.Value.Native'Address], System.Null_Address);
   end Set_Localized_Name;

   Get_Localized_Name_Bind : Runtime.Method_Cache;

   function Get_Localized_Name (Self : Godot.OpenXRActionSet.OpenXRActionSet) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Localized_Name_Bind, "OpenXRActionSet", "get_localized_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Localized_Name;

   Set_Priority_Bind : Runtime.Method_Cache;

   procedure Set_Priority (Self : Godot.OpenXRActionSet.OpenXRActionSet; Priority : Integer) is
      Priority_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Priority);
   begin
      Runtime.Call (Set_Priority_Bind, "OpenXRActionSet", "set_priority", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Priority_Argument'Address], System.Null_Address);
   end Set_Priority;

   Get_Priority_Bind : Runtime.Method_Cache;

   function Get_Priority (Self : Godot.OpenXRActionSet.OpenXRActionSet) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Priority_Bind, "OpenXRActionSet", "get_priority", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Priority;

   Get_Action_Count_Bind : Runtime.Method_Cache;

   function Get_Action_Count (Self : Godot.OpenXRActionSet.OpenXRActionSet) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Action_Count_Bind, "OpenXRActionSet", "get_action_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Action_Count;

   Set_Actions_Bind : Runtime.Method_Cache;

   procedure Set_Actions (Self : Godot.OpenXRActionSet.OpenXRActionSet; Actions : Godot.GArray) is
   begin
      Runtime.Call (Set_Actions_Bind, "OpenXRActionSet", "set_actions", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Actions.Value.Native'Address], System.Null_Address);
   end Set_Actions;

   Get_Actions_Bind : Runtime.Method_Cache;

   function Get_Actions (Self : Godot.OpenXRActionSet.OpenXRActionSet) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Actions_Bind, "OpenXRActionSet", "get_actions", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Actions;

   Add_Action_Bind : Runtime.Method_Cache;

   procedure Add_Action
     (Self   : Godot.OpenXRActionSet.OpenXRActionSet;
      Action : Godot.OpenXRAction.OpenXRAction'Class) is
      Action_Argument : aliased constant System.Address := Godot.Handle (Action);
   begin
      Runtime.Call (Add_Action_Bind, "OpenXRActionSet", "add_action", 349361333,
         Runtime.Not_Null (Godot.Handle (Self)), [Action_Argument'Address], System.Null_Address);
   end Add_Action;

   Remove_Action_Bind : Runtime.Method_Cache;

   procedure Remove_Action
     (Self   : Godot.OpenXRActionSet.OpenXRActionSet;
      Action : Godot.OpenXRAction.OpenXRAction'Class) is
      Action_Argument : aliased constant System.Address := Godot.Handle (Action);
   begin
      Runtime.Call (Remove_Action_Bind, "OpenXRActionSet", "remove_action", 349361333,
         Runtime.Not_Null (Godot.Handle (Self)), [Action_Argument'Address], System.Null_Address);
   end Remove_Action;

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
      Runtime.Register_Class ("OpenXRActionSet", Godot.OpenXRActionSet.OpenXRActionSet'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRActionSet;
