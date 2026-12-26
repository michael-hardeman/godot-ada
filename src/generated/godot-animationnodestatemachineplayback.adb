--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.AnimationNodeStateMachinePlayback is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AnimationNodeStateMachinePlayback'Class is
   begin
      return AnimationNodeStateMachinePlayback'Class (Runtime.Construct_Object ("AnimationNodeStateMachinePlayback",
        AnimationNodeStateMachinePlayback'Tag));
   end Create;

   Travel_Bind : Runtime.Method_Cache;

   procedure Travel
     (Self              : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback;
      To_Node           : Godot.StringName;
      Reset_On_Teleport : Boolean := True) is
      Reset_On_Teleport_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Reset_On_Teleport);
   begin
      Runtime.Call (Travel_Bind, "AnimationNodeStateMachinePlayback", "travel", 3823612587,
         Runtime.Not_Null (Godot.Handle (Self)), [To_Node.Value.Native'Address, Reset_On_Teleport_Argument'Address],
         System.Null_Address);
   end Travel;

   Start_Bind : Runtime.Method_Cache;

   procedure Start
     (Self  : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback;
      Node  : Godot.StringName;
      Reset : Boolean := True) is
      Reset_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Reset);
   begin
      Runtime.Call (Start_Bind, "AnimationNodeStateMachinePlayback", "start", 3823612587,
         Runtime.Not_Null (Godot.Handle (Self)), [Node.Value.Native'Address, Reset_Argument'Address],
         System.Null_Address);
   end Start;

   Next_Bind : Runtime.Method_Cache;

   procedure Next (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) is
   begin
      Runtime.Call (Next_Bind, "AnimationNodeStateMachinePlayback", "next", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Next;

   Stop_Bind : Runtime.Method_Cache;

   procedure Stop (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) is
   begin
      Runtime.Call (Stop_Bind, "AnimationNodeStateMachinePlayback", "stop", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Stop;

   Is_Playing_Bind : Runtime.Method_Cache;

   function Is_Playing
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Playing_Bind, "AnimationNodeStateMachinePlayback", "is_playing", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Playing;

   Get_Current_Node_Bind : Runtime.Method_Cache;

   function Get_Current_Node
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Current_Node_Bind, "AnimationNodeStateMachinePlayback", "get_current_node", 2002593661,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_Node;

   Get_Current_Play_Position_Bind : Runtime.Method_Cache;

   function Get_Current_Play_Position
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Current_Play_Position_Bind, "AnimationNodeStateMachinePlayback", "get_current_play_position",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Current_Play_Position;

   Get_Current_Length_Bind : Runtime.Method_Cache;

   function Get_Current_Length
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Current_Length_Bind, "AnimationNodeStateMachinePlayback", "get_current_length", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Current_Length;

   Get_Fading_From_Node_Bind : Runtime.Method_Cache;

   function Get_Fading_From_Node
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Fading_From_Node_Bind, "AnimationNodeStateMachinePlayback", "get_fading_from_node",
         2002593661, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Fading_From_Node;

   Get_Fading_From_Play_Position_Bind : Runtime.Method_Cache;

   function Get_Fading_From_Play_Position
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fading_From_Play_Position_Bind, "AnimationNodeStateMachinePlayback",
         "get_fading_from_play_position", 1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Float (Result);
   end Get_Fading_From_Play_Position;

   Get_Fading_From_Length_Bind : Runtime.Method_Cache;

   function Get_Fading_From_Length
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fading_From_Length_Bind, "AnimationNodeStateMachinePlayback", "get_fading_from_length",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fading_From_Length;

   Get_Fading_Position_Bind : Runtime.Method_Cache;

   function Get_Fading_Position
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fading_Position_Bind, "AnimationNodeStateMachinePlayback", "get_fading_position", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fading_Position;

   Get_Fading_Length_Bind : Runtime.Method_Cache;

   function Get_Fading_Length
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fading_Length_Bind, "AnimationNodeStateMachinePlayback", "get_fading_length", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fading_Length;

   Get_Travel_Path_Bind : Runtime.Method_Cache;

   function Get_Travel_Path
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Travel_Path_Bind, "AnimationNodeStateMachinePlayback", "get_travel_path", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Travel_Path;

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
      Runtime.Register_Class ("AnimationNodeStateMachinePlayback",
        Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AnimationNodeStateMachinePlayback;
