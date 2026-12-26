--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.InputEventMouse is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.InputEventMouse.InputEventMouse do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Button_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Button_Mask
     (Self        : Godot.InputEventMouse.InputEventMouse;
      Button_Mask : Godot.Global_Scope.MouseButtonMask) is
      Button_Mask_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Button_Mask));
   begin
      Runtime.Call (Set_Button_Mask_Bind, "InputEventMouse", "set_button_mask", 3950145251,
         Runtime.Not_Null (Godot.Handle (Self)), [Button_Mask_Argument'Address], System.Null_Address);
   end Set_Button_Mask;

   Get_Button_Mask_Bind : Runtime.Method_Cache;

   function Get_Button_Mask (Self : Godot.InputEventMouse.InputEventMouse) return Godot.Global_Scope.MouseButtonMask is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Button_Mask_Bind, "InputEventMouse", "get_button_mask", 2512161324,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.MouseButtonMask (Runtime.To_Unsigned_64 (Result));
   end Get_Button_Mask;

   Set_Position_Bind : Runtime.Method_Cache;

   procedure Set_Position (Self : Godot.InputEventMouse.InputEventMouse; Position : Godot.Vector2) is
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Set_Position_Bind, "InputEventMouse", "set_position", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], System.Null_Address);
   end Set_Position;

   Get_Position_Bind : Runtime.Method_Cache;

   function Get_Position (Self : Godot.InputEventMouse.InputEventMouse) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Position_Bind, "InputEventMouse", "get_position", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Position;

   Set_Global_Position_Bind : Runtime.Method_Cache;

   procedure Set_Global_Position (Self : Godot.InputEventMouse.InputEventMouse; Global_Position : Godot.Vector2) is
      Global_Position_Argument : aliased constant Godot.Vector2 := Global_Position;
   begin
      Runtime.Call (Set_Global_Position_Bind, "InputEventMouse", "set_global_position", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Global_Position_Argument'Address], System.Null_Address);
   end Set_Global_Position;

   Get_Global_Position_Bind : Runtime.Method_Cache;

   function Get_Global_Position (Self : Godot.InputEventMouse.InputEventMouse) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Global_Position_Bind, "InputEventMouse", "get_global_position", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Global_Position;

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
      Runtime.Register_Class ("InputEventMouse", Godot.InputEventMouse.InputEventMouse'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.InputEventMouse;
