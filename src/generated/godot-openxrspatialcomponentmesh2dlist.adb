--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with System;
with Godot.Virtuals.OpenXRSpatialComponentData;

package body Godot.OpenXRSpatialComponentMesh2DList is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRSpatialComponentMesh2DList.OpenXRSpatialComponentMesh2DList do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRSpatialComponentMesh2DList'Class is
   begin
      return OpenXRSpatialComponentMesh2DList'Class (Runtime.Construct_Object ("OpenXRSpatialComponentMesh2DList",
        OpenXRSpatialComponentMesh2DList'Tag));
   end Create;

   Get_Transform_Bind : Runtime.Method_Cache;

   function Get_Transform
     (Self  : Godot.OpenXRSpatialComponentMesh2DList.OpenXRSpatialComponentMesh2DList;
      Index : Long_Long_Integer) return Godot.Transform3D is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Transform_Bind, "OpenXRSpatialComponentMesh2DList", "get_transform", 1965739696,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result;
   end Get_Transform;

   Get_Vertices_Bind : Runtime.Method_Cache;

   function Get_Vertices
     (Self     : Godot.OpenXRSpatialComponentMesh2DList.OpenXRSpatialComponentMesh2DList;
      Snapshot : Godot.RID;
      Index    : Long_Long_Integer) return Godot.PackedVector2Array is
      Snapshot_Argument : aliased constant Godot.RID := Snapshot;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Vertices_Bind, "OpenXRSpatialComponentMesh2DList", "get_vertices", 110850971,
         Runtime.Not_Null (Godot.Handle (Self)), [Snapshot_Argument'Address, Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Vertices;

   Get_Indices_Bind : Runtime.Method_Cache;

   function Get_Indices
     (Self     : Godot.OpenXRSpatialComponentMesh2DList.OpenXRSpatialComponentMesh2DList;
      Snapshot : Godot.RID;
      Index    : Long_Long_Integer) return Godot.PackedInt32Array is
      Snapshot_Argument : aliased constant Godot.RID := Snapshot;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Indices_Bind, "OpenXRSpatialComponentMesh2DList", "get_indices", 3393655756,
         Runtime.Not_Null (Godot.Handle (Self)), [Snapshot_Argument'Address, Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Indices;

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
      Runtime.Register_Class ("OpenXRSpatialComponentMesh2DList",
        Godot.OpenXRSpatialComponentMesh2DList.OpenXRSpatialComponentMesh2DList'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRSpatialComponentMesh2DList;
