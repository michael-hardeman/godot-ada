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

package body Godot.InputEventScreenTouch is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.InputEventScreenTouch.InputEventScreenTouch do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return InputEventScreenTouch'Class is
   begin
      return InputEventScreenTouch'Class (Runtime.Construct_Object ("InputEventScreenTouch", InputEventScreenTouch'Tag,
        Counted => True));
   end Create;

   Set_Index_Bind : Runtime.Method_Cache;

   procedure Set_Index (Self : Godot.InputEventScreenTouch.InputEventScreenTouch; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Index_Bind, "InputEventScreenTouch", "set_index", 1286410249, Godot.Handle (Self),
         [Index_Argument'Address], System.Null_Address);
   end Set_Index;

   Get_Index_Bind : Runtime.Method_Cache;

   function Get_Index (Self : Godot.InputEventScreenTouch.InputEventScreenTouch) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Index_Bind, "InputEventScreenTouch", "get_index", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Index;

   Set_Position_Bind : Runtime.Method_Cache;

   procedure Set_Position (Self : Godot.InputEventScreenTouch.InputEventScreenTouch; Position : Godot.Vector2) is
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Set_Position_Bind, "InputEventScreenTouch", "set_position", 743155724, Godot.Handle (Self),
         [Position_Argument'Address], System.Null_Address);
   end Set_Position;

   Get_Position_Bind : Runtime.Method_Cache;

   function Get_Position (Self : Godot.InputEventScreenTouch.InputEventScreenTouch) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Position_Bind, "InputEventScreenTouch", "get_position", 3341600327, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Position;

   Set_Pressed_Bind : Runtime.Method_Cache;

   procedure Set_Pressed (Self : Godot.InputEventScreenTouch.InputEventScreenTouch; Pressed : Boolean) is
      Pressed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pressed);
   begin
      Runtime.Call (Set_Pressed_Bind, "InputEventScreenTouch", "set_pressed", 2586408642, Godot.Handle (Self),
         [Pressed_Argument'Address], System.Null_Address);
   end Set_Pressed;

   Set_Canceled_Bind : Runtime.Method_Cache;

   procedure Set_Canceled (Self : Godot.InputEventScreenTouch.InputEventScreenTouch; Canceled : Boolean) is
      Canceled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Canceled);
   begin
      Runtime.Call (Set_Canceled_Bind, "InputEventScreenTouch", "set_canceled", 2586408642, Godot.Handle (Self),
         [Canceled_Argument'Address], System.Null_Address);
   end Set_Canceled;

   Set_Double_Tap_Bind : Runtime.Method_Cache;

   procedure Set_Double_Tap (Self : Godot.InputEventScreenTouch.InputEventScreenTouch; Double_Tap : Boolean) is
      Double_Tap_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Double_Tap);
   begin
      Runtime.Call (Set_Double_Tap_Bind, "InputEventScreenTouch", "set_double_tap", 2586408642, Godot.Handle (Self),
         [Double_Tap_Argument'Address], System.Null_Address);
   end Set_Double_Tap;

   Is_Double_Tap_Bind : Runtime.Method_Cache;

   function Is_Double_Tap (Self : Godot.InputEventScreenTouch.InputEventScreenTouch) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Double_Tap_Bind, "InputEventScreenTouch", "is_double_tap", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Double_Tap;

   Set_Long_Press_Bind : Runtime.Method_Cache;

   procedure Set_Long_Press (Self : Godot.InputEventScreenTouch.InputEventScreenTouch; Long_Press : Boolean) is
      Long_Press_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Long_Press);
   begin
      Runtime.Call (Set_Long_Press_Bind, "InputEventScreenTouch", "set_long_press", 2586408642, Godot.Handle (Self),
         [Long_Press_Argument'Address], System.Null_Address);
   end Set_Long_Press;

   Is_Long_Press_Bind : Runtime.Method_Cache;

   function Is_Long_Press (Self : Godot.InputEventScreenTouch.InputEventScreenTouch) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Long_Press_Bind, "InputEventScreenTouch", "is_long_press", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Long_Press;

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
         Class := Registry.New_Class (Name, "InputEventScreenTouch", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("InputEventScreenTouch", Godot.InputEventScreenTouch.InputEventScreenTouch'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.InputEventScreenTouch;
