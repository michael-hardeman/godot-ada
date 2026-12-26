--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.SceneTreeTimer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SceneTreeTimer.SceneTreeTimer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Time_Left_Bind : Runtime.Method_Cache;

   procedure Set_Time_Left (Self : Godot.SceneTreeTimer.SceneTreeTimer; Time : Long_Float) is
      Time_Argument : aliased constant Long_Float := Time;
   begin
      Runtime.Call (Set_Time_Left_Bind, "SceneTreeTimer", "set_time_left", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Time_Argument'Address], System.Null_Address);
   end Set_Time_Left;

   Get_Time_Left_Bind : Runtime.Method_Cache;

   function Get_Time_Left (Self : Godot.SceneTreeTimer.SceneTreeTimer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Time_Left_Bind, "SceneTreeTimer", "get_time_left", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Time_Left;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("SceneTreeTimer", Godot.SceneTreeTimer.SceneTreeTimer'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.SceneTreeTimer;
