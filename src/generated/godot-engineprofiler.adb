--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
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
      return EngineProfiler'Class (Runtime.Construct_Object ("EngineProfiler", EngineProfiler'Tag, Counted => True));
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
         Class := Registry.New_Class (Name, "EngineProfiler", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Toggle /= null then
            Registry.Add_Virtual (Class, "_toggle", Toggle_Thunk'Unrestricted_Access);
         end if;
         if Add_Frame /= null then
            Registry.Add_Virtual (Class, "_add_frame", Add_Frame_Thunk'Unrestricted_Access);
         end if;
         if Tick /= null then
            Registry.Add_Virtual (Class, "_tick", Tick_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EngineProfiler", Godot.EngineProfiler.EngineProfiler'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EngineProfiler;
