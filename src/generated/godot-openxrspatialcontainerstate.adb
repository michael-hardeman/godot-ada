--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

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
        OpenXRSpatialContainerState'Tag));
   end Create;

   Get_Bounds_Mode_Bind : Runtime.Method_Cache;

   function Get_Bounds_Mode
     (Self : Godot.OpenXRSpatialContainerState.OpenXRSpatialContainerState)
     return Godot.OpenXRSpatialContainerState.BoundsMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bounds_Mode_Bind, "OpenXRSpatialContainerState", "get_bounds_mode", 1708123309,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRSpatialContainerState.BoundsMode'Enum_Val (Result);
   end Get_Bounds_Mode;

   Is_Interactable_Bind : Runtime.Method_Cache;

   function Is_Interactable (Self : Godot.OpenXRSpatialContainerState.OpenXRSpatialContainerState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Interactable_Bind, "OpenXRSpatialContainerState", "is_interactable", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Interactable;

   Is_Visible_Bind : Runtime.Method_Cache;

   function Is_Visible (Self : Godot.OpenXRSpatialContainerState.OpenXRSpatialContainerState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Visible_Bind, "OpenXRSpatialContainerState", "is_visible", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Visible;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRSpatialContainerState",
        Godot.OpenXRSpatialContainerState.OpenXRSpatialContainerState'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRSpatialContainerState;
