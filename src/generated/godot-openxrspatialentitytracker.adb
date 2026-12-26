--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRStructureBase;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.OpenXRSpatialEntityTracker is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRSpatialEntityTracker'Class is
   begin
      return OpenXRSpatialEntityTracker'Class (Runtime.Construct_Object ("OpenXRSpatialEntityTracker",
        OpenXRSpatialEntityTracker'Tag, Counted => True));
   end Create;

   Set_Spatial_Context_Bind : Runtime.Method_Cache;

   procedure Set_Spatial_Context
     (Self            : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker;
      Spatial_Context : Godot.RID) is
      Spatial_Context_Argument : aliased constant Godot.RID := Spatial_Context;
   begin
      Runtime.Call (Set_Spatial_Context_Bind, "OpenXRSpatialEntityTracker", "set_spatial_context", 2722037293,
         Godot.Handle (Self), [Spatial_Context_Argument'Address], System.Null_Address);
   end Set_Spatial_Context;

   Get_Spatial_Context_Bind : Runtime.Method_Cache;

   function Get_Spatial_Context (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Spatial_Context_Bind, "OpenXRSpatialEntityTracker", "get_spatial_context", 2944877500,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Spatial_Context;

   Set_Entity_Bind : Runtime.Method_Cache;

   procedure Set_Entity (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker; Entity : Godot.RID) is
      Entity_Argument : aliased constant Godot.RID := Entity;
   begin
      Runtime.Call (Set_Entity_Bind, "OpenXRSpatialEntityTracker", "set_entity", 2722037293, Godot.Handle (Self),
         [Entity_Argument'Address], System.Null_Address);
   end Set_Entity;

   Get_Entity_Bind : Runtime.Method_Cache;

   function Get_Entity (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Entity_Bind, "OpenXRSpatialEntityTracker", "get_entity", 2944877500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Entity;

   Set_Spatial_Tracking_State_Bind : Runtime.Method_Cache;

   procedure Set_Spatial_Tracking_State
     (Self                   : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker;
      Spatial_Tracking_State : Godot.OpenXRSpatialEntityTracker.EntityTrackingState) is
      Spatial_Tracking_State_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OpenXRSpatialEntityTracker.EntityTrackingState'Enum_Rep (Spatial_Tracking_State);
   begin
      Runtime.Call (Set_Spatial_Tracking_State_Bind, "OpenXRSpatialEntityTracker", "set_spatial_tracking_state",
         2170234447, Godot.Handle (Self), [Spatial_Tracking_State_Argument'Address], System.Null_Address);
   end Set_Spatial_Tracking_State;

   Get_Spatial_Tracking_State_Bind : Runtime.Method_Cache;

   function Get_Spatial_Tracking_State
     (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker)
     return Godot.OpenXRSpatialEntityTracker.EntityTrackingState is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Spatial_Tracking_State_Bind, "OpenXRSpatialEntityTracker", "get_spatial_tracking_state",
         3351876560, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRSpatialEntityTracker.EntityTrackingState'Enum_Val (Result);
   end Get_Spatial_Tracking_State;

   Get_Next_Bind : Runtime.Method_Cache;

   function Get_Next
     (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker)
     return Godot.OpenXRStructureBase.OpenXRStructureBase'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Next_Bind, "OpenXRSpatialEntityTracker", "get_next", 2798796760, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRStructureBase.OpenXRStructureBase'Class (Runtime.Wrap (Result,
         Godot.OpenXRStructureBase.OpenXRStructureBase'Tag, Counted => True, Owned => True));
   end Get_Next;

   Add_Next_Bind : Runtime.Method_Cache;

   procedure Add_Next
     (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker;
      Next : Godot.OpenXRStructureBase.OpenXRStructureBase'Class) is
      Next_Argument : aliased constant System.Address := Godot.Handle (Next);
   begin
      Runtime.Call (Add_Next_Bind, "OpenXRSpatialEntityTracker", "add_next", 334698771, Godot.Handle (Self),
         [Next_Argument'Address], System.Null_Address);
   end Add_Next;

   Remove_Next_Bind : Runtime.Method_Cache;

   procedure Remove_Next
     (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker;
      Next : Godot.OpenXRStructureBase.OpenXRStructureBase'Class) is
      Next_Argument : aliased constant System.Address := Godot.Handle (Next);
   begin
      Runtime.Call (Remove_Next_Bind, "OpenXRSpatialEntityTracker", "remove_next", 334698771, Godot.Handle (Self),
         [Next_Argument'Address], System.Null_Address);
   end Remove_Next;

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
         Class := Registry.New_Class (Name, "OpenXRSpatialEntityTracker", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRSpatialEntityTracker",
        Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.OpenXRSpatialEntityTracker;
