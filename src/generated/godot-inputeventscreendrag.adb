--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.InputEventScreenDrag is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.InputEventScreenDrag.InputEventScreenDrag do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return InputEventScreenDrag'Class is
   begin
      return InputEventScreenDrag'Class (Runtime.Construct_Object ("InputEventScreenDrag", InputEventScreenDrag'Tag));
   end Create;

   Set_Index_Bind : Runtime.Method_Cache;

   procedure Set_Index (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Index_Bind, "InputEventScreenDrag", "set_index", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], System.Null_Address);
   end Set_Index;

   Get_Index_Bind : Runtime.Method_Cache;

   function Get_Index (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Index_Bind, "InputEventScreenDrag", "get_index", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Index;

   Set_Tilt_Bind : Runtime.Method_Cache;

   procedure Set_Tilt (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Tilt : Godot.Vector2) is
      Tilt_Argument : aliased constant Godot.Vector2 := Tilt;
   begin
      Runtime.Call (Set_Tilt_Bind, "InputEventScreenDrag", "set_tilt", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Tilt_Argument'Address], System.Null_Address);
   end Set_Tilt;

   Get_Tilt_Bind : Runtime.Method_Cache;

   function Get_Tilt (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Tilt_Bind, "InputEventScreenDrag", "get_tilt", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Tilt;

   Set_Pressure_Bind : Runtime.Method_Cache;

   procedure Set_Pressure (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Pressure : Float) is
      Pressure_Argument : aliased constant Long_Float := Long_Float (Pressure);
   begin
      Runtime.Call (Set_Pressure_Bind, "InputEventScreenDrag", "set_pressure", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Pressure_Argument'Address], System.Null_Address);
   end Set_Pressure;

   Get_Pressure_Bind : Runtime.Method_Cache;

   function Get_Pressure (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Pressure_Bind, "InputEventScreenDrag", "get_pressure", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Pressure;

   Set_Pen_Inverted_Bind : Runtime.Method_Cache;

   procedure Set_Pen_Inverted (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Pen_Inverted : Boolean) is
      Pen_Inverted_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pen_Inverted);
   begin
      Runtime.Call (Set_Pen_Inverted_Bind, "InputEventScreenDrag", "set_pen_inverted", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Pen_Inverted_Argument'Address], System.Null_Address);
   end Set_Pen_Inverted;

   Get_Pen_Inverted_Bind : Runtime.Method_Cache;

   function Get_Pen_Inverted (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Pen_Inverted_Bind, "InputEventScreenDrag", "get_pen_inverted", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Pen_Inverted;

   Set_Position_Bind : Runtime.Method_Cache;

   procedure Set_Position (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Position : Godot.Vector2) is
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Set_Position_Bind, "InputEventScreenDrag", "set_position", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], System.Null_Address);
   end Set_Position;

   Get_Position_Bind : Runtime.Method_Cache;

   function Get_Position (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Position_Bind, "InputEventScreenDrag", "get_position", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Position;

   Set_Relative_Bind : Runtime.Method_Cache;

   procedure Set_Relative (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Relative : Godot.Vector2) is
      Relative_Argument : aliased constant Godot.Vector2 := Relative;
   begin
      Runtime.Call (Set_Relative_Bind, "InputEventScreenDrag", "set_relative", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Relative_Argument'Address], System.Null_Address);
   end Set_Relative;

   Get_Relative_Bind : Runtime.Method_Cache;

   function Get_Relative (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Relative_Bind, "InputEventScreenDrag", "get_relative", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Relative;

   Set_Screen_Relative_Bind : Runtime.Method_Cache;

   procedure Set_Screen_Relative (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Relative : Godot.Vector2) is
      Relative_Argument : aliased constant Godot.Vector2 := Relative;
   begin
      Runtime.Call (Set_Screen_Relative_Bind, "InputEventScreenDrag", "set_screen_relative", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Relative_Argument'Address], System.Null_Address);
   end Set_Screen_Relative;

   Get_Screen_Relative_Bind : Runtime.Method_Cache;

   function Get_Screen_Relative (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Screen_Relative_Bind, "InputEventScreenDrag", "get_screen_relative", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Screen_Relative;

   Set_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Velocity (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Velocity : Godot.Vector2) is
      Velocity_Argument : aliased constant Godot.Vector2 := Velocity;
   begin
      Runtime.Call (Set_Velocity_Bind, "InputEventScreenDrag", "set_velocity", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Velocity_Argument'Address], System.Null_Address);
   end Set_Velocity;

   Get_Velocity_Bind : Runtime.Method_Cache;

   function Get_Velocity (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Velocity_Bind, "InputEventScreenDrag", "get_velocity", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Velocity;

   Set_Screen_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Screen_Velocity (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Velocity : Godot.Vector2) is
      Velocity_Argument : aliased constant Godot.Vector2 := Velocity;
   begin
      Runtime.Call (Set_Screen_Velocity_Bind, "InputEventScreenDrag", "set_screen_velocity", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Velocity_Argument'Address], System.Null_Address);
   end Set_Screen_Velocity;

   Get_Screen_Velocity_Bind : Runtime.Method_Cache;

   function Get_Screen_Velocity (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Screen_Velocity_Bind, "InputEventScreenDrag", "get_screen_velocity", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Screen_Velocity;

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
      Runtime.Register_Class ("InputEventScreenDrag", Godot.InputEventScreenDrag.InputEventScreenDrag'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.InputEventScreenDrag;
