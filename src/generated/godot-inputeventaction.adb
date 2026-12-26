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
      return InputEventAction'Class (Runtime.Construct_Object ("InputEventAction", InputEventAction'Tag,
        Counted => True));
   end Create;

   Set_Action_Bind : Runtime.Method_Cache;

   procedure Set_Action (Self : Godot.InputEventAction.InputEventAction; Action : Godot.StringName) is
   begin
      Runtime.Call (Set_Action_Bind, "InputEventAction", "set_action", 3304788590, Godot.Handle (Self),
         [Action.Value.Native'Address], System.Null_Address);
   end Set_Action;

   Get_Action_Bind : Runtime.Method_Cache;

   function Get_Action (Self : Godot.InputEventAction.InputEventAction) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Action_Bind, "InputEventAction", "get_action", 2002593661, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Action;

   Set_Pressed_Bind : Runtime.Method_Cache;

   procedure Set_Pressed (Self : Godot.InputEventAction.InputEventAction; Pressed : Boolean) is
      Pressed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pressed);
   begin
      Runtime.Call (Set_Pressed_Bind, "InputEventAction", "set_pressed", 2586408642, Godot.Handle (Self),
         [Pressed_Argument'Address], System.Null_Address);
   end Set_Pressed;

   Set_Strength_Bind : Runtime.Method_Cache;

   procedure Set_Strength (Self : Godot.InputEventAction.InputEventAction; Strength : Float) is
      Strength_Argument : aliased constant Long_Float := Long_Float (Strength);
   begin
      Runtime.Call (Set_Strength_Bind, "InputEventAction", "set_strength", 373806689, Godot.Handle (Self),
         [Strength_Argument'Address], System.Null_Address);
   end Set_Strength;

   Get_Strength_Bind : Runtime.Method_Cache;

   function Get_Strength (Self : Godot.InputEventAction.InputEventAction) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Strength_Bind, "InputEventAction", "get_strength", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Strength;

   Set_Event_Index_Bind : Runtime.Method_Cache;

   procedure Set_Event_Index (Self : Godot.InputEventAction.InputEventAction; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Event_Index_Bind, "InputEventAction", "set_event_index", 1286410249, Godot.Handle (Self),
         [Index_Argument'Address], System.Null_Address);
   end Set_Event_Index;

   Get_Event_Index_Bind : Runtime.Method_Cache;

   function Get_Event_Index (Self : Godot.InputEventAction.InputEventAction) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Event_Index_Bind, "InputEventAction", "get_event_index", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Event_Index;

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
         Class := Registry.New_Class (Name, "InputEventAction", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("InputEventAction", Godot.InputEventAction.InputEventAction'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.InputEventAction;
