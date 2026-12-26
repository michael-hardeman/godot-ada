--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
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
        OpenXRSpatialComponentMesh2DList'Tag, Counted => True));
   end Create;

   Get_Transform_Bind : Runtime.Method_Cache;

   function Get_Transform
     (Self  : Godot.OpenXRSpatialComponentMesh2DList.OpenXRSpatialComponentMesh2DList;
      Index : Long_Long_Integer) return Godot.Transform3D is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Transform_Bind, "OpenXRSpatialComponentMesh2DList", "get_transform", 1965739696,
         Godot.Handle (Self), [Index_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Snapshot_Argument'Address, Index_Argument'Address], Result.Value.Native'Address);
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
         Godot.Handle (Self), [Snapshot_Argument'Address, Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Indices;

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
         Class := Registry.New_Class (Name, "OpenXRSpatialComponentMesh2DList", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("OpenXRSpatialComponentMesh2DList",
        Godot.OpenXRSpatialComponentMesh2DList.OpenXRSpatialComponentMesh2DList'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.OpenXRSpatialComponentMesh2DList;
