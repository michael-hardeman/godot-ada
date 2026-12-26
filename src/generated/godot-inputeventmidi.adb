--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.InputEventMIDI is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.InputEventMIDI.InputEventMIDI do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return InputEventMIDI'Class is
   begin
      return InputEventMIDI'Class (Runtime.Construct_Object ("InputEventMIDI", InputEventMIDI'Tag));
   end Create;

   Set_Channel_Bind : Runtime.Method_Cache;

   procedure Set_Channel (Self : Godot.InputEventMIDI.InputEventMIDI; Channel : Integer) is
      Channel_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel);
   begin
      Runtime.Call (Set_Channel_Bind, "InputEventMIDI", "set_channel", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Channel_Argument'Address], System.Null_Address);
   end Set_Channel;

   Get_Channel_Bind : Runtime.Method_Cache;

   function Get_Channel (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Channel_Bind, "InputEventMIDI", "get_channel", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Channel;

   Set_Message_Bind : Runtime.Method_Cache;

   procedure Set_Message (Self : Godot.InputEventMIDI.InputEventMIDI; Message : Godot.Global_Scope.MIDIMessage) is
      Message_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.MIDIMessage'Enum_Rep (Message);
   begin
      Runtime.Call (Set_Message_Bind, "InputEventMIDI", "set_message", 1064271510,
         Runtime.Not_Null (Godot.Handle (Self)), [Message_Argument'Address], System.Null_Address);
   end Set_Message;

   Get_Message_Bind : Runtime.Method_Cache;

   function Get_Message (Self : Godot.InputEventMIDI.InputEventMIDI) return Godot.Global_Scope.MIDIMessage is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Message_Bind, "InputEventMIDI", "get_message", 1936512097,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.MIDIMessage'Enum_Val (Result);
   end Get_Message;

   Set_Pitch_Bind : Runtime.Method_Cache;

   procedure Set_Pitch (Self : Godot.InputEventMIDI.InputEventMIDI; Pitch : Integer) is
      Pitch_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Pitch);
   begin
      Runtime.Call (Set_Pitch_Bind, "InputEventMIDI", "set_pitch", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Pitch_Argument'Address], System.Null_Address);
   end Set_Pitch;

   Get_Pitch_Bind : Runtime.Method_Cache;

   function Get_Pitch (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Pitch_Bind, "InputEventMIDI", "get_pitch", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Pitch;

   Set_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Velocity (Self : Godot.InputEventMIDI.InputEventMIDI; Velocity : Integer) is
      Velocity_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Velocity);
   begin
      Runtime.Call (Set_Velocity_Bind, "InputEventMIDI", "set_velocity", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Velocity_Argument'Address], System.Null_Address);
   end Set_Velocity;

   Get_Velocity_Bind : Runtime.Method_Cache;

   function Get_Velocity (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Velocity_Bind, "InputEventMIDI", "get_velocity", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Velocity;

   Set_Instrument_Bind : Runtime.Method_Cache;

   procedure Set_Instrument (Self : Godot.InputEventMIDI.InputEventMIDI; Instrument : Integer) is
      Instrument_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Instrument);
   begin
      Runtime.Call (Set_Instrument_Bind, "InputEventMIDI", "set_instrument", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Instrument_Argument'Address], System.Null_Address);
   end Set_Instrument;

   Get_Instrument_Bind : Runtime.Method_Cache;

   function Get_Instrument (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Instrument_Bind, "InputEventMIDI", "get_instrument", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Instrument;

   Set_Pressure_Bind : Runtime.Method_Cache;

   procedure Set_Pressure (Self : Godot.InputEventMIDI.InputEventMIDI; Pressure : Integer) is
      Pressure_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Pressure);
   begin
      Runtime.Call (Set_Pressure_Bind, "InputEventMIDI", "set_pressure", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Pressure_Argument'Address], System.Null_Address);
   end Set_Pressure;

   Get_Pressure_Bind : Runtime.Method_Cache;

   function Get_Pressure (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Pressure_Bind, "InputEventMIDI", "get_pressure", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Pressure;

   Set_Controller_Number_Bind : Runtime.Method_Cache;

   procedure Set_Controller_Number (Self : Godot.InputEventMIDI.InputEventMIDI; Controller_Number : Integer) is
      Controller_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Controller_Number);
   begin
      Runtime.Call (Set_Controller_Number_Bind, "InputEventMIDI", "set_controller_number", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Controller_Number_Argument'Address], System.Null_Address);
   end Set_Controller_Number;

   Get_Controller_Number_Bind : Runtime.Method_Cache;

   function Get_Controller_Number (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Controller_Number_Bind, "InputEventMIDI", "get_controller_number", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Controller_Number;

   Set_Controller_Value_Bind : Runtime.Method_Cache;

   procedure Set_Controller_Value (Self : Godot.InputEventMIDI.InputEventMIDI; Controller_Value : Integer) is
      Controller_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Controller_Value);
   begin
      Runtime.Call (Set_Controller_Value_Bind, "InputEventMIDI", "set_controller_value", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Controller_Value_Argument'Address], System.Null_Address);
   end Set_Controller_Value;

   Get_Controller_Value_Bind : Runtime.Method_Cache;

   function Get_Controller_Value (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Controller_Value_Bind, "InputEventMIDI", "get_controller_value", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Controller_Value;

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
      Runtime.Register_Class ("InputEventMIDI", Godot.InputEventMIDI.InputEventMIDI'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.InputEventMIDI;
