--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.OpenXRSpatialComponentData;

package body Godot.OpenXRSpatialComponentMarkerList is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRSpatialComponentMarkerList.OpenXRSpatialComponentMarkerList do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRSpatialComponentMarkerList'Class is
   begin
      return OpenXRSpatialComponentMarkerList'Class (Runtime.Construct_Object ("OpenXRSpatialComponentMarkerList",
        OpenXRSpatialComponentMarkerList'Tag, Counted => True));
   end Create;

   Get_Marker_Type_Bind : Runtime.Method_Cache;

   function Get_Marker_Type
     (Self  : Godot.OpenXRSpatialComponentMarkerList.OpenXRSpatialComponentMarkerList;
      Index : Long_Long_Integer) return Godot.OpenXRSpatialComponentMarkerList.MarkerType is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Marker_Type_Bind, "OpenXRSpatialComponentMarkerList", "get_marker_type", 2627847866,
         Godot.Handle (Self), [Index_Argument'Address], Result'Address);
      return Godot.OpenXRSpatialComponentMarkerList.MarkerType'Enum_Val (Result);
   end Get_Marker_Type;

   Get_Marker_Id_Bind : Runtime.Method_Cache;

   function Get_Marker_Id
     (Self  : Godot.OpenXRSpatialComponentMarkerList.OpenXRSpatialComponentMarkerList;
      Index : Long_Long_Integer) return Interfaces.Unsigned_32 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Marker_Id_Bind, "OpenXRSpatialComponentMarkerList", "get_marker_id", 923996154,
         Godot.Handle (Self), [Index_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Marker_Id;

   Get_Marker_Data_Bind : Runtime.Method_Cache;

   function Get_Marker_Data
     (Self     : Godot.OpenXRSpatialComponentMarkerList.OpenXRSpatialComponentMarkerList;
      Snapshot : Godot.RID;
      Index    : Long_Long_Integer) return Godot.Variant is
      Snapshot_Argument : aliased constant Godot.RID := Snapshot;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Marker_Data_Bind, "OpenXRSpatialComponentMarkerList", "get_marker_data", 4069510997,
         Godot.Handle (Self), [Snapshot_Argument'Address, Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Marker_Data;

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
      Set_Capacity_Callback :
        access procedure
          (Self     : in out Extended;
           Capacity : Interfaces.Unsigned_32) := Set_Capacity;
      procedure Set_Capacity_Thunk
        is new Godot.Virtuals.OpenXRSpatialComponentData.Set_Capacity
          (Extended, Set_Capacity_Callback);
      Get_Component_Type_Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_64 := Get_Component_Type;
      procedure Get_Component_Type_Thunk
        is new Godot.Virtuals.OpenXRSpatialComponentData.Get_Component_Type
          (Extended, Get_Component_Type_Callback);
      Get_Structure_Data_Callback :
        access function
          (Self : in out Extended;
           Next : Interfaces.Unsigned_64)
          return Interfaces.Unsigned_64 := Get_Structure_Data;
      procedure Get_Structure_Data_Thunk
        is new Godot.Virtuals.OpenXRSpatialComponentData.Get_Structure_Data
          (Extended, Get_Structure_Data_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "OpenXRSpatialComponentMarkerList", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Set_Capacity /= null then
            Registry.Add_Virtual (Class, "_set_capacity", Set_Capacity_Thunk'Unrestricted_Access);
         end if;
         if Get_Component_Type /= null then
            Registry.Add_Virtual (Class, "_get_component_type", Get_Component_Type_Thunk'Unrestricted_Access);
         end if;
         if Get_Structure_Data /= null then
            Registry.Add_Virtual (Class, "_get_structure_data", Get_Structure_Data_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRSpatialComponentMarkerList",
        Godot.OpenXRSpatialComponentMarkerList.OpenXRSpatialComponentMarkerList'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.OpenXRSpatialComponentMarkerList;
