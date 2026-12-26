--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.MeshLibrary;
with Godot.PhysicsMaterial;
with Godot.Resource;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;

package body Godot.GridMap is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GridMap.GridMap do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GridMap'Class is
   begin
      return GridMap'Class (Runtime.Construct_Object ("GridMap", GridMap'Tag));
   end Create;

   Set_Collision_Layer_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Layer (Self : Godot.GridMap.GridMap; Layer : Interfaces.Unsigned_32) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Set_Collision_Layer_Bind, "GridMap", "set_collision_layer", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], System.Null_Address);
   end Set_Collision_Layer;

   Get_Collision_Layer_Bind : Runtime.Method_Cache;

   function Get_Collision_Layer (Self : Godot.GridMap.GridMap) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Layer_Bind, "GridMap", "get_collision_layer", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Collision_Layer;

   Set_Collision_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Mask (Self : Godot.GridMap.GridMap; Mask : Interfaces.Unsigned_32) is
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Set_Collision_Mask_Bind, "GridMap", "set_collision_mask", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Mask_Argument'Address], System.Null_Address);
   end Set_Collision_Mask;

   Get_Collision_Mask_Bind : Runtime.Method_Cache;

   function Get_Collision_Mask (Self : Godot.GridMap.GridMap) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Mask_Bind, "GridMap", "get_collision_mask", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Collision_Mask;

   Set_Collision_Mask_Value_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Mask_Value
     (Self         : Godot.GridMap.GridMap;
      Layer_Number : Integer;
      Value        : Boolean) is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Value);
   begin
      Runtime.Call (Set_Collision_Mask_Value_Bind, "GridMap", "set_collision_mask_value", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Set_Collision_Mask_Value;

   Get_Collision_Mask_Value_Bind : Runtime.Method_Cache;

   function Get_Collision_Mask_Value (Self : Godot.GridMap.GridMap; Layer_Number : Integer) return Boolean is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Collision_Mask_Value_Bind, "GridMap", "get_collision_mask_value", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Collision_Mask_Value;

   Set_Collision_Layer_Value_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Layer_Value
     (Self         : Godot.GridMap.GridMap;
      Layer_Number : Integer;
      Value        : Boolean) is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Value);
   begin
      Runtime.Call (Set_Collision_Layer_Value_Bind, "GridMap", "set_collision_layer_value", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Set_Collision_Layer_Value;

   Get_Collision_Layer_Value_Bind : Runtime.Method_Cache;

   function Get_Collision_Layer_Value (Self : Godot.GridMap.GridMap; Layer_Number : Integer) return Boolean is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Collision_Layer_Value_Bind, "GridMap", "get_collision_layer_value", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Collision_Layer_Value;

   Set_Collision_Priority_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Priority (Self : Godot.GridMap.GridMap; Priority : Float) is
      Priority_Argument : aliased constant Long_Float := Long_Float (Priority);
   begin
      Runtime.Call (Set_Collision_Priority_Bind, "GridMap", "set_collision_priority", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Priority_Argument'Address], System.Null_Address);
   end Set_Collision_Priority;

   Get_Collision_Priority_Bind : Runtime.Method_Cache;

   function Get_Collision_Priority (Self : Godot.GridMap.GridMap) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Collision_Priority_Bind, "GridMap", "get_collision_priority", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Collision_Priority;

   Set_Collision_Visibility_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Visibility_Mode
     (Self            : Godot.GridMap.GridMap;
      Visibility_Mode : Godot.GridMap.DebugVisibilityMode) is
      Visibility_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GridMap.DebugVisibilityMode'Enum_Rep (Visibility_Mode);
   begin
      Runtime.Call (Set_Collision_Visibility_Mode_Bind, "GridMap", "set_collision_visibility_mode", 4160694578,
         Runtime.Not_Null (Godot.Handle (Self)), [Visibility_Mode_Argument'Address], System.Null_Address);
   end Set_Collision_Visibility_Mode;

   Get_Collision_Visibility_Mode_Bind : Runtime.Method_Cache;

   function Get_Collision_Visibility_Mode (Self : Godot.GridMap.GridMap) return Godot.GridMap.DebugVisibilityMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Visibility_Mode_Bind, "GridMap", "get_collision_visibility_mode", 3729798365,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GridMap.DebugVisibilityMode'Enum_Val (Result);
   end Get_Collision_Visibility_Mode;

   Set_Physics_Material_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Material
     (Self     : Godot.GridMap.GridMap;
      Material : Godot.PhysicsMaterial.PhysicsMaterial'Class) is
      Material_Argument : aliased constant System.Address := Godot.Handle (Material);
   begin
      Runtime.Call (Set_Physics_Material_Bind, "GridMap", "set_physics_material", 1784508650,
         Runtime.Not_Null (Godot.Handle (Self)), [Material_Argument'Address], System.Null_Address);
   end Set_Physics_Material;

   Get_Physics_Material_Bind : Runtime.Method_Cache;

   function Get_Physics_Material (Self : Godot.GridMap.GridMap) return Godot.PhysicsMaterial.PhysicsMaterial'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Physics_Material_Bind, "GridMap", "get_physics_material", 2521850424,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PhysicsMaterial.PhysicsMaterial'Class (Runtime.Wrap (Result,
         Godot.PhysicsMaterial.PhysicsMaterial'Tag, Owned => True));
   end Get_Physics_Material;

   Set_Bake_Navigation_Bind : Runtime.Method_Cache;

   procedure Set_Bake_Navigation (Self : Godot.GridMap.GridMap; Bake_Navigation : Boolean) is
      Bake_Navigation_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Bake_Navigation);
   begin
      Runtime.Call (Set_Bake_Navigation_Bind, "GridMap", "set_bake_navigation", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Bake_Navigation_Argument'Address], System.Null_Address);
   end Set_Bake_Navigation;

   Is_Baking_Navigation_Bind : Runtime.Method_Cache;

   function Is_Baking_Navigation (Self : Godot.GridMap.GridMap) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Baking_Navigation_Bind, "GridMap", "is_baking_navigation", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Baking_Navigation;

   Set_Navigation_Map_Bind : Runtime.Method_Cache;

   procedure Set_Navigation_Map (Self : Godot.GridMap.GridMap; Navigation_Map : Godot.RID) is
      Navigation_Map_Argument : aliased constant Godot.RID := Navigation_Map;
   begin
      Runtime.Call (Set_Navigation_Map_Bind, "GridMap", "set_navigation_map", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Navigation_Map_Argument'Address], System.Null_Address);
   end Set_Navigation_Map;

   Get_Navigation_Map_Bind : Runtime.Method_Cache;

   function Get_Navigation_Map (Self : Godot.GridMap.GridMap) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Navigation_Map_Bind, "GridMap", "get_navigation_map", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Navigation_Map;

   Set_Mesh_Library_Bind : Runtime.Method_Cache;

   procedure Set_Mesh_Library (Self : Godot.GridMap.GridMap; Mesh_Library : Godot.MeshLibrary.MeshLibrary'Class) is
      Mesh_Library_Argument : aliased constant System.Address := Godot.Handle (Mesh_Library);
   begin
      Runtime.Call (Set_Mesh_Library_Bind, "GridMap", "set_mesh_library", 1488083439,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Library_Argument'Address], System.Null_Address);
   end Set_Mesh_Library;

   Get_Mesh_Library_Bind : Runtime.Method_Cache;

   function Get_Mesh_Library (Self : Godot.GridMap.GridMap) return Godot.MeshLibrary.MeshLibrary'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Mesh_Library_Bind, "GridMap", "get_mesh_library", 3350993772,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.MeshLibrary.MeshLibrary'Class (Runtime.Wrap (Result, Godot.MeshLibrary.MeshLibrary'Tag,
         Owned => True));
   end Get_Mesh_Library;

   Set_Cell_Size_Bind : Runtime.Method_Cache;

   procedure Set_Cell_Size (Self : Godot.GridMap.GridMap; Size : Godot.Vector3) is
      Size_Argument : aliased constant Godot.Vector3 := Size;
   begin
      Runtime.Call (Set_Cell_Size_Bind, "GridMap", "set_cell_size", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Cell_Size;

   Get_Cell_Size_Bind : Runtime.Method_Cache;

   function Get_Cell_Size (Self : Godot.GridMap.GridMap) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Cell_Size_Bind, "GridMap", "get_cell_size", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Cell_Size;

   Set_Cell_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Cell_Scale (Self : Godot.GridMap.GridMap; Scale : Float) is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Set_Cell_Scale_Bind, "GridMap", "set_cell_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_Cell_Scale;

   Get_Cell_Scale_Bind : Runtime.Method_Cache;

   function Get_Cell_Scale (Self : Godot.GridMap.GridMap) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Cell_Scale_Bind, "GridMap", "get_cell_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Cell_Scale;

   Set_Octant_Size_Bind : Runtime.Method_Cache;

   procedure Set_Octant_Size (Self : Godot.GridMap.GridMap; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Octant_Size_Bind, "GridMap", "set_octant_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Octant_Size;

   Get_Octant_Size_Bind : Runtime.Method_Cache;

   function Get_Octant_Size (Self : Godot.GridMap.GridMap) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Octant_Size_Bind, "GridMap", "get_octant_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Octant_Size;

   Set_Cell_Item_Bind : Runtime.Method_Cache;

   procedure Set_Cell_Item
     (Self        : Godot.GridMap.GridMap;
      Position    : Godot.Vector3i;
      Item        : Integer;
      Orientation : Integer := 0) is
      Position_Argument : aliased constant Godot.Vector3i := Position;
      Item_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Item);
      Orientation_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Orientation);
   begin
      Runtime.Call (Set_Cell_Item_Bind, "GridMap", "set_cell_item", 3449088946,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address, Item_Argument'Address,
         Orientation_Argument'Address], System.Null_Address);
   end Set_Cell_Item;

   Get_Cell_Item_Bind : Runtime.Method_Cache;

   function Get_Cell_Item (Self : Godot.GridMap.GridMap; Position : Godot.Vector3i) return Integer is
      Position_Argument : aliased constant Godot.Vector3i := Position;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Cell_Item_Bind, "GridMap", "get_cell_item", 3724960147,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Cell_Item;

   Get_Cell_Item_Orientation_Bind : Runtime.Method_Cache;

   function Get_Cell_Item_Orientation (Self : Godot.GridMap.GridMap; Position : Godot.Vector3i) return Integer is
      Position_Argument : aliased constant Godot.Vector3i := Position;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Cell_Item_Orientation_Bind, "GridMap", "get_cell_item_orientation", 3724960147,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Cell_Item_Orientation;

   Get_Cell_Item_Basis_Bind : Runtime.Method_Cache;

   function Get_Cell_Item_Basis (Self : Godot.GridMap.GridMap; Position : Godot.Vector3i) return Godot.Basis is
      Position_Argument : aliased constant Godot.Vector3i := Position;
      Result : aliased Godot.Basis;
   begin
      Runtime.Call (Get_Cell_Item_Basis_Bind, "GridMap", "get_cell_item_basis", 3493604918,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], Result'Address);
      return Result;
   end Get_Cell_Item_Basis;

   Get_Basis_With_Orthogonal_Index_Bind : Runtime.Method_Cache;

   function Get_Basis_With_Orthogonal_Index (Self : Godot.GridMap.GridMap; Index : Integer) return Godot.Basis is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Basis;
   begin
      Runtime.Call (Get_Basis_With_Orthogonal_Index_Bind, "GridMap", "get_basis_with_orthogonal_index", 2816196998,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result;
   end Get_Basis_With_Orthogonal_Index;

   Get_Orthogonal_Index_From_Basis_Bind : Runtime.Method_Cache;

   function Get_Orthogonal_Index_From_Basis (Self : Godot.GridMap.GridMap; Basis_Value : Godot.Basis) return Integer is
      Basis_Value_Argument : aliased constant Godot.Basis := Basis_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Orthogonal_Index_From_Basis_Bind, "GridMap", "get_orthogonal_index_from_basis", 4210359952,
         Runtime.Not_Null (Godot.Handle (Self)), [Basis_Value_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Orthogonal_Index_From_Basis;

   Local_To_Map_Bind : Runtime.Method_Cache;

   function Local_To_Map (Self : Godot.GridMap.GridMap; Local_Position : Godot.Vector3) return Godot.Vector3i is
      Local_Position_Argument : aliased constant Godot.Vector3 := Local_Position;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call (Local_To_Map_Bind, "GridMap", "local_to_map", 1257687843, Runtime.Not_Null (Godot.Handle (Self)),
         [Local_Position_Argument'Address], Result'Address);
      return Result;
   end Local_To_Map;

   Map_To_Local_Bind : Runtime.Method_Cache;

   function Map_To_Local (Self : Godot.GridMap.GridMap; Map_Position : Godot.Vector3i) return Godot.Vector3 is
      Map_Position_Argument : aliased constant Godot.Vector3i := Map_Position;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Map_To_Local_Bind, "GridMap", "map_to_local", 1088329196, Runtime.Not_Null (Godot.Handle (Self)),
         [Map_Position_Argument'Address], Result'Address);
      return Result;
   end Map_To_Local;

   Resource_Changed_Bind : Runtime.Method_Cache;

   procedure Resource_Changed (Self : Godot.GridMap.GridMap; Resource_Value : Godot.Resource.Resource'Class) is
      Resource_Value_Argument : aliased constant System.Address := Godot.Handle (Resource_Value);
   begin
      Runtime.Call (Resource_Changed_Bind, "GridMap", "resource_changed", 968641751,
         Runtime.Not_Null (Godot.Handle (Self)), [Resource_Value_Argument'Address], System.Null_Address);
   end Resource_Changed;

   Set_Center_X_Bind : Runtime.Method_Cache;

   procedure Set_Center_X (Self : Godot.GridMap.GridMap; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Center_X_Bind, "GridMap", "set_center_x", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Center_X;

   Get_Center_X_Bind : Runtime.Method_Cache;

   function Get_Center_X (Self : Godot.GridMap.GridMap) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Center_X_Bind, "GridMap", "get_center_x", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Center_X;

   Set_Center_Y_Bind : Runtime.Method_Cache;

   procedure Set_Center_Y (Self : Godot.GridMap.GridMap; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Center_Y_Bind, "GridMap", "set_center_y", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Center_Y;

   Get_Center_Y_Bind : Runtime.Method_Cache;

   function Get_Center_Y (Self : Godot.GridMap.GridMap) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Center_Y_Bind, "GridMap", "get_center_y", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Center_Y;

   Set_Center_Z_Bind : Runtime.Method_Cache;

   procedure Set_Center_Z (Self : Godot.GridMap.GridMap; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Center_Z_Bind, "GridMap", "set_center_z", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Center_Z;

   Get_Center_Z_Bind : Runtime.Method_Cache;

   function Get_Center_Z (Self : Godot.GridMap.GridMap) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Center_Z_Bind, "GridMap", "get_center_z", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Center_Z;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.GridMap.GridMap) is
   begin
      Runtime.Call (Clear_Bind, "GridMap", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Get_Used_Cells_Bind : Runtime.Method_Cache;

   function Get_Used_Cells (Self : Godot.GridMap.GridMap) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Used_Cells_Bind, "GridMap", "get_used_cells", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Used_Cells;

   Get_Used_Cells_By_Item_Bind : Runtime.Method_Cache;

   function Get_Used_Cells_By_Item (Self : Godot.GridMap.GridMap; Item : Integer) return Godot.GArray is
      Item_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Item);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Used_Cells_By_Item_Bind, "GridMap", "get_used_cells_by_item", 663333327,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Used_Cells_By_Item;

   Get_Used_Octants_Bind : Runtime.Method_Cache;

   function Get_Used_Octants (Self : Godot.GridMap.GridMap) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Used_Octants_Bind, "GridMap", "get_used_octants", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Used_Octants;

   Get_Used_Octants_By_Item_Bind : Runtime.Method_Cache;

   function Get_Used_Octants_By_Item (Self : Godot.GridMap.GridMap; Item : Integer) return Godot.GArray is
      Item_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Item);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Used_Octants_By_Item_Bind, "GridMap", "get_used_octants_by_item", 663333327,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Used_Octants_By_Item;

   Get_Used_Cells_In_Octant_Bind : Runtime.Method_Cache;

   function Get_Used_Cells_In_Octant
     (Self          : Godot.GridMap.GridMap;
      Octant_Coords : Godot.Vector3i) return Godot.GArray is
      Octant_Coords_Argument : aliased constant Godot.Vector3i := Octant_Coords;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Used_Cells_In_Octant_Bind, "GridMap", "get_used_cells_in_octant", 2658725580,
         Runtime.Not_Null (Godot.Handle (Self)), [Octant_Coords_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Used_Cells_In_Octant;

   Get_Used_Cells_In_Octant_By_Item_Bind : Runtime.Method_Cache;

   function Get_Used_Cells_In_Octant_By_Item
     (Self          : Godot.GridMap.GridMap;
      Octant_Coords : Godot.Vector3i;
      Item          : Integer) return Godot.GArray is
      Octant_Coords_Argument : aliased constant Godot.Vector3i := Octant_Coords;
      Item_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Item);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Used_Cells_In_Octant_By_Item_Bind, "GridMap", "get_used_cells_in_octant_by_item", 2384667821,
         Runtime.Not_Null (Godot.Handle (Self)), [Octant_Coords_Argument'Address, Item_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Used_Cells_In_Octant_By_Item;

   Get_Octants_In_Bounds_Bind : Runtime.Method_Cache;

   function Get_Octants_In_Bounds (Self : Godot.GridMap.GridMap; Bounds : Godot.AABB) return Godot.GArray is
      Bounds_Argument : aliased constant Godot.AABB := Bounds;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Octants_In_Bounds_Bind, "GridMap", "get_octants_in_bounds", 2489849902,
         Runtime.Not_Null (Godot.Handle (Self)), [Bounds_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Octants_In_Bounds;

   Get_Used_Octants_In_Bounds_Bind : Runtime.Method_Cache;

   function Get_Used_Octants_In_Bounds (Self : Godot.GridMap.GridMap; Bounds : Godot.AABB) return Godot.GArray is
      Bounds_Argument : aliased constant Godot.AABB := Bounds;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Used_Octants_In_Bounds_Bind, "GridMap", "get_used_octants_in_bounds", 2489849902,
         Runtime.Not_Null (Godot.Handle (Self)), [Bounds_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Used_Octants_In_Bounds;

   Get_Octant_Coords_From_Cell_Coords_Bind : Runtime.Method_Cache;

   function Get_Octant_Coords_From_Cell_Coords
     (Self        : Godot.GridMap.GridMap;
      Cell_Coords : Godot.Vector3i) return Godot.Vector3i is
      Cell_Coords_Argument : aliased constant Godot.Vector3i := Cell_Coords;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call (Get_Octant_Coords_From_Cell_Coords_Bind, "GridMap", "get_octant_coords_from_cell_coords",
         2075501597, Runtime.Not_Null (Godot.Handle (Self)), [Cell_Coords_Argument'Address], Result'Address);
      return Result;
   end Get_Octant_Coords_From_Cell_Coords;

   Get_Meshes_Bind : Runtime.Method_Cache;

   function Get_Meshes (Self : Godot.GridMap.GridMap) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Meshes_Bind, "GridMap", "get_meshes", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Meshes;

   Get_Bake_Meshes_Bind : Runtime.Method_Cache;

   function Get_Bake_Meshes (Self : Godot.GridMap.GridMap) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Bake_Meshes_Bind, "GridMap", "get_bake_meshes", 2915620761,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Bake_Meshes;

   Get_Bake_Mesh_Instance_Bind : Runtime.Method_Cache;

   function Get_Bake_Mesh_Instance (Self : Godot.GridMap.GridMap; Idx : Integer) return Godot.RID is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Bake_Mesh_Instance_Bind, "GridMap", "get_bake_mesh_instance", 937000113,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Bake_Mesh_Instance;

   Clear_Baked_Meshes_Bind : Runtime.Method_Cache;

   procedure Clear_Baked_Meshes (Self : Godot.GridMap.GridMap) is
   begin
      Runtime.Call (Clear_Baked_Meshes_Bind, "GridMap", "clear_baked_meshes", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Baked_Meshes;

   Make_Baked_Meshes_Bind : Runtime.Method_Cache;

   procedure Make_Baked_Meshes
     (Self                   : Godot.GridMap.GridMap;
      Gen_Lightmap_Uv        : Boolean := False;
      Lightmap_Uv_Texel_Size : Float := 0.1) is
      Gen_Lightmap_Uv_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Gen_Lightmap_Uv);
      Lightmap_Uv_Texel_Size_Argument : aliased constant Long_Float := Long_Float (Lightmap_Uv_Texel_Size);
   begin
      Runtime.Call (Make_Baked_Meshes_Bind, "GridMap", "make_baked_meshes", 3609286057,
         Runtime.Not_Null (Godot.Handle (Self)), [Gen_Lightmap_Uv_Argument'Address,
         Lightmap_Uv_Texel_Size_Argument'Address], System.Null_Address);
   end Make_Baked_Meshes;

   Set_Debug_Show_Octants_Bind : Runtime.Method_Cache;

   procedure Set_Debug_Show_Octants (Self : Godot.GridMap.GridMap; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Debug_Show_Octants_Bind, "GridMap", "set_debug_show_octants", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Debug_Show_Octants;

   Get_Debug_Show_Octants_Bind : Runtime.Method_Cache;

   function Get_Debug_Show_Octants (Self : Godot.GridMap.GridMap) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Debug_Show_Octants_Bind, "GridMap", "get_debug_show_octants", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Debug_Show_Octants;

   Set_Debug_Octant_Color_Bind : Runtime.Method_Cache;

   procedure Set_Debug_Octant_Color (Self : Godot.GridMap.GridMap; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Debug_Octant_Color_Bind, "GridMap", "set_debug_octant_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Debug_Octant_Color;

   Get_Debug_Octant_Color_Bind : Runtime.Method_Cache;

   function Get_Debug_Octant_Color (Self : Godot.GridMap.GridMap) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Debug_Octant_Color_Bind, "GridMap", "get_debug_octant_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Debug_Octant_Color;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "GridMap", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GridMap", Godot.GridMap.GridMap'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.GridMap;
