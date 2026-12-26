--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EngineProfiler;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EngineProfiler.
package Godot.Virtuals.EngineProfiler is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EngineProfiler.EngineProfiler with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Enable  : Boolean;
           Options : Godot.GArray);
   procedure Toggle (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EngineProfiler.EngineProfiler with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Data : Godot.GArray);
   procedure Add_Frame (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EngineProfiler.EngineProfiler with private;
      Callback :
        access procedure
          (Self               : in out Extended;
           Frame_Time         : Long_Float;
           Process_Time       : Long_Float;
           Physics_Time       : Long_Float;
           Physics_Frame_Time : Long_Float);
   procedure Tick (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EngineProfiler;
