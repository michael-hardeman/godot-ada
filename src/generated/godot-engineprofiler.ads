--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.EngineProfiler is

   type EngineProfiler is new Godot.RefCounted.RefCounted with null record;

   --  A new EngineProfiler, like EngineProfiler.new () in GDScript.
   function Create return EngineProfiler'Class;

   --  Make Extended, an Ada type derived from EngineProfiler, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EngineProfiler.EngineProfiler with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Toggle :
        access procedure
          (Self    : in out Extended;
           Enable  : Boolean;
           Options : Godot.GArray) := null;
      Add_Frame :
        access procedure
          (Self : in out Extended;
           Data : Godot.GArray) := null;
      Tick :
        access procedure
          (Self               : in out Extended;
           Frame_Time         : Long_Float;
           Process_Time       : Long_Float;
           Physics_Time       : Long_Float;
           Physics_Frame_Time : Long_Float) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EngineProfiler;
