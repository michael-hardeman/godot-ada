--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.MainLoop;

package body Godot.MainLoop is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MainLoop.MainLoop do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return MainLoop'Class is
   begin
      return MainLoop'Class (Runtime.Construct_Object ("MainLoop", MainLoop'Tag));
   end Create;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Initialize_Callback :
        access procedure
          (Self : in out Extended) := Initialize;
      procedure Initialize_Thunk
        is new Godot.Virtuals.MainLoop.Initialize
          (Extended, Initialize_Callback);
      Physics_Process_Callback :
        access function
          (Self        : in out Extended;
           Delta_Value : Long_Float)
          return Boolean := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.MainLoop.Physics_Process
          (Extended, Physics_Process_Callback);
      Process_Callback :
        access function
          (Self        : in out Extended;
           Delta_Value : Long_Float)
          return Boolean := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.MainLoop.Process
          (Extended, Process_Callback);
      Finalize_Callback :
        access procedure
          (Self : in out Extended) := Finalize;
      procedure Finalize_Thunk
        is new Godot.Virtuals.MainLoop.Finalize
          (Extended, Finalize_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Initialize /= null then
            Shared.Add_Virtual ("_initialize", Initialize_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Shared.Add_Virtual ("_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Shared.Add_Virtual ("_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Finalize /= null then
            Shared.Add_Virtual ("_finalize", Finalize_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("MainLoop", Godot.MainLoop.MainLoop'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.MainLoop;
