--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.InputEvent is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.InputEvent.InputEvent do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Device_Bind : Runtime.Method_Cache;

   procedure Set_Device (Self : Godot.InputEvent.InputEvent; Device : Integer) is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
   begin
      Runtime.Call (Set_Device_Bind, "InputEvent", "set_device", 1286410249, Godot.Handle (Self),
         [Device_Argument'Address], System.Null_Address);
   end Set_Device;

   Get_Device_Bind : Runtime.Method_Cache;

   function Get_Device (Self : Godot.InputEvent.InputEvent) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Device_Bind, "InputEvent", "get_device", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Device;

   Is_Action_Bind : Runtime.Method_Cache;

   function Is_Action
     (Self        : Godot.InputEvent.InputEvent;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean is
      Exact_Match_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact_Match);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Action_Bind, "InputEvent", "is_action", 1558498928, Godot.Handle (Self),
         [Action.Value.Native'Address, Exact_Match_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Action;

   Is_Action_Pressed_Bind : Runtime.Method_Cache;

   function Is_Action_Pressed
     (Self        : Godot.InputEvent.InputEvent;
      Action      : Godot.StringName;
      Allow_Echo  : Boolean := False;
      Exact_Match : Boolean := False) return Boolean is
      Allow_Echo_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Echo);
      Exact_Match_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact_Match);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Action_Pressed_Bind, "InputEvent", "is_action_pressed", 1631499404, Godot.Handle (Self),
         [Action.Value.Native'Address, Allow_Echo_Argument'Address, Exact_Match_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Action_Pressed;

   Is_Action_Released_Bind : Runtime.Method_Cache;

   function Is_Action_Released
     (Self        : Godot.InputEvent.InputEvent;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean is
      Exact_Match_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact_Match);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Action_Released_Bind, "InputEvent", "is_action_released", 1558498928, Godot.Handle (Self),
         [Action.Value.Native'Address, Exact_Match_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Action_Released;

   Get_Action_Strength_Bind : Runtime.Method_Cache;

   function Get_Action_Strength
     (Self        : Godot.InputEvent.InputEvent;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Float is
      Exact_Match_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact_Match);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Action_Strength_Bind, "InputEvent", "get_action_strength", 801543509, Godot.Handle (Self),
         [Action.Value.Native'Address, Exact_Match_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Action_Strength;

   Is_Canceled_Bind : Runtime.Method_Cache;

   function Is_Canceled (Self : Godot.InputEvent.InputEvent) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Canceled_Bind, "InputEvent", "is_canceled", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Canceled;

   Is_Pressed_Bind : Runtime.Method_Cache;

   function Is_Pressed (Self : Godot.InputEvent.InputEvent) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Pressed_Bind, "InputEvent", "is_pressed", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Pressed;

   Is_Released_Bind : Runtime.Method_Cache;

   function Is_Released (Self : Godot.InputEvent.InputEvent) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Released_Bind, "InputEvent", "is_released", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Released;

   Is_Echo_Bind : Runtime.Method_Cache;

   function Is_Echo (Self : Godot.InputEvent.InputEvent) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Echo_Bind, "InputEvent", "is_echo", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Echo;

   As_Text_Bind : Runtime.Method_Cache;

   function As_Text (Self : Godot.InputEvent.InputEvent) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (As_Text_Bind, "InputEvent", "as_text", 201670096, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end As_Text;

   Is_Match_Bind : Runtime.Method_Cache;

   function Is_Match
     (Self        : Godot.InputEvent.InputEvent;
      Event       : Godot.InputEvent.InputEvent'Class;
      Exact_Match : Boolean := True) return Boolean is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
      Exact_Match_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact_Match);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Match_Bind, "InputEvent", "is_match", 1754951977, Godot.Handle (Self), [Event_Argument'Address,
         Exact_Match_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Match;

   Is_Action_Type_Bind : Runtime.Method_Cache;

   function Is_Action_Type (Self : Godot.InputEvent.InputEvent) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Action_Type_Bind, "InputEvent", "is_action_type", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Action_Type;

   Accumulate_Bind : Runtime.Method_Cache;

   function Accumulate
     (Self       : Godot.InputEvent.InputEvent;
      With_Event : Godot.InputEvent.InputEvent'Class) return Boolean is
      With_Event_Argument : aliased constant System.Address := Godot.Handle (With_Event);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Accumulate_Bind, "InputEvent", "accumulate", 1062211774, Godot.Handle (Self),
         [With_Event_Argument'Address], Result'Address);
      return Result /= 0;
   end Accumulate;

   Xformed_By_Bind : Runtime.Method_Cache;

   function Xformed_By
     (Self      : Godot.InputEvent.InputEvent;
      Xform     : Godot.Transform2D;
      Local_Ofs : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) return Godot.InputEvent.InputEvent'Class is
      Xform_Argument : aliased constant Godot.Transform2D := Xform;
      Local_Ofs_Argument : aliased constant Godot.Vector2 := Local_Ofs;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Xformed_By_Bind, "InputEvent", "xformed_by", 1282766827, Godot.Handle (Self),
         [Xform_Argument'Address, Local_Ofs_Argument'Address], Result'Address);
      return Godot.InputEvent.InputEvent'Class (Runtime.Wrap (Result, Godot.InputEvent.InputEvent'Tag,
         Counted => True, Owned => True));
   end Xformed_By;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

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
         Class := Registry.New_Class (Name, "InputEvent", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("InputEvent", Godot.InputEvent.InputEvent'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.InputEvent;
