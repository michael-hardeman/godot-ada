--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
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
      return MainLoop'Class (Runtime.Construct_Object ("MainLoop", MainLoop'Tag, Counted => False));
   end Create;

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
         Class := Registry.New_Class (Name, "MainLoop", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Initialize /= null then
            Registry.Add_Virtual (Class, "_initialize", Initialize_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Finalize /= null then
            Registry.Add_Virtual (Class, "_finalize", Finalize_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("MainLoop", Godot.MainLoop.MainLoop'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.MainLoop;
