--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.EngineProfiler;

package body Godot.EngineProfiler is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EngineProfiler.EngineProfiler do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EngineProfiler'Class is
   begin
      return EngineProfiler'Class (Runtime.Construct_Object ("EngineProfiler", EngineProfiler'Tag));
   end Create;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Toggle_Callback :
        access procedure
          (Self    : in out Extended;
           Enable  : Boolean;
           Options : Godot.GArray) := Toggle;
      procedure Toggle_Thunk
        is new Godot.Virtuals.EngineProfiler.Toggle
          (Extended, Toggle_Callback);
      Add_Frame_Callback :
        access procedure
          (Self : in out Extended;
           Data : Godot.GArray) := Add_Frame;
      procedure Add_Frame_Thunk
        is new Godot.Virtuals.EngineProfiler.Add_Frame
          (Extended, Add_Frame_Callback);
      Tick_Callback :
        access procedure
          (Self               : in out Extended;
           Frame_Time         : Long_Float;
           Process_Time       : Long_Float;
           Physics_Time       : Long_Float;
           Physics_Frame_Time : Long_Float) := Tick;
      procedure Tick_Thunk
        is new Godot.Virtuals.EngineProfiler.Tick
          (Extended, Tick_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Toggle /= null then
            Shared.Add_Virtual ("_toggle", Toggle_Thunk'Unrestricted_Access);
         end if;
         if Add_Frame /= null then
            Shared.Add_Virtual ("_add_frame", Add_Frame_Thunk'Unrestricted_Access);
         end if;
         if Tick /= null then
            Shared.Add_Virtual ("_tick", Tick_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EngineProfiler", Godot.EngineProfiler.EngineProfiler'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.EngineProfiler;
