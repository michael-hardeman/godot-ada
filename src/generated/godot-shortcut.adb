--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.Shortcut is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Shortcut.Shortcut do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Shortcut'Class is
   begin
      return Shortcut'Class (Runtime.Construct_Object ("Shortcut", Shortcut'Tag));
   end Create;

   Set_Events_Bind : Runtime.Method_Cache;

   procedure Set_Events (Self : Godot.Shortcut.Shortcut; Events : Godot.GArray) is
   begin
      Runtime.Call (Set_Events_Bind, "Shortcut", "set_events", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Events.Value.Native'Address], System.Null_Address);
   end Set_Events;

   Get_Events_Bind : Runtime.Method_Cache;

   function Get_Events (Self : Godot.Shortcut.Shortcut) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Events_Bind, "Shortcut", "get_events", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Events;

   Has_Valid_Event_Bind : Runtime.Method_Cache;

   function Has_Valid_Event (Self : Godot.Shortcut.Shortcut) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Valid_Event_Bind, "Shortcut", "has_valid_event", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Valid_Event;

   Matches_Event_Bind : Runtime.Method_Cache;

   function Matches_Event (Self : Godot.Shortcut.Shortcut; Event : Godot.InputEvent.InputEvent'Class) return Boolean is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Matches_Event_Bind, "Shortcut", "matches_event", 3738334489,
         Runtime.Not_Null (Godot.Handle (Self)), [Event_Argument'Address], Result'Address);
      return Result /= 0;
   end Matches_Event;

   Get_As_Text_Bind : Runtime.Method_Cache;

   function Get_As_Text (Self : Godot.Shortcut.Shortcut) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_As_Text_Bind, "Shortcut", "get_as_text", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_As_Text;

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
      Runtime.Register_Class ("Shortcut", Godot.Shortcut.Shortcut'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Shortcut;
