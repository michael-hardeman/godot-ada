--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.InputEventWithModifiers is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.InputEventWithModifiers.InputEventWithModifiers do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Command_Or_Control_Autoremap_Bind : Runtime.Method_Cache;

   procedure Set_Command_Or_Control_Autoremap
     (Self   : Godot.InputEventWithModifiers.InputEventWithModifiers;
      Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Command_Or_Control_Autoremap_Bind, "InputEventWithModifiers",
         "set_command_or_control_autoremap", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Command_Or_Control_Autoremap;

   Is_Command_Or_Control_Autoremap_Bind : Runtime.Method_Cache;

   function Is_Command_Or_Control_Autoremap
     (Self : Godot.InputEventWithModifiers.InputEventWithModifiers) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Command_Or_Control_Autoremap_Bind, "InputEventWithModifiers",
         "is_command_or_control_autoremap", 36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Command_Or_Control_Autoremap;

   Is_Command_Or_Control_Pressed_Bind : Runtime.Method_Cache;

   function Is_Command_Or_Control_Pressed
     (Self : Godot.InputEventWithModifiers.InputEventWithModifiers) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Command_Or_Control_Pressed_Bind, "InputEventWithModifiers", "is_command_or_control_pressed",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Command_Or_Control_Pressed;

   Set_Alt_Pressed_Bind : Runtime.Method_Cache;

   procedure Set_Alt_Pressed (Self : Godot.InputEventWithModifiers.InputEventWithModifiers; Pressed : Boolean) is
      Pressed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pressed);
   begin
      Runtime.Call (Set_Alt_Pressed_Bind, "InputEventWithModifiers", "set_alt_pressed", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Pressed_Argument'Address], System.Null_Address);
   end Set_Alt_Pressed;

   Is_Alt_Pressed_Bind : Runtime.Method_Cache;

   function Is_Alt_Pressed (Self : Godot.InputEventWithModifiers.InputEventWithModifiers) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Alt_Pressed_Bind, "InputEventWithModifiers", "is_alt_pressed", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Alt_Pressed;

   Set_Shift_Pressed_Bind : Runtime.Method_Cache;

   procedure Set_Shift_Pressed (Self : Godot.InputEventWithModifiers.InputEventWithModifiers; Pressed : Boolean) is
      Pressed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pressed);
   begin
      Runtime.Call (Set_Shift_Pressed_Bind, "InputEventWithModifiers", "set_shift_pressed", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Pressed_Argument'Address], System.Null_Address);
   end Set_Shift_Pressed;

   Is_Shift_Pressed_Bind : Runtime.Method_Cache;

   function Is_Shift_Pressed (Self : Godot.InputEventWithModifiers.InputEventWithModifiers) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Shift_Pressed_Bind, "InputEventWithModifiers", "is_shift_pressed", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Shift_Pressed;

   Set_Ctrl_Pressed_Bind : Runtime.Method_Cache;

   procedure Set_Ctrl_Pressed (Self : Godot.InputEventWithModifiers.InputEventWithModifiers; Pressed : Boolean) is
      Pressed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pressed);
   begin
      Runtime.Call (Set_Ctrl_Pressed_Bind, "InputEventWithModifiers", "set_ctrl_pressed", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Pressed_Argument'Address], System.Null_Address);
   end Set_Ctrl_Pressed;

   Is_Ctrl_Pressed_Bind : Runtime.Method_Cache;

   function Is_Ctrl_Pressed (Self : Godot.InputEventWithModifiers.InputEventWithModifiers) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Ctrl_Pressed_Bind, "InputEventWithModifiers", "is_ctrl_pressed", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Ctrl_Pressed;

   Set_Meta_Pressed_Bind : Runtime.Method_Cache;

   procedure Set_Meta_Pressed (Self : Godot.InputEventWithModifiers.InputEventWithModifiers; Pressed : Boolean) is
      Pressed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pressed);
   begin
      Runtime.Call (Set_Meta_Pressed_Bind, "InputEventWithModifiers", "set_meta_pressed", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Pressed_Argument'Address], System.Null_Address);
   end Set_Meta_Pressed;

   Is_Meta_Pressed_Bind : Runtime.Method_Cache;

   function Is_Meta_Pressed (Self : Godot.InputEventWithModifiers.InputEventWithModifiers) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Meta_Pressed_Bind, "InputEventWithModifiers", "is_meta_pressed", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Meta_Pressed;

   Get_Modifiers_Mask_Bind : Runtime.Method_Cache;

   function Get_Modifiers_Mask
     (Self : Godot.InputEventWithModifiers.InputEventWithModifiers) return Godot.Global_Scope.KeyModifierMask is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Modifiers_Mask_Bind, "InputEventWithModifiers", "get_modifiers_mask", 1258259499,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.KeyModifierMask (Runtime.To_Unsigned_64 (Result));
   end Get_Modifiers_Mask;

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
      Runtime.Register_Class ("InputEventWithModifiers", Godot.InputEventWithModifiers.InputEventWithModifiers'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.InputEventWithModifiers;
