--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.OpenXRSpatialContainerState is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRSpatialContainerState.OpenXRSpatialContainerState do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRSpatialContainerState'Class is
   begin
      return OpenXRSpatialContainerState'Class (Runtime.Construct_Object ("OpenXRSpatialContainerState",
        OpenXRSpatialContainerState'Tag, Counted => True));
   end Create;

   Get_Bounds_Mode_Bind : Runtime.Method_Cache;

   function Get_Bounds_Mode
     (Self : Godot.OpenXRSpatialContainerState.OpenXRSpatialContainerState)
     return Godot.OpenXRSpatialContainerState.BoundsMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bounds_Mode_Bind, "OpenXRSpatialContainerState", "get_bounds_mode", 1708123309,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRSpatialContainerState.BoundsMode'Enum_Val (Result);
   end Get_Bounds_Mode;

   Is_Interactable_Bind : Runtime.Method_Cache;

   function Is_Interactable (Self : Godot.OpenXRSpatialContainerState.OpenXRSpatialContainerState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Interactable_Bind, "OpenXRSpatialContainerState", "is_interactable", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Interactable;

   Is_Visible_Bind : Runtime.Method_Cache;

   function Is_Visible (Self : Godot.OpenXRSpatialContainerState.OpenXRSpatialContainerState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Visible_Bind, "OpenXRSpatialContainerState", "is_visible", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Visible;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "OpenXRSpatialContainerState", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRSpatialContainerState",
        Godot.OpenXRSpatialContainerState.OpenXRSpatialContainerState'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.OpenXRSpatialContainerState;
