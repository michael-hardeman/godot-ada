--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.InputEventAction is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.InputEventAction.InputEventAction do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return InputEventAction'Class is
   begin
      return InputEventAction'Class (Runtime.Construct_Object ("InputEventAction", InputEventAction'Tag));
   end Create;

   Set_Action_Bind : Runtime.Method_Cache;

   procedure Set_Action (Self : Godot.InputEventAction.InputEventAction; Action : Godot.StringName) is
   begin
      Runtime.Call (Set_Action_Bind, "InputEventAction", "set_action", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address], System.Null_Address);
   end Set_Action;

   Get_Action_Bind : Runtime.Method_Cache;

   function Get_Action (Self : Godot.InputEventAction.InputEventAction) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Action_Bind, "InputEventAction", "get_action", 2002593661,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Action;

   Set_Pressed_Bind : Runtime.Method_Cache;

   procedure Set_Pressed (Self : Godot.InputEventAction.InputEventAction; Pressed : Boolean) is
      Pressed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pressed);
   begin
      Runtime.Call (Set_Pressed_Bind, "InputEventAction", "set_pressed", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Pressed_Argument'Address], System.Null_Address);
   end Set_Pressed;

   Set_Strength_Bind : Runtime.Method_Cache;

   procedure Set_Strength (Self : Godot.InputEventAction.InputEventAction; Strength : Float) is
      Strength_Argument : aliased constant Long_Float := Long_Float (Strength);
   begin
      Runtime.Call (Set_Strength_Bind, "InputEventAction", "set_strength", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Strength_Argument'Address], System.Null_Address);
   end Set_Strength;

   Get_Strength_Bind : Runtime.Method_Cache;

   function Get_Strength (Self : Godot.InputEventAction.InputEventAction) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Strength_Bind, "InputEventAction", "get_strength", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Strength;

   Set_Event_Index_Bind : Runtime.Method_Cache;

   procedure Set_Event_Index (Self : Godot.InputEventAction.InputEventAction; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Event_Index_Bind, "InputEventAction", "set_event_index", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], System.Null_Address);
   end Set_Event_Index;

   Get_Event_Index_Bind : Runtime.Method_Cache;

   function Get_Event_Index (Self : Godot.InputEventAction.InputEventAction) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Event_Index_Bind, "InputEventAction", "get_event_index", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Event_Index;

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
      Runtime.Register_Class ("InputEventAction", Godot.InputEventAction.InputEventAction'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.InputEventAction;
