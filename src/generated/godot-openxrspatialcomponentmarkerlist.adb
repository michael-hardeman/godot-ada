--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with System;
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
        OpenXRSpatialComponentMarkerList'Tag));
   end Create;

   Get_Marker_Type_Bind : Runtime.Method_Cache;

   function Get_Marker_Type
     (Self  : Godot.OpenXRSpatialComponentMarkerList.OpenXRSpatialComponentMarkerList;
      Index : Long_Long_Integer) return Godot.OpenXRSpatialComponentMarkerList.MarkerType is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Marker_Type_Bind, "OpenXRSpatialComponentMarkerList", "get_marker_type", 2627847866,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Snapshot_Argument'Address, Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Marker_Data;

   package body Extension is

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
         Shared.Start_Class;
         if Set_Capacity /= null then
            Shared.Add_Virtual ("_set_capacity", Set_Capacity_Thunk'Unrestricted_Access);
         end if;
         if Get_Component_Type /= null then
            Shared.Add_Virtual ("_get_component_type", Get_Component_Type_Thunk'Unrestricted_Access);
         end if;
         if Get_Structure_Data /= null then
            Shared.Add_Virtual ("_get_structure_data", Get_Structure_Data_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRSpatialComponentMarkerList",
        Godot.OpenXRSpatialComponentMarkerList.OpenXRSpatialComponentMarkerList'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRSpatialComponentMarkerList;
