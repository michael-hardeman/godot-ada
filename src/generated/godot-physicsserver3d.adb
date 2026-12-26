--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsDirectBodyState3D;
with Godot.PhysicsDirectSpaceState3D;
with Godot.PhysicsServer3DRenderingServerHandler;
with Godot.PhysicsTestMotionParameters3D;
with Godot.PhysicsTestMotionResult3D;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.PhysicsServer3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsServer3D.PhysicsServer3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return PhysicsServer3D is
   begin
      return PhysicsServer3D (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "PhysicsServer3D"),
        PhysicsServer3D'Tag, Owned => False));
   end Singleton;

   World_Boundary_Shape_Create_Bind : Runtime.Method_Cache;

   function World_Boundary_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (World_Boundary_Shape_Create_Bind, "PhysicsServer3D", "world_boundary_shape_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end World_Boundary_Shape_Create;

   Separation_Ray_Shape_Create_Bind : Runtime.Method_Cache;

   function Separation_Ray_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Separation_Ray_Shape_Create_Bind, "PhysicsServer3D", "separation_ray_shape_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Separation_Ray_Shape_Create;

   Sphere_Shape_Create_Bind : Runtime.Method_Cache;

   function Sphere_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Sphere_Shape_Create_Bind, "PhysicsServer3D", "sphere_shape_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Sphere_Shape_Create;

   Box_Shape_Create_Bind : Runtime.Method_Cache;

   function Box_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Box_Shape_Create_Bind, "PhysicsServer3D", "box_shape_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Box_Shape_Create;

   Capsule_Shape_Create_Bind : Runtime.Method_Cache;

   function Capsule_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Capsule_Shape_Create_Bind, "PhysicsServer3D", "capsule_shape_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Capsule_Shape_Create;

   Cylinder_Shape_Create_Bind : Runtime.Method_Cache;

   function Cylinder_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Cylinder_Shape_Create_Bind, "PhysicsServer3D", "cylinder_shape_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Cylinder_Shape_Create;

   Convex_Polygon_Shape_Create_Bind : Runtime.Method_Cache;

   function Convex_Polygon_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Convex_Polygon_Shape_Create_Bind, "PhysicsServer3D", "convex_polygon_shape_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Convex_Polygon_Shape_Create;

   Concave_Polygon_Shape_Create_Bind : Runtime.Method_Cache;

   function Concave_Polygon_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Concave_Polygon_Shape_Create_Bind, "PhysicsServer3D", "concave_polygon_shape_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Concave_Polygon_Shape_Create;

   Heightmap_Shape_Create_Bind : Runtime.Method_Cache;

   function Heightmap_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Heightmap_Shape_Create_Bind, "PhysicsServer3D", "heightmap_shape_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Heightmap_Shape_Create;

   Custom_Shape_Create_Bind : Runtime.Method_Cache;

   function Custom_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Custom_Shape_Create_Bind, "PhysicsServer3D", "custom_shape_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Custom_Shape_Create;

   Shape_Set_Data_Bind : Runtime.Method_Cache;

   procedure Shape_Set_Data
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Shape : Godot.RID;
      Data  : Godot.Variant) is
      Shape_Argument : aliased constant Godot.RID := Shape;
   begin
      Runtime.Call (Shape_Set_Data_Bind, "PhysicsServer3D", "shape_set_data", 3175752987,
         Runtime.Not_Null (Godot.Handle (Self)), [Shape_Argument'Address, Data.Value.Native'Address],
         System.Null_Address);
   end Shape_Set_Data;

   Shape_Set_Margin_Bind : Runtime.Method_Cache;

   procedure Shape_Set_Margin
     (Self   : Godot.PhysicsServer3D.PhysicsServer3D;
      Shape  : Godot.RID;
      Margin : Float) is
      Shape_Argument : aliased constant Godot.RID := Shape;
      Margin_Argument : aliased constant Long_Float := Long_Float (Margin);
   begin
      Runtime.Call (Shape_Set_Margin_Bind, "PhysicsServer3D", "shape_set_margin", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Shape_Argument'Address, Margin_Argument'Address],
         System.Null_Address);
   end Shape_Set_Margin;

   Shape_Get_Type_Bind : Runtime.Method_Cache;

   function Shape_Get_Type
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Shape : Godot.RID) return Godot.PhysicsServer3D.ShapeType is
      Shape_Argument : aliased constant Godot.RID := Shape;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shape_Get_Type_Bind, "PhysicsServer3D", "shape_get_type", 3418923367,
         Runtime.Not_Null (Godot.Handle (Self)), [Shape_Argument'Address], Result'Address);
      return Godot.PhysicsServer3D.ShapeType'Enum_Val (Result);
   end Shape_Get_Type;

   Shape_Get_Data_Bind : Runtime.Method_Cache;

   function Shape_Get_Data (Self : Godot.PhysicsServer3D.PhysicsServer3D; Shape : Godot.RID) return Godot.Variant is
      Shape_Argument : aliased constant Godot.RID := Shape;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Shape_Get_Data_Bind, "PhysicsServer3D", "shape_get_data", 4171304767,
         Runtime.Not_Null (Godot.Handle (Self)), [Shape_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Shape_Get_Data;

   Shape_Get_Margin_Bind : Runtime.Method_Cache;

   function Shape_Get_Margin (Self : Godot.PhysicsServer3D.PhysicsServer3D; Shape : Godot.RID) return Float is
      Shape_Argument : aliased constant Godot.RID := Shape;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Shape_Get_Margin_Bind, "PhysicsServer3D", "shape_get_margin", 866169185,
         Runtime.Not_Null (Godot.Handle (Self)), [Shape_Argument'Address], Result'Address);
      return Float (Result);
   end Shape_Get_Margin;

   Space_Create_Bind : Runtime.Method_Cache;

   function Space_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Space_Create_Bind, "PhysicsServer3D", "space_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Space_Create;

   Space_Set_Active_Bind : Runtime.Method_Cache;

   procedure Space_Set_Active
     (Self   : Godot.PhysicsServer3D.PhysicsServer3D;
      Space  : Godot.RID;
      Active : Boolean) is
      Space_Argument : aliased constant Godot.RID := Space;
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
   begin
      Runtime.Call (Space_Set_Active_Bind, "PhysicsServer3D", "space_set_active", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Space_Argument'Address, Active_Argument'Address],
         System.Null_Address);
   end Space_Set_Active;

   Space_Is_Active_Bind : Runtime.Method_Cache;

   function Space_Is_Active (Self : Godot.PhysicsServer3D.PhysicsServer3D; Space : Godot.RID) return Boolean is
      Space_Argument : aliased constant Godot.RID := Space;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Space_Is_Active_Bind, "PhysicsServer3D", "space_is_active", 4155700596,
         Runtime.Not_Null (Godot.Handle (Self)), [Space_Argument'Address], Result'Address);
      return Result /= 0;
   end Space_Is_Active;

   Space_Set_Param_Bind : Runtime.Method_Cache;

   procedure Space_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Space : Godot.RID;
      Param : Godot.PhysicsServer3D.SpaceParameter;
      Value : Float) is
      Space_Argument : aliased constant Godot.RID := Space;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.SpaceParameter'Enum_Rep (Param);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Space_Set_Param_Bind, "PhysicsServer3D", "space_set_param", 2406017470,
         Runtime.Not_Null (Godot.Handle (Self)), [Space_Argument'Address, Param_Argument'Address,
         Value_Argument'Address], System.Null_Address);
   end Space_Set_Param;

   Space_Get_Param_Bind : Runtime.Method_Cache;

   function Space_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Space : Godot.RID;
      Param : Godot.PhysicsServer3D.SpaceParameter) return Float is
      Space_Argument : aliased constant Godot.RID := Space;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.SpaceParameter'Enum_Rep (Param);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Space_Get_Param_Bind, "PhysicsServer3D", "space_get_param", 1523206731,
         Runtime.Not_Null (Godot.Handle (Self)), [Space_Argument'Address, Param_Argument'Address], Result'Address);
      return Float (Result);
   end Space_Get_Param;

   Space_Get_Direct_State_Bind : Runtime.Method_Cache;

   function Space_Get_Direct_State
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Space : Godot.RID) return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class is
      Space_Argument : aliased constant Godot.RID := Space;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Space_Get_Direct_State_Bind, "PhysicsServer3D", "space_get_direct_state", 2048616813,
         Runtime.Not_Null (Godot.Handle (Self)), [Space_Argument'Address], Result'Address);
      return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class (Runtime.Wrap (Result,
         Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Tag, Owned => False));
   end Space_Get_Direct_State;

   Area_Create_Bind : Runtime.Method_Cache;

   function Area_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Area_Create_Bind, "PhysicsServer3D", "area_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Area_Create;

   Area_Set_Space_Bind : Runtime.Method_Cache;

   procedure Area_Set_Space
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Area  : Godot.RID;
      Space : Godot.RID) is
      Area_Argument : aliased constant Godot.RID := Area;
      Space_Argument : aliased constant Godot.RID := Space;
   begin
      Runtime.Call (Area_Set_Space_Bind, "PhysicsServer3D", "area_set_space", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Space_Argument'Address], System.Null_Address);
   end Area_Set_Space;

   Area_Get_Space_Bind : Runtime.Method_Cache;

   function Area_Get_Space (Self : Godot.PhysicsServer3D.PhysicsServer3D; Area : Godot.RID) return Godot.RID is
      Area_Argument : aliased constant Godot.RID := Area;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Area_Get_Space_Bind, "PhysicsServer3D", "area_get_space", 3814569979,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address], Result'Address);
      return Result;
   end Area_Get_Space;

   Area_Add_Shape_Bind : Runtime.Method_Cache;

   procedure Area_Add_Shape
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape     : Godot.RID;
      Transform : Godot.Transform3D := Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)), (0.0,
        0.0, 0.0));
      Disabled  : Boolean := False) is
      Area_Argument : aliased constant Godot.RID := Area;
      Shape_Argument : aliased constant Godot.RID := Shape;
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Area_Add_Shape_Bind, "PhysicsServer3D", "area_add_shape", 3711419014,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Shape_Argument'Address,
         Transform_Argument'Address, Disabled_Argument'Address], System.Null_Address);
   end Area_Add_Shape;

   Area_Set_Shape_Bind : Runtime.Method_Cache;

   procedure Area_Set_Shape
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape_Idx : Integer;
      Shape     : Godot.RID) is
      Area_Argument : aliased constant Godot.RID := Area;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Shape_Argument : aliased constant Godot.RID := Shape;
   begin
      Runtime.Call (Area_Set_Shape_Bind, "PhysicsServer3D", "area_set_shape", 2310537182,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Shape_Idx_Argument'Address,
         Shape_Argument'Address], System.Null_Address);
   end Area_Set_Shape;

   Area_Set_Shape_Transform_Bind : Runtime.Method_Cache;

   procedure Area_Set_Shape_Transform
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape_Idx : Integer;
      Transform : Godot.Transform3D) is
      Area_Argument : aliased constant Godot.RID := Area;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Area_Set_Shape_Transform_Bind, "PhysicsServer3D", "area_set_shape_transform", 675327471,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Shape_Idx_Argument'Address,
         Transform_Argument'Address], System.Null_Address);
   end Area_Set_Shape_Transform;

   Area_Set_Shape_Disabled_Bind : Runtime.Method_Cache;

   procedure Area_Set_Shape_Disabled
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape_Idx : Integer;
      Disabled  : Boolean) is
      Area_Argument : aliased constant Godot.RID := Area;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Area_Set_Shape_Disabled_Bind, "PhysicsServer3D", "area_set_shape_disabled", 2658558584,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Shape_Idx_Argument'Address,
         Disabled_Argument'Address], System.Null_Address);
   end Area_Set_Shape_Disabled;

   Area_Get_Shape_Count_Bind : Runtime.Method_Cache;

   function Area_Get_Shape_Count (Self : Godot.PhysicsServer3D.PhysicsServer3D; Area : Godot.RID) return Integer is
      Area_Argument : aliased constant Godot.RID := Area;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Area_Get_Shape_Count_Bind, "PhysicsServer3D", "area_get_shape_count", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address], Result'Address);
      return Integer (Result);
   end Area_Get_Shape_Count;

   Area_Get_Shape_Bind : Runtime.Method_Cache;

   function Area_Get_Shape
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape_Idx : Integer) return Godot.RID is
      Area_Argument : aliased constant Godot.RID := Area;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Area_Get_Shape_Bind, "PhysicsServer3D", "area_get_shape", 1066463050,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Shape_Idx_Argument'Address], Result'Address);
      return Result;
   end Area_Get_Shape;

   Area_Get_Shape_Transform_Bind : Runtime.Method_Cache;

   function Area_Get_Shape_Transform
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape_Idx : Integer) return Godot.Transform3D is
      Area_Argument : aliased constant Godot.RID := Area;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Area_Get_Shape_Transform_Bind, "PhysicsServer3D", "area_get_shape_transform", 1050775521,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Shape_Idx_Argument'Address], Result'Address);
      return Result;
   end Area_Get_Shape_Transform;

   Area_Remove_Shape_Bind : Runtime.Method_Cache;

   procedure Area_Remove_Shape
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape_Idx : Integer) is
      Area_Argument : aliased constant Godot.RID := Area;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
   begin
      Runtime.Call (Area_Remove_Shape_Bind, "PhysicsServer3D", "area_remove_shape", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Shape_Idx_Argument'Address],
         System.Null_Address);
   end Area_Remove_Shape;

   Area_Clear_Shapes_Bind : Runtime.Method_Cache;

   procedure Area_Clear_Shapes (Self : Godot.PhysicsServer3D.PhysicsServer3D; Area : Godot.RID) is
      Area_Argument : aliased constant Godot.RID := Area;
   begin
      Runtime.Call (Area_Clear_Shapes_Bind, "PhysicsServer3D", "area_clear_shapes", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address], System.Null_Address);
   end Area_Clear_Shapes;

   Area_Set_Collision_Layer_Bind : Runtime.Method_Cache;

   procedure Area_Set_Collision_Layer
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Area  : Godot.RID;
      Layer : Interfaces.Unsigned_32) is
      Area_Argument : aliased constant Godot.RID := Area;
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Area_Set_Collision_Layer_Bind, "PhysicsServer3D", "area_set_collision_layer", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Layer_Argument'Address], System.Null_Address);
   end Area_Set_Collision_Layer;

   Area_Get_Collision_Layer_Bind : Runtime.Method_Cache;

   function Area_Get_Collision_Layer
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID) return Interfaces.Unsigned_32 is
      Area_Argument : aliased constant Godot.RID := Area;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Area_Get_Collision_Layer_Bind, "PhysicsServer3D", "area_get_collision_layer", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Area_Get_Collision_Layer;

   Area_Set_Collision_Mask_Bind : Runtime.Method_Cache;

   procedure Area_Set_Collision_Mask
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID;
      Mask : Interfaces.Unsigned_32) is
      Area_Argument : aliased constant Godot.RID := Area;
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Area_Set_Collision_Mask_Bind, "PhysicsServer3D", "area_set_collision_mask", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Mask_Argument'Address], System.Null_Address);
   end Area_Set_Collision_Mask;

   Area_Get_Collision_Mask_Bind : Runtime.Method_Cache;

   function Area_Get_Collision_Mask
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID) return Interfaces.Unsigned_32 is
      Area_Argument : aliased constant Godot.RID := Area;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Area_Get_Collision_Mask_Bind, "PhysicsServer3D", "area_get_collision_mask", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Area_Get_Collision_Mask;

   Area_Set_Param_Bind : Runtime.Method_Cache;

   procedure Area_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Area  : Godot.RID;
      Param : Godot.PhysicsServer3D.AreaParameter;
      Value : Godot.Variant) is
      Area_Argument : aliased constant Godot.RID := Area;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.AreaParameter'Enum_Rep (Param);
   begin
      Runtime.Call (Area_Set_Param_Bind, "PhysicsServer3D", "area_set_param", 2980114638,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Param_Argument'Address,
         Value.Value.Native'Address], System.Null_Address);
   end Area_Set_Param;

   Area_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Area_Set_Transform
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Transform : Godot.Transform3D) is
      Area_Argument : aliased constant Godot.RID := Area;
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Area_Set_Transform_Bind, "PhysicsServer3D", "area_set_transform", 3935195649,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Transform_Argument'Address],
         System.Null_Address);
   end Area_Set_Transform;

   Area_Get_Param_Bind : Runtime.Method_Cache;

   function Area_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Area  : Godot.RID;
      Param : Godot.PhysicsServer3D.AreaParameter) return Godot.Variant is
      Area_Argument : aliased constant Godot.RID := Area;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.AreaParameter'Enum_Rep (Param);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Area_Get_Param_Bind, "PhysicsServer3D", "area_get_param", 890056067,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Param_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Area_Get_Param;

   Area_Get_Transform_Bind : Runtime.Method_Cache;

   function Area_Get_Transform
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID) return Godot.Transform3D is
      Area_Argument : aliased constant Godot.RID := Area;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Area_Get_Transform_Bind, "PhysicsServer3D", "area_get_transform", 1128465797,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address], Result'Address);
      return Result;
   end Area_Get_Transform;

   Area_Attach_Object_Instance_Id_Bind : Runtime.Method_Cache;

   procedure Area_Attach_Object_Instance_Id
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID;
      Id   : Interfaces.Unsigned_64) is
      Area_Argument : aliased constant Godot.RID := Area;
      Id_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Id);
   begin
      Runtime.Call (Area_Attach_Object_Instance_Id_Bind, "PhysicsServer3D", "area_attach_object_instance_id",
         3411492887, Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Id_Argument'Address],
         System.Null_Address);
   end Area_Attach_Object_Instance_Id;

   Area_Get_Object_Instance_Id_Bind : Runtime.Method_Cache;

   function Area_Get_Object_Instance_Id
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID) return Interfaces.Unsigned_64 is
      Area_Argument : aliased constant Godot.RID := Area;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Area_Get_Object_Instance_Id_Bind, "PhysicsServer3D", "area_get_object_instance_id", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Area_Get_Object_Instance_Id;

   Area_Set_Monitor_Callback_Bind : Runtime.Method_Cache;

   procedure Area_Set_Monitor_Callback
     (Self     : Godot.PhysicsServer3D.PhysicsServer3D;
      Area     : Godot.RID;
      Callback : Godot.Callable) is
      Area_Argument : aliased constant Godot.RID := Area;
   begin
      Runtime.Call (Area_Set_Monitor_Callback_Bind, "PhysicsServer3D", "area_set_monitor_callback", 3379118538,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Callback.Value.Native'Address],
         System.Null_Address);
   end Area_Set_Monitor_Callback;

   Area_Set_Area_Monitor_Callback_Bind : Runtime.Method_Cache;

   procedure Area_Set_Area_Monitor_Callback
     (Self     : Godot.PhysicsServer3D.PhysicsServer3D;
      Area     : Godot.RID;
      Callback : Godot.Callable) is
      Area_Argument : aliased constant Godot.RID := Area;
   begin
      Runtime.Call (Area_Set_Area_Monitor_Callback_Bind, "PhysicsServer3D", "area_set_area_monitor_callback",
         3379118538, Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Callback.Value.Native'Address],
         System.Null_Address);
   end Area_Set_Area_Monitor_Callback;

   Area_Set_Monitorable_Bind : Runtime.Method_Cache;

   procedure Area_Set_Monitorable
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Area        : Godot.RID;
      Monitorable : Boolean) is
      Area_Argument : aliased constant Godot.RID := Area;
      Monitorable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Monitorable);
   begin
      Runtime.Call (Area_Set_Monitorable_Bind, "PhysicsServer3D", "area_set_monitorable", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Monitorable_Argument'Address],
         System.Null_Address);
   end Area_Set_Monitorable;

   Area_Set_Ray_Pickable_Bind : Runtime.Method_Cache;

   procedure Area_Set_Ray_Pickable
     (Self   : Godot.PhysicsServer3D.PhysicsServer3D;
      Area   : Godot.RID;
      Enable : Boolean) is
      Area_Argument : aliased constant Godot.RID := Area;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Area_Set_Ray_Pickable_Bind, "PhysicsServer3D", "area_set_ray_pickable", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address, Enable_Argument'Address], System.Null_Address);
   end Area_Set_Ray_Pickable;

   Body_Create_Bind : Runtime.Method_Cache;

   function Body_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Body_Create_Bind, "PhysicsServer3D", "body_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Body_Create;

   Body_Set_Space_Bind : Runtime.Method_Cache;

   procedure Body_Set_Space
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Space      : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Space_Argument : aliased constant Godot.RID := Space;
   begin
      Runtime.Call (Body_Set_Space_Bind, "PhysicsServer3D", "body_set_space", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Space_Argument'Address],
         System.Null_Address);
   end Body_Set_Space;

   Body_Get_Space_Bind : Runtime.Method_Cache;

   function Body_Get_Space (Self : Godot.PhysicsServer3D.PhysicsServer3D; Body_Value : Godot.RID) return Godot.RID is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Body_Get_Space_Bind, "PhysicsServer3D", "body_get_space", 3814569979,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Result;
   end Body_Get_Space;

   Body_Set_Mode_Bind : Runtime.Method_Cache;

   procedure Body_Set_Mode
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Mode       : Godot.PhysicsServer3D.BodyMode) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.BodyMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Body_Set_Mode_Bind, "PhysicsServer3D", "body_set_mode", 606803466,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Mode_Argument'Address],
         System.Null_Address);
   end Body_Set_Mode;

   Body_Get_Mode_Bind : Runtime.Method_Cache;

   function Body_Get_Mode
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.PhysicsServer3D.BodyMode is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Body_Get_Mode_Bind, "PhysicsServer3D", "body_get_mode", 2488819728,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Godot.PhysicsServer3D.BodyMode'Enum_Val (Result);
   end Body_Get_Mode;

   Body_Set_Collision_Layer_Bind : Runtime.Method_Cache;

   procedure Body_Set_Collision_Layer
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Layer      : Interfaces.Unsigned_32) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Body_Set_Collision_Layer_Bind, "PhysicsServer3D", "body_set_collision_layer", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Layer_Argument'Address],
         System.Null_Address);
   end Body_Set_Collision_Layer;

   Body_Get_Collision_Layer_Bind : Runtime.Method_Cache;

   function Body_Get_Collision_Layer
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32 is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Body_Get_Collision_Layer_Bind, "PhysicsServer3D", "body_get_collision_layer", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Body_Get_Collision_Layer;

   Body_Set_Collision_Mask_Bind : Runtime.Method_Cache;

   procedure Body_Set_Collision_Mask
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Mask       : Interfaces.Unsigned_32) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Body_Set_Collision_Mask_Bind, "PhysicsServer3D", "body_set_collision_mask", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Mask_Argument'Address],
         System.Null_Address);
   end Body_Set_Collision_Mask;

   Body_Get_Collision_Mask_Bind : Runtime.Method_Cache;

   function Body_Get_Collision_Mask
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32 is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Body_Get_Collision_Mask_Bind, "PhysicsServer3D", "body_get_collision_mask", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Body_Get_Collision_Mask;

   Body_Set_Collision_Priority_Bind : Runtime.Method_Cache;

   procedure Body_Set_Collision_Priority
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Priority   : Float) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Priority_Argument : aliased constant Long_Float := Long_Float (Priority);
   begin
      Runtime.Call (Body_Set_Collision_Priority_Bind, "PhysicsServer3D", "body_set_collision_priority", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Priority_Argument'Address],
         System.Null_Address);
   end Body_Set_Collision_Priority;

   Body_Get_Collision_Priority_Bind : Runtime.Method_Cache;

   function Body_Get_Collision_Priority
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Body_Get_Collision_Priority_Bind, "PhysicsServer3D", "body_get_collision_priority", 866169185,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Float (Result);
   end Body_Get_Collision_Priority;

   Body_Add_Shape_Bind : Runtime.Method_Cache;

   procedure Body_Add_Shape
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape      : Godot.RID;
      Transform  : Godot.Transform3D := Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)), (0.0,
        0.0, 0.0));
      Disabled   : Boolean := False) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Shape_Argument : aliased constant Godot.RID := Shape;
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Body_Add_Shape_Bind, "PhysicsServer3D", "body_add_shape", 3711419014,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Shape_Argument'Address,
         Transform_Argument'Address, Disabled_Argument'Address], System.Null_Address);
   end Body_Add_Shape;

   Body_Set_Shape_Bind : Runtime.Method_Cache;

   procedure Body_Set_Shape
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Shape      : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Shape_Argument : aliased constant Godot.RID := Shape;
   begin
      Runtime.Call (Body_Set_Shape_Bind, "PhysicsServer3D", "body_set_shape", 2310537182,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Shape_Idx_Argument'Address,
         Shape_Argument'Address], System.Null_Address);
   end Body_Set_Shape;

   Body_Set_Shape_Transform_Bind : Runtime.Method_Cache;

   procedure Body_Set_Shape_Transform
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Transform  : Godot.Transform3D) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Body_Set_Shape_Transform_Bind, "PhysicsServer3D", "body_set_shape_transform", 675327471,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Shape_Idx_Argument'Address,
         Transform_Argument'Address], System.Null_Address);
   end Body_Set_Shape_Transform;

   Body_Set_Shape_Disabled_Bind : Runtime.Method_Cache;

   procedure Body_Set_Shape_Disabled
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Disabled   : Boolean) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Body_Set_Shape_Disabled_Bind, "PhysicsServer3D", "body_set_shape_disabled", 2658558584,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Shape_Idx_Argument'Address,
         Disabled_Argument'Address], System.Null_Address);
   end Body_Set_Shape_Disabled;

   Body_Get_Shape_Count_Bind : Runtime.Method_Cache;

   function Body_Get_Shape_Count
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Integer is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Body_Get_Shape_Count_Bind, "PhysicsServer3D", "body_get_shape_count", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Integer (Result);
   end Body_Get_Shape_Count;

   Body_Get_Shape_Bind : Runtime.Method_Cache;

   function Body_Get_Shape
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer) return Godot.RID is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Body_Get_Shape_Bind, "PhysicsServer3D", "body_get_shape", 1066463050,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Shape_Idx_Argument'Address],
         Result'Address);
      return Result;
   end Body_Get_Shape;

   Body_Get_Shape_Transform_Bind : Runtime.Method_Cache;

   function Body_Get_Shape_Transform
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer) return Godot.Transform3D is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Body_Get_Shape_Transform_Bind, "PhysicsServer3D", "body_get_shape_transform", 1050775521,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Shape_Idx_Argument'Address],
         Result'Address);
      return Result;
   end Body_Get_Shape_Transform;

   Body_Remove_Shape_Bind : Runtime.Method_Cache;

   procedure Body_Remove_Shape
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
   begin
      Runtime.Call (Body_Remove_Shape_Bind, "PhysicsServer3D", "body_remove_shape", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Shape_Idx_Argument'Address],
         System.Null_Address);
   end Body_Remove_Shape;

   Body_Clear_Shapes_Bind : Runtime.Method_Cache;

   procedure Body_Clear_Shapes (Self : Godot.PhysicsServer3D.PhysicsServer3D; Body_Value : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
   begin
      Runtime.Call (Body_Clear_Shapes_Bind, "PhysicsServer3D", "body_clear_shapes", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], System.Null_Address);
   end Body_Clear_Shapes;

   Body_Attach_Object_Instance_Id_Bind : Runtime.Method_Cache;

   procedure Body_Attach_Object_Instance_Id
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Id         : Interfaces.Unsigned_64) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Id_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Id);
   begin
      Runtime.Call (Body_Attach_Object_Instance_Id_Bind, "PhysicsServer3D", "body_attach_object_instance_id",
         3411492887, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Id_Argument'Address],
         System.Null_Address);
   end Body_Attach_Object_Instance_Id;

   Body_Get_Object_Instance_Id_Bind : Runtime.Method_Cache;

   function Body_Get_Object_Instance_Id
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_64 is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Body_Get_Object_Instance_Id_Bind, "PhysicsServer3D", "body_get_object_instance_id", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Body_Get_Object_Instance_Id;

   Body_Set_Enable_Continuous_Collision_Detection_Bind : Runtime.Method_Cache;

   procedure Body_Set_Enable_Continuous_Collision_Detection
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Enable     : Boolean) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Body_Set_Enable_Continuous_Collision_Detection_Bind, "PhysicsServer3D",
         "body_set_enable_continuous_collision_detection", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Body_Value_Argument'Address, Enable_Argument'Address], System.Null_Address);
   end Body_Set_Enable_Continuous_Collision_Detection;

   Body_Is_Continuous_Collision_Detection_Enabled_Bind : Runtime.Method_Cache;

   function Body_Is_Continuous_Collision_Detection_Enabled
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Boolean is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Body_Is_Continuous_Collision_Detection_Enabled_Bind, "PhysicsServer3D",
         "body_is_continuous_collision_detection_enabled", 4155700596, Runtime.Not_Null (Godot.Handle (Self)),
         [Body_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Body_Is_Continuous_Collision_Detection_Enabled;

   Body_Set_Param_Bind : Runtime.Method_Cache;

   procedure Body_Set_Param
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Param      : Godot.PhysicsServer3D.BodyParameter;
      Value      : Godot.Variant) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.BodyParameter'Enum_Rep (Param);
   begin
      Runtime.Call (Body_Set_Param_Bind, "PhysicsServer3D", "body_set_param", 910941953,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Param_Argument'Address,
         Value.Value.Native'Address], System.Null_Address);
   end Body_Set_Param;

   Body_Get_Param_Bind : Runtime.Method_Cache;

   function Body_Get_Param
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Param      : Godot.PhysicsServer3D.BodyParameter) return Godot.Variant is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.BodyParameter'Enum_Rep (Param);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Body_Get_Param_Bind, "PhysicsServer3D", "body_get_param", 3385027841,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Param_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Body_Get_Param;

   Body_Reset_Mass_Properties_Bind : Runtime.Method_Cache;

   procedure Body_Reset_Mass_Properties (Self : Godot.PhysicsServer3D.PhysicsServer3D; Body_Value : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
   begin
      Runtime.Call (Body_Reset_Mass_Properties_Bind, "PhysicsServer3D", "body_reset_mass_properties", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], System.Null_Address);
   end Body_Reset_Mass_Properties;

   Body_Set_State_Bind : Runtime.Method_Cache;

   procedure Body_Set_State
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      State      : Godot.PhysicsServer3D.BodyState;
      Value      : Godot.Variant) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      State_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.BodyState'Enum_Rep (State);
   begin
      Runtime.Call (Body_Set_State_Bind, "PhysicsServer3D", "body_set_state", 599977762,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, State_Argument'Address,
         Value.Value.Native'Address], System.Null_Address);
   end Body_Set_State;

   Body_Get_State_Bind : Runtime.Method_Cache;

   function Body_Get_State
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      State      : Godot.PhysicsServer3D.BodyState) return Godot.Variant is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      State_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.BodyState'Enum_Rep (State);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Body_Get_State_Bind, "PhysicsServer3D", "body_get_state", 1850449534,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, State_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Body_Get_State;

   Body_Apply_Central_Impulse_Bind : Runtime.Method_Cache;

   procedure Body_Apply_Central_Impulse
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector3) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Impulse_Argument : aliased constant Godot.Vector3 := Impulse;
   begin
      Runtime.Call (Body_Apply_Central_Impulse_Bind, "PhysicsServer3D", "body_apply_central_impulse", 3227306858,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Impulse_Argument'Address],
         System.Null_Address);
   end Body_Apply_Central_Impulse;

   Body_Apply_Impulse_Bind : Runtime.Method_Cache;

   procedure Body_Apply_Impulse
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector3;
      Position   : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0)) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Impulse_Argument : aliased constant Godot.Vector3 := Impulse;
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Body_Apply_Impulse_Bind, "PhysicsServer3D", "body_apply_impulse", 390416203,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Impulse_Argument'Address,
         Position_Argument'Address], System.Null_Address);
   end Body_Apply_Impulse;

   Body_Apply_Torque_Impulse_Bind : Runtime.Method_Cache;

   procedure Body_Apply_Torque_Impulse
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector3) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Impulse_Argument : aliased constant Godot.Vector3 := Impulse;
   begin
      Runtime.Call (Body_Apply_Torque_Impulse_Bind, "PhysicsServer3D", "body_apply_torque_impulse", 3227306858,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Impulse_Argument'Address],
         System.Null_Address);
   end Body_Apply_Torque_Impulse;

   Body_Apply_Central_Force_Bind : Runtime.Method_Cache;

   procedure Body_Apply_Central_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Force_Argument : aliased constant Godot.Vector3 := Force;
   begin
      Runtime.Call (Body_Apply_Central_Force_Bind, "PhysicsServer3D", "body_apply_central_force", 3227306858,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Force_Argument'Address],
         System.Null_Address);
   end Body_Apply_Central_Force;

   Body_Apply_Force_Bind : Runtime.Method_Cache;

   procedure Body_Apply_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3;
      Position   : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0)) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Force_Argument : aliased constant Godot.Vector3 := Force;
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Body_Apply_Force_Bind, "PhysicsServer3D", "body_apply_force", 390416203,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Force_Argument'Address,
         Position_Argument'Address], System.Null_Address);
   end Body_Apply_Force;

   Body_Apply_Torque_Bind : Runtime.Method_Cache;

   procedure Body_Apply_Torque
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Torque     : Godot.Vector3) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Torque_Argument : aliased constant Godot.Vector3 := Torque;
   begin
      Runtime.Call (Body_Apply_Torque_Bind, "PhysicsServer3D", "body_apply_torque", 3227306858,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Torque_Argument'Address],
         System.Null_Address);
   end Body_Apply_Torque;

   Body_Add_Constant_Central_Force_Bind : Runtime.Method_Cache;

   procedure Body_Add_Constant_Central_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Force_Argument : aliased constant Godot.Vector3 := Force;
   begin
      Runtime.Call (Body_Add_Constant_Central_Force_Bind, "PhysicsServer3D", "body_add_constant_central_force",
         3227306858, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Force_Argument'Address],
         System.Null_Address);
   end Body_Add_Constant_Central_Force;

   Body_Add_Constant_Force_Bind : Runtime.Method_Cache;

   procedure Body_Add_Constant_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3;
      Position   : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0)) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Force_Argument : aliased constant Godot.Vector3 := Force;
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Body_Add_Constant_Force_Bind, "PhysicsServer3D", "body_add_constant_force", 390416203,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Force_Argument'Address,
         Position_Argument'Address], System.Null_Address);
   end Body_Add_Constant_Force;

   Body_Add_Constant_Torque_Bind : Runtime.Method_Cache;

   procedure Body_Add_Constant_Torque
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Torque     : Godot.Vector3) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Torque_Argument : aliased constant Godot.Vector3 := Torque;
   begin
      Runtime.Call (Body_Add_Constant_Torque_Bind, "PhysicsServer3D", "body_add_constant_torque", 3227306858,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Torque_Argument'Address],
         System.Null_Address);
   end Body_Add_Constant_Torque;

   Body_Set_Constant_Force_Bind : Runtime.Method_Cache;

   procedure Body_Set_Constant_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Force_Argument : aliased constant Godot.Vector3 := Force;
   begin
      Runtime.Call (Body_Set_Constant_Force_Bind, "PhysicsServer3D", "body_set_constant_force", 3227306858,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Force_Argument'Address],
         System.Null_Address);
   end Body_Set_Constant_Force;

   Body_Get_Constant_Force_Bind : Runtime.Method_Cache;

   function Body_Get_Constant_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.Vector3 is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Body_Get_Constant_Force_Bind, "PhysicsServer3D", "body_get_constant_force", 531438156,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Result;
   end Body_Get_Constant_Force;

   Body_Set_Constant_Torque_Bind : Runtime.Method_Cache;

   procedure Body_Set_Constant_Torque
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Torque     : Godot.Vector3) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Torque_Argument : aliased constant Godot.Vector3 := Torque;
   begin
      Runtime.Call (Body_Set_Constant_Torque_Bind, "PhysicsServer3D", "body_set_constant_torque", 3227306858,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Torque_Argument'Address],
         System.Null_Address);
   end Body_Set_Constant_Torque;

   Body_Get_Constant_Torque_Bind : Runtime.Method_Cache;

   function Body_Get_Constant_Torque
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.Vector3 is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Body_Get_Constant_Torque_Bind, "PhysicsServer3D", "body_get_constant_torque", 531438156,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Result;
   end Body_Get_Constant_Torque;

   Body_Set_Axis_Velocity_Bind : Runtime.Method_Cache;

   procedure Body_Set_Axis_Velocity
     (Self          : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value    : Godot.RID;
      Axis_Velocity : Godot.Vector3) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Axis_Velocity_Argument : aliased constant Godot.Vector3 := Axis_Velocity;
   begin
      Runtime.Call (Body_Set_Axis_Velocity_Bind, "PhysicsServer3D", "body_set_axis_velocity", 3227306858,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Axis_Velocity_Argument'Address],
         System.Null_Address);
   end Body_Set_Axis_Velocity;

   Body_Set_Axis_Lock_Bind : Runtime.Method_Cache;

   procedure Body_Set_Axis_Lock
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Axis       : Godot.PhysicsServer3D.BodyAxis;
      Lock       : Boolean) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Axis_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.BodyAxis'Enum_Rep (Axis);
      Lock_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Lock);
   begin
      Runtime.Call (Body_Set_Axis_Lock_Bind, "PhysicsServer3D", "body_set_axis_lock", 2020836892,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Axis_Argument'Address,
         Lock_Argument'Address], System.Null_Address);
   end Body_Set_Axis_Lock;

   Body_Is_Axis_Locked_Bind : Runtime.Method_Cache;

   function Body_Is_Axis_Locked
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Axis       : Godot.PhysicsServer3D.BodyAxis) return Boolean is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Axis_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.BodyAxis'Enum_Rep (Axis);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Body_Is_Axis_Locked_Bind, "PhysicsServer3D", "body_is_axis_locked", 587853580,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Axis_Argument'Address], Result'Address);
      return Result /= 0;
   end Body_Is_Axis_Locked;

   Body_Add_Collision_Exception_Bind : Runtime.Method_Cache;

   procedure Body_Add_Collision_Exception
     (Self          : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value    : Godot.RID;
      Excepted_Body : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Excepted_Body_Argument : aliased constant Godot.RID := Excepted_Body;
   begin
      Runtime.Call (Body_Add_Collision_Exception_Bind, "PhysicsServer3D", "body_add_collision_exception", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Excepted_Body_Argument'Address],
         System.Null_Address);
   end Body_Add_Collision_Exception;

   Body_Remove_Collision_Exception_Bind : Runtime.Method_Cache;

   procedure Body_Remove_Collision_Exception
     (Self          : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value    : Godot.RID;
      Excepted_Body : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Excepted_Body_Argument : aliased constant Godot.RID := Excepted_Body;
   begin
      Runtime.Call (Body_Remove_Collision_Exception_Bind, "PhysicsServer3D", "body_remove_collision_exception",
         395945892, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address,
         Excepted_Body_Argument'Address], System.Null_Address);
   end Body_Remove_Collision_Exception;

   Body_Set_Max_Contacts_Reported_Bind : Runtime.Method_Cache;

   procedure Body_Set_Max_Contacts_Reported
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Amount     : Integer) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Body_Set_Max_Contacts_Reported_Bind, "PhysicsServer3D", "body_set_max_contacts_reported",
         3411492887, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Amount_Argument'Address],
         System.Null_Address);
   end Body_Set_Max_Contacts_Reported;

   Body_Get_Max_Contacts_Reported_Bind : Runtime.Method_Cache;

   function Body_Get_Max_Contacts_Reported
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Integer is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Body_Get_Max_Contacts_Reported_Bind, "PhysicsServer3D", "body_get_max_contacts_reported",
         2198884583, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Integer (Result);
   end Body_Get_Max_Contacts_Reported;

   Body_Set_Omit_Force_Integration_Bind : Runtime.Method_Cache;

   procedure Body_Set_Omit_Force_Integration
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Enable     : Boolean) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Body_Set_Omit_Force_Integration_Bind, "PhysicsServer3D", "body_set_omit_force_integration",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Body_Set_Omit_Force_Integration;

   Body_Is_Omitting_Force_Integration_Bind : Runtime.Method_Cache;

   function Body_Is_Omitting_Force_Integration
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Boolean is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Body_Is_Omitting_Force_Integration_Bind, "PhysicsServer3D", "body_is_omitting_force_integration",
         4155700596, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Body_Is_Omitting_Force_Integration;

   Body_Set_State_Sync_Callback_Bind : Runtime.Method_Cache;

   procedure Body_Set_State_Sync_Callback
     (Self           : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value     : Godot.RID;
      Callable_Value : Godot.Callable) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
   begin
      Runtime.Call (Body_Set_State_Sync_Callback_Bind, "PhysicsServer3D", "body_set_state_sync_callback", 3379118538,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Callable_Value.Value.Native'Address],
         System.Null_Address);
   end Body_Set_State_Sync_Callback;

   Body_Set_Force_Integration_Callback_Bind : Runtime.Method_Cache;

   procedure Body_Set_Force_Integration_Callback
     (Self           : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value     : Godot.RID;
      Callable_Value : Godot.Callable;
      Userdata       : Godot.Variant := Godot.NIL) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
   begin
      Runtime.Call (Body_Set_Force_Integration_Callback_Bind, "PhysicsServer3D",
         "body_set_force_integration_callback", 3059434249, Runtime.Not_Null (Godot.Handle (Self)),
         [Body_Value_Argument'Address, Callable_Value.Value.Native'Address, Userdata.Value.Native'Address],
         System.Null_Address);
   end Body_Set_Force_Integration_Callback;

   Body_Set_Ray_Pickable_Bind : Runtime.Method_Cache;

   procedure Body_Set_Ray_Pickable
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Enable     : Boolean) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Body_Set_Ray_Pickable_Bind, "PhysicsServer3D", "body_set_ray_pickable", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Body_Set_Ray_Pickable;

   Body_Test_Motion_Bind : Runtime.Method_Cache;

   function Body_Test_Motion
     (Self         : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value   : Godot.RID;
      Parameters   : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D'Class;
      Result_Value : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D'Class) return Boolean is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Body_Test_Motion_Bind, "PhysicsServer3D", "body_test_motion", 1944921792,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Parameters_Argument'Address,
         Result_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Body_Test_Motion;

   function Body_Test_Motion
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Parameters : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D'Class) return Boolean is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := System.Null_Address;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Body_Test_Motion_Bind, "PhysicsServer3D", "body_test_motion", 1944921792,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Parameters_Argument'Address,
         Result_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Body_Test_Motion;

   Body_Get_Direct_State_Bind : Runtime.Method_Cache;

   function Body_Get_Direct_State
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Class is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Body_Get_Direct_State_Bind, "PhysicsServer3D", "body_get_direct_state", 3029727957,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Class (Runtime.Wrap (Result,
         Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Tag, Owned => False));
   end Body_Get_Direct_State;

   Soft_Body_Create_Bind : Runtime.Method_Cache;

   function Soft_Body_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Soft_Body_Create_Bind, "PhysicsServer3D", "soft_body_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Soft_Body_Create;

   Soft_Body_Update_Rendering_Server_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Update_Rendering_Server
     (Self                     : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value               : Godot.RID;
      Rendering_Server_Handler :
          Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler'Class) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Rendering_Server_Handler_Argument : aliased constant System.Address := Godot.Handle (Rendering_Server_Handler);
   begin
      Runtime.Call (Soft_Body_Update_Rendering_Server_Bind, "PhysicsServer3D", "soft_body_update_rendering_server",
         2218179753, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address,
         Rendering_Server_Handler_Argument'Address], System.Null_Address);
   end Soft_Body_Update_Rendering_Server;

   Soft_Body_Set_Space_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Set_Space
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Space      : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Space_Argument : aliased constant Godot.RID := Space;
   begin
      Runtime.Call (Soft_Body_Set_Space_Bind, "PhysicsServer3D", "soft_body_set_space", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Space_Argument'Address],
         System.Null_Address);
   end Soft_Body_Set_Space;

   Soft_Body_Get_Space_Bind : Runtime.Method_Cache;

   function Soft_Body_Get_Space
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.RID is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Soft_Body_Get_Space_Bind, "PhysicsServer3D", "soft_body_get_space", 3814569979,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Result;
   end Soft_Body_Get_Space;

   Soft_Body_Set_Mesh_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Set_Mesh
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Mesh       : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Mesh_Argument : aliased constant Godot.RID := Mesh;
   begin
      Runtime.Call (Soft_Body_Set_Mesh_Bind, "PhysicsServer3D", "soft_body_set_mesh", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Mesh_Argument'Address],
         System.Null_Address);
   end Soft_Body_Set_Mesh;

   Soft_Body_Get_Bounds_Bind : Runtime.Method_Cache;

   function Soft_Body_Get_Bounds
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.AABB is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Soft_Body_Get_Bounds_Bind, "PhysicsServer3D", "soft_body_get_bounds", 974181306,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Result;
   end Soft_Body_Get_Bounds;

   Soft_Body_Set_Collision_Layer_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Set_Collision_Layer
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Layer      : Interfaces.Unsigned_32) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Soft_Body_Set_Collision_Layer_Bind, "PhysicsServer3D", "soft_body_set_collision_layer",
         3411492887, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Layer_Argument'Address],
         System.Null_Address);
   end Soft_Body_Set_Collision_Layer;

   Soft_Body_Get_Collision_Layer_Bind : Runtime.Method_Cache;

   function Soft_Body_Get_Collision_Layer
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32 is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Soft_Body_Get_Collision_Layer_Bind, "PhysicsServer3D", "soft_body_get_collision_layer",
         2198884583, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Soft_Body_Get_Collision_Layer;

   Soft_Body_Set_Collision_Mask_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Set_Collision_Mask
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Mask       : Interfaces.Unsigned_32) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Soft_Body_Set_Collision_Mask_Bind, "PhysicsServer3D", "soft_body_set_collision_mask", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Mask_Argument'Address],
         System.Null_Address);
   end Soft_Body_Set_Collision_Mask;

   Soft_Body_Get_Collision_Mask_Bind : Runtime.Method_Cache;

   function Soft_Body_Get_Collision_Mask
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32 is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Soft_Body_Get_Collision_Mask_Bind, "PhysicsServer3D", "soft_body_get_collision_mask", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Soft_Body_Get_Collision_Mask;

   Soft_Body_Add_Collision_Exception_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Add_Collision_Exception
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Body_B     : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Body_B_Argument : aliased constant Godot.RID := Body_B;
   begin
      Runtime.Call (Soft_Body_Add_Collision_Exception_Bind, "PhysicsServer3D", "soft_body_add_collision_exception",
         395945892, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Body_B_Argument'Address],
         System.Null_Address);
   end Soft_Body_Add_Collision_Exception;

   Soft_Body_Remove_Collision_Exception_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Remove_Collision_Exception
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Body_B     : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Body_B_Argument : aliased constant Godot.RID := Body_B;
   begin
      Runtime.Call (Soft_Body_Remove_Collision_Exception_Bind, "PhysicsServer3D",
         "soft_body_remove_collision_exception", 395945892, Runtime.Not_Null (Godot.Handle (Self)),
         [Body_Value_Argument'Address, Body_B_Argument'Address], System.Null_Address);
   end Soft_Body_Remove_Collision_Exception;

   Soft_Body_Set_State_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Set_State
     (Self          : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value    : Godot.RID;
      State         : Godot.PhysicsServer3D.BodyState;
      Variant_Value : Godot.Variant) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      State_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.BodyState'Enum_Rep (State);
   begin
      Runtime.Call (Soft_Body_Set_State_Bind, "PhysicsServer3D", "soft_body_set_state", 599977762,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, State_Argument'Address,
         Variant_Value.Value.Native'Address], System.Null_Address);
   end Soft_Body_Set_State;

   Soft_Body_Get_State_Bind : Runtime.Method_Cache;

   function Soft_Body_Get_State
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      State      : Godot.PhysicsServer3D.BodyState) return Godot.Variant is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      State_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.BodyState'Enum_Rep (State);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Soft_Body_Get_State_Bind, "PhysicsServer3D", "soft_body_get_state", 1850449534,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, State_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Soft_Body_Get_State;

   Soft_Body_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Set_Transform
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Transform  : Godot.Transform3D) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Soft_Body_Set_Transform_Bind, "PhysicsServer3D", "soft_body_set_transform", 3935195649,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Transform_Argument'Address],
         System.Null_Address);
   end Soft_Body_Set_Transform;

   Soft_Body_Set_Ray_Pickable_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Set_Ray_Pickable
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Enable     : Boolean) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Soft_Body_Set_Ray_Pickable_Bind, "PhysicsServer3D", "soft_body_set_ray_pickable", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Soft_Body_Set_Ray_Pickable;

   Soft_Body_Set_Simulation_Precision_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Set_Simulation_Precision
     (Self                 : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value           : Godot.RID;
      Simulation_Precision : Integer) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Simulation_Precision_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Simulation_Precision);
   begin
      Runtime.Call (Soft_Body_Set_Simulation_Precision_Bind, "PhysicsServer3D", "soft_body_set_simulation_precision",
         3411492887, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address,
         Simulation_Precision_Argument'Address], System.Null_Address);
   end Soft_Body_Set_Simulation_Precision;

   Soft_Body_Get_Simulation_Precision_Bind : Runtime.Method_Cache;

   function Soft_Body_Get_Simulation_Precision
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Integer is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Soft_Body_Get_Simulation_Precision_Bind, "PhysicsServer3D", "soft_body_get_simulation_precision",
         2198884583, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Integer (Result);
   end Soft_Body_Get_Simulation_Precision;

   Soft_Body_Set_Total_Mass_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Set_Total_Mass
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Total_Mass : Float) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Total_Mass_Argument : aliased constant Long_Float := Long_Float (Total_Mass);
   begin
      Runtime.Call (Soft_Body_Set_Total_Mass_Bind, "PhysicsServer3D", "soft_body_set_total_mass", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Total_Mass_Argument'Address],
         System.Null_Address);
   end Soft_Body_Set_Total_Mass;

   Soft_Body_Get_Total_Mass_Bind : Runtime.Method_Cache;

   function Soft_Body_Get_Total_Mass
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Soft_Body_Get_Total_Mass_Bind, "PhysicsServer3D", "soft_body_get_total_mass", 866169185,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Float (Result);
   end Soft_Body_Get_Total_Mass;

   Soft_Body_Set_Linear_Stiffness_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Set_Linear_Stiffness
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Stiffness  : Float) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Stiffness_Argument : aliased constant Long_Float := Long_Float (Stiffness);
   begin
      Runtime.Call (Soft_Body_Set_Linear_Stiffness_Bind, "PhysicsServer3D", "soft_body_set_linear_stiffness",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address,
         Stiffness_Argument'Address], System.Null_Address);
   end Soft_Body_Set_Linear_Stiffness;

   Soft_Body_Get_Linear_Stiffness_Bind : Runtime.Method_Cache;

   function Soft_Body_Get_Linear_Stiffness
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Soft_Body_Get_Linear_Stiffness_Bind, "PhysicsServer3D", "soft_body_get_linear_stiffness",
         866169185, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Float (Result);
   end Soft_Body_Get_Linear_Stiffness;

   Soft_Body_Set_Shrinking_Factor_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Set_Shrinking_Factor
     (Self             : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value       : Godot.RID;
      Shrinking_Factor : Float) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Shrinking_Factor_Argument : aliased constant Long_Float := Long_Float (Shrinking_Factor);
   begin
      Runtime.Call (Soft_Body_Set_Shrinking_Factor_Bind, "PhysicsServer3D", "soft_body_set_shrinking_factor",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address,
         Shrinking_Factor_Argument'Address], System.Null_Address);
   end Soft_Body_Set_Shrinking_Factor;

   Soft_Body_Get_Shrinking_Factor_Bind : Runtime.Method_Cache;

   function Soft_Body_Get_Shrinking_Factor
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Soft_Body_Get_Shrinking_Factor_Bind, "PhysicsServer3D", "soft_body_get_shrinking_factor",
         866169185, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Float (Result);
   end Soft_Body_Get_Shrinking_Factor;

   Soft_Body_Set_Pressure_Coefficient_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Set_Pressure_Coefficient
     (Self                 : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value           : Godot.RID;
      Pressure_Coefficient : Float) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Pressure_Coefficient_Argument : aliased constant Long_Float := Long_Float (Pressure_Coefficient);
   begin
      Runtime.Call (Soft_Body_Set_Pressure_Coefficient_Bind, "PhysicsServer3D", "soft_body_set_pressure_coefficient",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address,
         Pressure_Coefficient_Argument'Address], System.Null_Address);
   end Soft_Body_Set_Pressure_Coefficient;

   Soft_Body_Get_Pressure_Coefficient_Bind : Runtime.Method_Cache;

   function Soft_Body_Get_Pressure_Coefficient
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Soft_Body_Get_Pressure_Coefficient_Bind, "PhysicsServer3D", "soft_body_get_pressure_coefficient",
         866169185, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Float (Result);
   end Soft_Body_Get_Pressure_Coefficient;

   Soft_Body_Set_Damping_Coefficient_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Set_Damping_Coefficient
     (Self                : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value          : Godot.RID;
      Damping_Coefficient : Float) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Damping_Coefficient_Argument : aliased constant Long_Float := Long_Float (Damping_Coefficient);
   begin
      Runtime.Call (Soft_Body_Set_Damping_Coefficient_Bind, "PhysicsServer3D", "soft_body_set_damping_coefficient",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address,
         Damping_Coefficient_Argument'Address], System.Null_Address);
   end Soft_Body_Set_Damping_Coefficient;

   Soft_Body_Get_Damping_Coefficient_Bind : Runtime.Method_Cache;

   function Soft_Body_Get_Damping_Coefficient
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Soft_Body_Get_Damping_Coefficient_Bind, "PhysicsServer3D", "soft_body_get_damping_coefficient",
         866169185, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Float (Result);
   end Soft_Body_Get_Damping_Coefficient;

   Soft_Body_Set_Drag_Coefficient_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Set_Drag_Coefficient
     (Self             : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value       : Godot.RID;
      Drag_Coefficient : Float) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Drag_Coefficient_Argument : aliased constant Long_Float := Long_Float (Drag_Coefficient);
   begin
      Runtime.Call (Soft_Body_Set_Drag_Coefficient_Bind, "PhysicsServer3D", "soft_body_set_drag_coefficient",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address,
         Drag_Coefficient_Argument'Address], System.Null_Address);
   end Soft_Body_Set_Drag_Coefficient;

   Soft_Body_Get_Drag_Coefficient_Bind : Runtime.Method_Cache;

   function Soft_Body_Get_Drag_Coefficient
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Soft_Body_Get_Drag_Coefficient_Bind, "PhysicsServer3D", "soft_body_get_drag_coefficient",
         866169185, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Float (Result);
   end Soft_Body_Get_Drag_Coefficient;

   Soft_Body_Move_Point_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Move_Point
     (Self            : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value      : Godot.RID;
      Point_Index     : Integer;
      Global_Position : Godot.Vector3) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Point_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point_Index);
      Global_Position_Argument : aliased constant Godot.Vector3 := Global_Position;
   begin
      Runtime.Call (Soft_Body_Move_Point_Bind, "PhysicsServer3D", "soft_body_move_point", 831953689,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Point_Index_Argument'Address,
         Global_Position_Argument'Address], System.Null_Address);
   end Soft_Body_Move_Point;

   Soft_Body_Get_Point_Global_Position_Bind : Runtime.Method_Cache;

   function Soft_Body_Get_Point_Global_Position
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value  : Godot.RID;
      Point_Index : Integer) return Godot.Vector3 is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Point_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point_Index);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Soft_Body_Get_Point_Global_Position_Bind, "PhysicsServer3D",
         "soft_body_get_point_global_position", 3440143363, Runtime.Not_Null (Godot.Handle (Self)),
         [Body_Value_Argument'Address, Point_Index_Argument'Address], Result'Address);
      return Result;
   end Soft_Body_Get_Point_Global_Position;

   Soft_Body_Remove_All_Pinned_Points_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Remove_All_Pinned_Points
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
   begin
      Runtime.Call (Soft_Body_Remove_All_Pinned_Points_Bind, "PhysicsServer3D", "soft_body_remove_all_pinned_points",
         2722037293, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], System.Null_Address);
   end Soft_Body_Remove_All_Pinned_Points;

   Soft_Body_Pin_Point_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Pin_Point
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value  : Godot.RID;
      Point_Index : Integer;
      Pin         : Boolean) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Point_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point_Index);
      Pin_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pin);
   begin
      Runtime.Call (Soft_Body_Pin_Point_Bind, "PhysicsServer3D", "soft_body_pin_point", 2658558584,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Point_Index_Argument'Address,
         Pin_Argument'Address], System.Null_Address);
   end Soft_Body_Pin_Point;

   Soft_Body_Is_Point_Pinned_Bind : Runtime.Method_Cache;

   function Soft_Body_Is_Point_Pinned
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value  : Godot.RID;
      Point_Index : Integer) return Boolean is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Point_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point_Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Soft_Body_Is_Point_Pinned_Bind, "PhysicsServer3D", "soft_body_is_point_pinned", 3120086654,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Point_Index_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Soft_Body_Is_Point_Pinned;

   Soft_Body_Apply_Point_Impulse_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Apply_Point_Impulse
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value  : Godot.RID;
      Point_Index : Integer;
      Impulse     : Godot.Vector3) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Point_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point_Index);
      Impulse_Argument : aliased constant Godot.Vector3 := Impulse;
   begin
      Runtime.Call (Soft_Body_Apply_Point_Impulse_Bind, "PhysicsServer3D", "soft_body_apply_point_impulse", 831953689,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Point_Index_Argument'Address,
         Impulse_Argument'Address], System.Null_Address);
   end Soft_Body_Apply_Point_Impulse;

   Soft_Body_Apply_Point_Force_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Apply_Point_Force
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value  : Godot.RID;
      Point_Index : Integer;
      Force       : Godot.Vector3) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Point_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point_Index);
      Force_Argument : aliased constant Godot.Vector3 := Force;
   begin
      Runtime.Call (Soft_Body_Apply_Point_Force_Bind, "PhysicsServer3D", "soft_body_apply_point_force", 831953689,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Point_Index_Argument'Address,
         Force_Argument'Address], System.Null_Address);
   end Soft_Body_Apply_Point_Force;

   Soft_Body_Apply_Central_Impulse_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Apply_Central_Impulse
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector3) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Impulse_Argument : aliased constant Godot.Vector3 := Impulse;
   begin
      Runtime.Call (Soft_Body_Apply_Central_Impulse_Bind, "PhysicsServer3D", "soft_body_apply_central_impulse",
         3227306858, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Impulse_Argument'Address],
         System.Null_Address);
   end Soft_Body_Apply_Central_Impulse;

   Soft_Body_Apply_Central_Force_Bind : Runtime.Method_Cache;

   procedure Soft_Body_Apply_Central_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Force_Argument : aliased constant Godot.Vector3 := Force;
   begin
      Runtime.Call (Soft_Body_Apply_Central_Force_Bind, "PhysicsServer3D", "soft_body_apply_central_force",
         3227306858, Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address, Force_Argument'Address],
         System.Null_Address);
   end Soft_Body_Apply_Central_Force;

   Joint_Create_Bind : Runtime.Method_Cache;

   function Joint_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Joint_Create_Bind, "PhysicsServer3D", "joint_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Joint_Create;

   Joint_Clear_Bind : Runtime.Method_Cache;

   procedure Joint_Clear (Self : Godot.PhysicsServer3D.PhysicsServer3D; Joint : Godot.RID) is
      Joint_Argument : aliased constant Godot.RID := Joint;
   begin
      Runtime.Call (Joint_Clear_Bind, "PhysicsServer3D", "joint_clear", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address], System.Null_Address);
   end Joint_Clear;

   Joint_Make_Pin_Bind : Runtime.Method_Cache;

   procedure Joint_Make_Pin
     (Self    : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint   : Godot.RID;
      Body_A  : Godot.RID;
      Local_A : Godot.Vector3;
      Body_B  : Godot.RID;
      Local_B : Godot.Vector3) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Body_A_Argument : aliased constant Godot.RID := Body_A;
      Local_A_Argument : aliased constant Godot.Vector3 := Local_A;
      Body_B_Argument : aliased constant Godot.RID := Body_B;
      Local_B_Argument : aliased constant Godot.Vector3 := Local_B;
   begin
      Runtime.Call (Joint_Make_Pin_Bind, "PhysicsServer3D", "joint_make_pin", 4280171926,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Body_A_Argument'Address,
         Local_A_Argument'Address, Body_B_Argument'Address, Local_B_Argument'Address], System.Null_Address);
   end Joint_Make_Pin;

   Pin_Joint_Set_Param_Bind : Runtime.Method_Cache;

   procedure Pin_Joint_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.PinJointParam;
      Value : Float) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.PinJointParam'Enum_Rep (Param);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Pin_Joint_Set_Param_Bind, "PhysicsServer3D", "pin_joint_set_param", 810685294,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Param_Argument'Address,
         Value_Argument'Address], System.Null_Address);
   end Pin_Joint_Set_Param;

   Pin_Joint_Get_Param_Bind : Runtime.Method_Cache;

   function Pin_Joint_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.PinJointParam) return Float is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.PinJointParam'Enum_Rep (Param);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Pin_Joint_Get_Param_Bind, "PhysicsServer3D", "pin_joint_get_param", 2817972347,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Param_Argument'Address], Result'Address);
      return Float (Result);
   end Pin_Joint_Get_Param;

   Pin_Joint_Set_Local_A_Bind : Runtime.Method_Cache;

   procedure Pin_Joint_Set_Local_A
     (Self    : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint   : Godot.RID;
      Local_A : Godot.Vector3) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Local_A_Argument : aliased constant Godot.Vector3 := Local_A;
   begin
      Runtime.Call (Pin_Joint_Set_Local_A_Bind, "PhysicsServer3D", "pin_joint_set_local_a", 3227306858,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Local_A_Argument'Address],
         System.Null_Address);
   end Pin_Joint_Set_Local_A;

   Pin_Joint_Get_Local_A_Bind : Runtime.Method_Cache;

   function Pin_Joint_Get_Local_A
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Godot.Vector3 is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Pin_Joint_Get_Local_A_Bind, "PhysicsServer3D", "pin_joint_get_local_a", 531438156,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address], Result'Address);
      return Result;
   end Pin_Joint_Get_Local_A;

   Pin_Joint_Set_Local_B_Bind : Runtime.Method_Cache;

   procedure Pin_Joint_Set_Local_B
     (Self    : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint   : Godot.RID;
      Local_B : Godot.Vector3) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Local_B_Argument : aliased constant Godot.Vector3 := Local_B;
   begin
      Runtime.Call (Pin_Joint_Set_Local_B_Bind, "PhysicsServer3D", "pin_joint_set_local_b", 3227306858,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Local_B_Argument'Address],
         System.Null_Address);
   end Pin_Joint_Set_Local_B;

   Pin_Joint_Get_Local_B_Bind : Runtime.Method_Cache;

   function Pin_Joint_Get_Local_B
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Godot.Vector3 is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Pin_Joint_Get_Local_B_Bind, "PhysicsServer3D", "pin_joint_get_local_b", 531438156,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address], Result'Address);
      return Result;
   end Pin_Joint_Get_Local_B;

   Joint_Make_Hinge_Bind : Runtime.Method_Cache;

   procedure Joint_Make_Hinge
     (Self    : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint   : Godot.RID;
      Body_A  : Godot.RID;
      Hinge_A : Godot.Transform3D;
      Body_B  : Godot.RID;
      Hinge_B : Godot.Transform3D) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Body_A_Argument : aliased constant Godot.RID := Body_A;
      Hinge_A_Argument : aliased constant Godot.Transform3D := Hinge_A;
      Body_B_Argument : aliased constant Godot.RID := Body_B;
      Hinge_B_Argument : aliased constant Godot.Transform3D := Hinge_B;
   begin
      Runtime.Call (Joint_Make_Hinge_Bind, "PhysicsServer3D", "joint_make_hinge", 1684107643,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Body_A_Argument'Address,
         Hinge_A_Argument'Address, Body_B_Argument'Address, Hinge_B_Argument'Address], System.Null_Address);
   end Joint_Make_Hinge;

   Hinge_Joint_Set_Param_Bind : Runtime.Method_Cache;

   procedure Hinge_Joint_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.HingeJointParam;
      Value : Float) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.HingeJointParam'Enum_Rep (Param);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Hinge_Joint_Set_Param_Bind, "PhysicsServer3D", "hinge_joint_set_param", 3165502333,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Param_Argument'Address,
         Value_Argument'Address], System.Null_Address);
   end Hinge_Joint_Set_Param;

   Hinge_Joint_Get_Param_Bind : Runtime.Method_Cache;

   function Hinge_Joint_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.HingeJointParam) return Float is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.HingeJointParam'Enum_Rep (Param);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Hinge_Joint_Get_Param_Bind, "PhysicsServer3D", "hinge_joint_get_param", 2129207581,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Param_Argument'Address], Result'Address);
      return Float (Result);
   end Hinge_Joint_Get_Param;

   Hinge_Joint_Set_Flag_Bind : Runtime.Method_Cache;

   procedure Hinge_Joint_Set_Flag
     (Self    : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint   : Godot.RID;
      Flag    : Godot.PhysicsServer3D.HingeJointFlag;
      Enabled : Boolean) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.HingeJointFlag'Enum_Rep (Flag);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Hinge_Joint_Set_Flag_Bind, "PhysicsServer3D", "hinge_joint_set_flag", 1601626188,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Flag_Argument'Address,
         Enabled_Argument'Address], System.Null_Address);
   end Hinge_Joint_Set_Flag;

   Hinge_Joint_Get_Flag_Bind : Runtime.Method_Cache;

   function Hinge_Joint_Get_Flag
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Flag  : Godot.PhysicsServer3D.HingeJointFlag) return Boolean is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer3D.HingeJointFlag'Enum_Rep (Flag);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Hinge_Joint_Get_Flag_Bind, "PhysicsServer3D", "hinge_joint_get_flag", 4165147865,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Flag_Argument'Address], Result'Address);
      return Result /= 0;
   end Hinge_Joint_Get_Flag;

   Joint_Make_Slider_Bind : Runtime.Method_Cache;

   procedure Joint_Make_Slider
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint       : Godot.RID;
      Body_A      : Godot.RID;
      Local_Ref_A : Godot.Transform3D;
      Body_B      : Godot.RID;
      Local_Ref_B : Godot.Transform3D) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Body_A_Argument : aliased constant Godot.RID := Body_A;
      Local_Ref_A_Argument : aliased constant Godot.Transform3D := Local_Ref_A;
      Body_B_Argument : aliased constant Godot.RID := Body_B;
      Local_Ref_B_Argument : aliased constant Godot.Transform3D := Local_Ref_B;
   begin
      Runtime.Call (Joint_Make_Slider_Bind, "PhysicsServer3D", "joint_make_slider", 1684107643,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Body_A_Argument'Address,
         Local_Ref_A_Argument'Address, Body_B_Argument'Address, Local_Ref_B_Argument'Address], System.Null_Address);
   end Joint_Make_Slider;

   Slider_Joint_Set_Param_Bind : Runtime.Method_Cache;

   procedure Slider_Joint_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.SliderJointParam;
      Value : Float) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Param_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PhysicsServer3D.SliderJointParam'Enum_Rep (Param);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Slider_Joint_Set_Param_Bind, "PhysicsServer3D", "slider_joint_set_param", 2264833593,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Param_Argument'Address,
         Value_Argument'Address], System.Null_Address);
   end Slider_Joint_Set_Param;

   Slider_Joint_Get_Param_Bind : Runtime.Method_Cache;

   function Slider_Joint_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.SliderJointParam) return Float is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Param_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PhysicsServer3D.SliderJointParam'Enum_Rep (Param);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Slider_Joint_Get_Param_Bind, "PhysicsServer3D", "slider_joint_get_param", 3498644957,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Param_Argument'Address], Result'Address);
      return Float (Result);
   end Slider_Joint_Get_Param;

   Joint_Make_Cone_Twist_Bind : Runtime.Method_Cache;

   procedure Joint_Make_Cone_Twist
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint       : Godot.RID;
      Body_A      : Godot.RID;
      Local_Ref_A : Godot.Transform3D;
      Body_B      : Godot.RID;
      Local_Ref_B : Godot.Transform3D) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Body_A_Argument : aliased constant Godot.RID := Body_A;
      Local_Ref_A_Argument : aliased constant Godot.Transform3D := Local_Ref_A;
      Body_B_Argument : aliased constant Godot.RID := Body_B;
      Local_Ref_B_Argument : aliased constant Godot.Transform3D := Local_Ref_B;
   begin
      Runtime.Call (Joint_Make_Cone_Twist_Bind, "PhysicsServer3D", "joint_make_cone_twist", 1684107643,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Body_A_Argument'Address,
         Local_Ref_A_Argument'Address, Body_B_Argument'Address, Local_Ref_B_Argument'Address], System.Null_Address);
   end Joint_Make_Cone_Twist;

   Cone_Twist_Joint_Set_Param_Bind : Runtime.Method_Cache;

   procedure Cone_Twist_Joint_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.ConeTwistJointParam;
      Value : Float) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Param_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PhysicsServer3D.ConeTwistJointParam'Enum_Rep (Param);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Cone_Twist_Joint_Set_Param_Bind, "PhysicsServer3D", "cone_twist_joint_set_param", 808587618,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Param_Argument'Address,
         Value_Argument'Address], System.Null_Address);
   end Cone_Twist_Joint_Set_Param;

   Cone_Twist_Joint_Get_Param_Bind : Runtime.Method_Cache;

   function Cone_Twist_Joint_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.ConeTwistJointParam) return Float is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Param_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PhysicsServer3D.ConeTwistJointParam'Enum_Rep (Param);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Cone_Twist_Joint_Get_Param_Bind, "PhysicsServer3D", "cone_twist_joint_get_param", 1134789658,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Param_Argument'Address], Result'Address);
      return Float (Result);
   end Cone_Twist_Joint_Get_Param;

   Joint_Get_Type_Bind : Runtime.Method_Cache;

   function Joint_Get_Type
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Godot.PhysicsServer3D.JointType is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Joint_Get_Type_Bind, "PhysicsServer3D", "joint_get_type", 4290791900,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address], Result'Address);
      return Godot.PhysicsServer3D.JointType'Enum_Val (Result);
   end Joint_Get_Type;

   Joint_Set_Solver_Priority_Bind : Runtime.Method_Cache;

   procedure Joint_Set_Solver_Priority
     (Self     : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint    : Godot.RID;
      Priority : Integer) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Priority_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Priority);
   begin
      Runtime.Call (Joint_Set_Solver_Priority_Bind, "PhysicsServer3D", "joint_set_solver_priority", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Priority_Argument'Address],
         System.Null_Address);
   end Joint_Set_Solver_Priority;

   Joint_Get_Solver_Priority_Bind : Runtime.Method_Cache;

   function Joint_Get_Solver_Priority
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Integer is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Joint_Get_Solver_Priority_Bind, "PhysicsServer3D", "joint_get_solver_priority", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address], Result'Address);
      return Integer (Result);
   end Joint_Get_Solver_Priority;

   Joint_Disable_Collisions_Between_Bodies_Bind : Runtime.Method_Cache;

   procedure Joint_Disable_Collisions_Between_Bodies
     (Self    : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint   : Godot.RID;
      Disable : Boolean) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Disable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disable);
   begin
      Runtime.Call (Joint_Disable_Collisions_Between_Bodies_Bind, "PhysicsServer3D",
         "joint_disable_collisions_between_bodies", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Argument'Address, Disable_Argument'Address], System.Null_Address);
   end Joint_Disable_Collisions_Between_Bodies;

   Joint_Is_Disabled_Collisions_Between_Bodies_Bind : Runtime.Method_Cache;

   function Joint_Is_Disabled_Collisions_Between_Bodies
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Boolean is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Joint_Is_Disabled_Collisions_Between_Bodies_Bind, "PhysicsServer3D",
         "joint_is_disabled_collisions_between_bodies", 4155700596, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Argument'Address], Result'Address);
      return Result /= 0;
   end Joint_Is_Disabled_Collisions_Between_Bodies;

   Joint_Make_Generic_6dof_Bind : Runtime.Method_Cache;

   procedure Joint_Make_Generic_6dof
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint       : Godot.RID;
      Body_A      : Godot.RID;
      Local_Ref_A : Godot.Transform3D;
      Body_B      : Godot.RID;
      Local_Ref_B : Godot.Transform3D) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Body_A_Argument : aliased constant Godot.RID := Body_A;
      Local_Ref_A_Argument : aliased constant Godot.Transform3D := Local_Ref_A;
      Body_B_Argument : aliased constant Godot.RID := Body_B;
      Local_Ref_B_Argument : aliased constant Godot.Transform3D := Local_Ref_B;
   begin
      Runtime.Call (Joint_Make_Generic_6dof_Bind, "PhysicsServer3D", "joint_make_generic_6dof", 1684107643,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Body_A_Argument'Address,
         Local_Ref_A_Argument'Address, Body_B_Argument'Address, Local_Ref_B_Argument'Address], System.Null_Address);
   end Joint_Make_Generic_6dof;

   Generic_6dof_Joint_Set_Param_Bind : Runtime.Method_Cache;

   procedure Generic_6dof_Joint_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Axis  : Godot.Vector3_Axis;
      Param : Godot.PhysicsServer3D.G6DOFJointAxisParam;
      Value : Float) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Axis_Argument : aliased constant Interfaces.Integer_64 := Godot.Vector3_Axis'Enum_Rep (Axis);
      Param_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PhysicsServer3D.G6DOFJointAxisParam'Enum_Rep (Param);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Generic_6dof_Joint_Set_Param_Bind, "PhysicsServer3D", "generic_6dof_joint_set_param", 2600081391,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Axis_Argument'Address,
         Param_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Generic_6dof_Joint_Set_Param;

   Generic_6dof_Joint_Get_Param_Bind : Runtime.Method_Cache;

   function Generic_6dof_Joint_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Axis  : Godot.Vector3_Axis;
      Param : Godot.PhysicsServer3D.G6DOFJointAxisParam) return Float is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Axis_Argument : aliased constant Interfaces.Integer_64 := Godot.Vector3_Axis'Enum_Rep (Axis);
      Param_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PhysicsServer3D.G6DOFJointAxisParam'Enum_Rep (Param);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Generic_6dof_Joint_Get_Param_Bind, "PhysicsServer3D", "generic_6dof_joint_get_param", 467122058,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Axis_Argument'Address,
         Param_Argument'Address], Result'Address);
      return Float (Result);
   end Generic_6dof_Joint_Get_Param;

   Generic_6dof_Joint_Set_Flag_Bind : Runtime.Method_Cache;

   procedure Generic_6dof_Joint_Set_Flag
     (Self   : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint  : Godot.RID;
      Axis   : Godot.Vector3_Axis;
      Flag   : Godot.PhysicsServer3D.G6DOFJointAxisFlag;
      Enable : Boolean) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Axis_Argument : aliased constant Interfaces.Integer_64 := Godot.Vector3_Axis'Enum_Rep (Axis);
      Flag_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PhysicsServer3D.G6DOFJointAxisFlag'Enum_Rep (Flag);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Generic_6dof_Joint_Set_Flag_Bind, "PhysicsServer3D", "generic_6dof_joint_set_flag", 3570926903,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Axis_Argument'Address,
         Flag_Argument'Address, Enable_Argument'Address], System.Null_Address);
   end Generic_6dof_Joint_Set_Flag;

   Generic_6dof_Joint_Get_Flag_Bind : Runtime.Method_Cache;

   function Generic_6dof_Joint_Get_Flag
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Axis  : Godot.Vector3_Axis;
      Flag  : Godot.PhysicsServer3D.G6DOFJointAxisFlag) return Boolean is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Axis_Argument : aliased constant Interfaces.Integer_64 := Godot.Vector3_Axis'Enum_Rep (Axis);
      Flag_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PhysicsServer3D.G6DOFJointAxisFlag'Enum_Rep (Flag);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Generic_6dof_Joint_Get_Flag_Bind, "PhysicsServer3D", "generic_6dof_joint_get_flag", 4158090196,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Axis_Argument'Address,
         Flag_Argument'Address], Result'Address);
      return Result /= 0;
   end Generic_6dof_Joint_Get_Flag;

   Generic_6dof_Joint_Set_Angular_Target_Rotation_Bind : Runtime.Method_Cache;

   procedure Generic_6dof_Joint_Set_Angular_Target_Rotation
     (Self            : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint           : Godot.RID;
      Target_Rotation : Godot.Quaternion) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Target_Rotation_Argument : aliased constant Godot.Quaternion := Target_Rotation;
   begin
      Runtime.Call (Generic_6dof_Joint_Set_Angular_Target_Rotation_Bind, "PhysicsServer3D",
         "generic_6dof_joint_set_angular_target_rotation", 514574805, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Argument'Address, Target_Rotation_Argument'Address], System.Null_Address);
   end Generic_6dof_Joint_Set_Angular_Target_Rotation;

   Generic_6dof_Joint_Get_Angular_Target_Rotation_Bind : Runtime.Method_Cache;

   function Generic_6dof_Joint_Get_Angular_Target_Rotation
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Godot.Quaternion is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call (Generic_6dof_Joint_Get_Angular_Target_Rotation_Bind, "PhysicsServer3D",
         "generic_6dof_joint_get_angular_target_rotation", 3909263396, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Argument'Address], Result'Address);
      return Result;
   end Generic_6dof_Joint_Get_Angular_Target_Rotation;

   Free_Rid_Bind : Runtime.Method_Cache;

   procedure Free_Rid (Self : Godot.PhysicsServer3D.PhysicsServer3D; Rid_Value : Godot.RID) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
   begin
      Runtime.Call (Free_Rid_Bind, "PhysicsServer3D", "free_rid", 2722037293, Runtime.Not_Null (Godot.Handle (Self)),
         [Rid_Value_Argument'Address], System.Null_Address);
   end Free_Rid;

   Set_Active_Bind : Runtime.Method_Cache;

   procedure Set_Active (Self : Godot.PhysicsServer3D.PhysicsServer3D; Active : Boolean) is
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
   begin
      Runtime.Call (Set_Active_Bind, "PhysicsServer3D", "set_active", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Active_Argument'Address], System.Null_Address);
   end Set_Active;

   Get_Process_Info_Bind : Runtime.Method_Cache;

   function Get_Process_Info
     (Self         : Godot.PhysicsServer3D.PhysicsServer3D;
      Process_Info : Godot.PhysicsServer3D.ProcessInfo) return Integer is
      Process_Info_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PhysicsServer3D.ProcessInfo'Enum_Rep (Process_Info);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Process_Info_Bind, "PhysicsServer3D", "get_process_info", 1332958745,
         Runtime.Not_Null (Godot.Handle (Self)), [Process_Info_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Process_Info;

   function World_Boundary_Shape_Create return Godot.RID is
   begin
      return World_Boundary_Shape_Create (Singleton);
   end World_Boundary_Shape_Create;

   function Separation_Ray_Shape_Create return Godot.RID is
   begin
      return Separation_Ray_Shape_Create (Singleton);
   end Separation_Ray_Shape_Create;

   function Sphere_Shape_Create return Godot.RID is
   begin
      return Sphere_Shape_Create (Singleton);
   end Sphere_Shape_Create;

   function Box_Shape_Create return Godot.RID is
   begin
      return Box_Shape_Create (Singleton);
   end Box_Shape_Create;

   function Capsule_Shape_Create return Godot.RID is
   begin
      return Capsule_Shape_Create (Singleton);
   end Capsule_Shape_Create;

   function Cylinder_Shape_Create return Godot.RID is
   begin
      return Cylinder_Shape_Create (Singleton);
   end Cylinder_Shape_Create;

   function Convex_Polygon_Shape_Create return Godot.RID is
   begin
      return Convex_Polygon_Shape_Create (Singleton);
   end Convex_Polygon_Shape_Create;

   function Concave_Polygon_Shape_Create return Godot.RID is
   begin
      return Concave_Polygon_Shape_Create (Singleton);
   end Concave_Polygon_Shape_Create;

   function Heightmap_Shape_Create return Godot.RID is
   begin
      return Heightmap_Shape_Create (Singleton);
   end Heightmap_Shape_Create;

   function Custom_Shape_Create return Godot.RID is
   begin
      return Custom_Shape_Create (Singleton);
   end Custom_Shape_Create;

   procedure Shape_Set_Data (Shape : Godot.RID; Data : Godot.Variant) is
   begin
      Shape_Set_Data (Singleton, Shape => Shape, Data => Data);
   end Shape_Set_Data;

   procedure Shape_Set_Margin (Shape : Godot.RID; Margin : Float) is
   begin
      Shape_Set_Margin (Singleton, Shape => Shape, Margin => Margin);
   end Shape_Set_Margin;

   function Shape_Get_Type (Shape : Godot.RID) return Godot.PhysicsServer3D.ShapeType is
   begin
      return Shape_Get_Type (Singleton, Shape => Shape);
   end Shape_Get_Type;

   function Shape_Get_Data (Shape : Godot.RID) return Godot.Variant is
   begin
      return Shape_Get_Data (Singleton, Shape => Shape);
   end Shape_Get_Data;

   function Shape_Get_Margin (Shape : Godot.RID) return Float is
   begin
      return Shape_Get_Margin (Singleton, Shape => Shape);
   end Shape_Get_Margin;

   function Space_Create return Godot.RID is
   begin
      return Space_Create (Singleton);
   end Space_Create;

   procedure Space_Set_Active (Space : Godot.RID; Active : Boolean) is
   begin
      Space_Set_Active (Singleton, Space => Space, Active => Active);
   end Space_Set_Active;

   function Space_Is_Active (Space : Godot.RID) return Boolean is
   begin
      return Space_Is_Active (Singleton, Space => Space);
   end Space_Is_Active;

   procedure Space_Set_Param
     (Space : Godot.RID;
      Param : Godot.PhysicsServer3D.SpaceParameter;
      Value : Float) is
   begin
      Space_Set_Param (Singleton, Space => Space, Param => Param, Value => Value);
   end Space_Set_Param;

   function Space_Get_Param (Space : Godot.RID; Param : Godot.PhysicsServer3D.SpaceParameter) return Float is
   begin
      return Space_Get_Param (Singleton, Space => Space, Param => Param);
   end Space_Get_Param;

   function Space_Get_Direct_State
     (Space : Godot.RID) return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class is
   begin
      return Space_Get_Direct_State (Singleton, Space => Space);
   end Space_Get_Direct_State;

   function Area_Create return Godot.RID is
   begin
      return Area_Create (Singleton);
   end Area_Create;

   procedure Area_Set_Space (Area : Godot.RID; Space : Godot.RID) is
   begin
      Area_Set_Space (Singleton, Area => Area, Space => Space);
   end Area_Set_Space;

   function Area_Get_Space (Area : Godot.RID) return Godot.RID is
   begin
      return Area_Get_Space (Singleton, Area => Area);
   end Area_Get_Space;

   procedure Area_Add_Shape
     (Area      : Godot.RID;
      Shape     : Godot.RID;
      Transform : Godot.Transform3D := Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)), (0.0,
        0.0, 0.0));
      Disabled  : Boolean := False) is
   begin
      Area_Add_Shape (Singleton, Area => Area, Shape => Shape, Transform => Transform, Disabled => Disabled);
   end Area_Add_Shape;

   procedure Area_Set_Shape
     (Area      : Godot.RID;
      Shape_Idx : Integer;
      Shape     : Godot.RID) is
   begin
      Area_Set_Shape (Singleton, Area => Area, Shape_Idx => Shape_Idx, Shape => Shape);
   end Area_Set_Shape;

   procedure Area_Set_Shape_Transform
     (Area      : Godot.RID;
      Shape_Idx : Integer;
      Transform : Godot.Transform3D) is
   begin
      Area_Set_Shape_Transform (Singleton, Area => Area, Shape_Idx => Shape_Idx, Transform => Transform);
   end Area_Set_Shape_Transform;

   procedure Area_Set_Shape_Disabled
     (Area      : Godot.RID;
      Shape_Idx : Integer;
      Disabled  : Boolean) is
   begin
      Area_Set_Shape_Disabled (Singleton, Area => Area, Shape_Idx => Shape_Idx, Disabled => Disabled);
   end Area_Set_Shape_Disabled;

   function Area_Get_Shape_Count (Area : Godot.RID) return Integer is
   begin
      return Area_Get_Shape_Count (Singleton, Area => Area);
   end Area_Get_Shape_Count;

   function Area_Get_Shape (Area : Godot.RID; Shape_Idx : Integer) return Godot.RID is
   begin
      return Area_Get_Shape (Singleton, Area => Area, Shape_Idx => Shape_Idx);
   end Area_Get_Shape;

   function Area_Get_Shape_Transform (Area : Godot.RID; Shape_Idx : Integer) return Godot.Transform3D is
   begin
      return Area_Get_Shape_Transform (Singleton, Area => Area, Shape_Idx => Shape_Idx);
   end Area_Get_Shape_Transform;

   procedure Area_Remove_Shape (Area : Godot.RID; Shape_Idx : Integer) is
   begin
      Area_Remove_Shape (Singleton, Area => Area, Shape_Idx => Shape_Idx);
   end Area_Remove_Shape;

   procedure Area_Clear_Shapes (Area : Godot.RID) is
   begin
      Area_Clear_Shapes (Singleton, Area => Area);
   end Area_Clear_Shapes;

   procedure Area_Set_Collision_Layer (Area : Godot.RID; Layer : Interfaces.Unsigned_32) is
   begin
      Area_Set_Collision_Layer (Singleton, Area => Area, Layer => Layer);
   end Area_Set_Collision_Layer;

   function Area_Get_Collision_Layer (Area : Godot.RID) return Interfaces.Unsigned_32 is
   begin
      return Area_Get_Collision_Layer (Singleton, Area => Area);
   end Area_Get_Collision_Layer;

   procedure Area_Set_Collision_Mask (Area : Godot.RID; Mask : Interfaces.Unsigned_32) is
   begin
      Area_Set_Collision_Mask (Singleton, Area => Area, Mask => Mask);
   end Area_Set_Collision_Mask;

   function Area_Get_Collision_Mask (Area : Godot.RID) return Interfaces.Unsigned_32 is
   begin
      return Area_Get_Collision_Mask (Singleton, Area => Area);
   end Area_Get_Collision_Mask;

   procedure Area_Set_Param
     (Area  : Godot.RID;
      Param : Godot.PhysicsServer3D.AreaParameter;
      Value : Godot.Variant) is
   begin
      Area_Set_Param (Singleton, Area => Area, Param => Param, Value => Value);
   end Area_Set_Param;

   procedure Area_Set_Transform (Area : Godot.RID; Transform : Godot.Transform3D) is
   begin
      Area_Set_Transform (Singleton, Area => Area, Transform => Transform);
   end Area_Set_Transform;

   function Area_Get_Param (Area : Godot.RID; Param : Godot.PhysicsServer3D.AreaParameter) return Godot.Variant is
   begin
      return Area_Get_Param (Singleton, Area => Area, Param => Param);
   end Area_Get_Param;

   function Area_Get_Transform (Area : Godot.RID) return Godot.Transform3D is
   begin
      return Area_Get_Transform (Singleton, Area => Area);
   end Area_Get_Transform;

   procedure Area_Attach_Object_Instance_Id (Area : Godot.RID; Id : Interfaces.Unsigned_64) is
   begin
      Area_Attach_Object_Instance_Id (Singleton, Area => Area, Id => Id);
   end Area_Attach_Object_Instance_Id;

   function Area_Get_Object_Instance_Id (Area : Godot.RID) return Interfaces.Unsigned_64 is
   begin
      return Area_Get_Object_Instance_Id (Singleton, Area => Area);
   end Area_Get_Object_Instance_Id;

   procedure Area_Set_Monitor_Callback (Area : Godot.RID; Callback : Godot.Callable) is
   begin
      Area_Set_Monitor_Callback (Singleton, Area => Area, Callback => Callback);
   end Area_Set_Monitor_Callback;

   procedure Area_Set_Area_Monitor_Callback (Area : Godot.RID; Callback : Godot.Callable) is
   begin
      Area_Set_Area_Monitor_Callback (Singleton, Area => Area, Callback => Callback);
   end Area_Set_Area_Monitor_Callback;

   procedure Area_Set_Monitorable (Area : Godot.RID; Monitorable : Boolean) is
   begin
      Area_Set_Monitorable (Singleton, Area => Area, Monitorable => Monitorable);
   end Area_Set_Monitorable;

   procedure Area_Set_Ray_Pickable (Area : Godot.RID; Enable : Boolean) is
   begin
      Area_Set_Ray_Pickable (Singleton, Area => Area, Enable => Enable);
   end Area_Set_Ray_Pickable;

   function Body_Create return Godot.RID is
   begin
      return Body_Create (Singleton);
   end Body_Create;

   procedure Body_Set_Space (Body_Value : Godot.RID; Space : Godot.RID) is
   begin
      Body_Set_Space (Singleton, Body_Value => Body_Value, Space => Space);
   end Body_Set_Space;

   function Body_Get_Space (Body_Value : Godot.RID) return Godot.RID is
   begin
      return Body_Get_Space (Singleton, Body_Value => Body_Value);
   end Body_Get_Space;

   procedure Body_Set_Mode (Body_Value : Godot.RID; Mode : Godot.PhysicsServer3D.BodyMode) is
   begin
      Body_Set_Mode (Singleton, Body_Value => Body_Value, Mode => Mode);
   end Body_Set_Mode;

   function Body_Get_Mode (Body_Value : Godot.RID) return Godot.PhysicsServer3D.BodyMode is
   begin
      return Body_Get_Mode (Singleton, Body_Value => Body_Value);
   end Body_Get_Mode;

   procedure Body_Set_Collision_Layer (Body_Value : Godot.RID; Layer : Interfaces.Unsigned_32) is
   begin
      Body_Set_Collision_Layer (Singleton, Body_Value => Body_Value, Layer => Layer);
   end Body_Set_Collision_Layer;

   function Body_Get_Collision_Layer (Body_Value : Godot.RID) return Interfaces.Unsigned_32 is
   begin
      return Body_Get_Collision_Layer (Singleton, Body_Value => Body_Value);
   end Body_Get_Collision_Layer;

   procedure Body_Set_Collision_Mask (Body_Value : Godot.RID; Mask : Interfaces.Unsigned_32) is
   begin
      Body_Set_Collision_Mask (Singleton, Body_Value => Body_Value, Mask => Mask);
   end Body_Set_Collision_Mask;

   function Body_Get_Collision_Mask (Body_Value : Godot.RID) return Interfaces.Unsigned_32 is
   begin
      return Body_Get_Collision_Mask (Singleton, Body_Value => Body_Value);
   end Body_Get_Collision_Mask;

   procedure Body_Set_Collision_Priority (Body_Value : Godot.RID; Priority : Float) is
   begin
      Body_Set_Collision_Priority (Singleton, Body_Value => Body_Value, Priority => Priority);
   end Body_Set_Collision_Priority;

   function Body_Get_Collision_Priority (Body_Value : Godot.RID) return Float is
   begin
      return Body_Get_Collision_Priority (Singleton, Body_Value => Body_Value);
   end Body_Get_Collision_Priority;

   procedure Body_Add_Shape
     (Body_Value : Godot.RID;
      Shape      : Godot.RID;
      Transform  : Godot.Transform3D := Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)), (0.0,
        0.0, 0.0));
      Disabled   : Boolean := False) is
   begin
      Body_Add_Shape (Singleton, Body_Value => Body_Value, Shape => Shape, Transform => Transform,
        Disabled => Disabled);
   end Body_Add_Shape;

   procedure Body_Set_Shape
     (Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Shape      : Godot.RID) is
   begin
      Body_Set_Shape (Singleton, Body_Value => Body_Value, Shape_Idx => Shape_Idx, Shape => Shape);
   end Body_Set_Shape;

   procedure Body_Set_Shape_Transform
     (Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Transform  : Godot.Transform3D) is
   begin
      Body_Set_Shape_Transform (Singleton, Body_Value => Body_Value, Shape_Idx => Shape_Idx, Transform => Transform);
   end Body_Set_Shape_Transform;

   procedure Body_Set_Shape_Disabled
     (Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Disabled   : Boolean) is
   begin
      Body_Set_Shape_Disabled (Singleton, Body_Value => Body_Value, Shape_Idx => Shape_Idx, Disabled => Disabled);
   end Body_Set_Shape_Disabled;

   function Body_Get_Shape_Count (Body_Value : Godot.RID) return Integer is
   begin
      return Body_Get_Shape_Count (Singleton, Body_Value => Body_Value);
   end Body_Get_Shape_Count;

   function Body_Get_Shape (Body_Value : Godot.RID; Shape_Idx : Integer) return Godot.RID is
   begin
      return Body_Get_Shape (Singleton, Body_Value => Body_Value, Shape_Idx => Shape_Idx);
   end Body_Get_Shape;

   function Body_Get_Shape_Transform (Body_Value : Godot.RID; Shape_Idx : Integer) return Godot.Transform3D is
   begin
      return Body_Get_Shape_Transform (Singleton, Body_Value => Body_Value, Shape_Idx => Shape_Idx);
   end Body_Get_Shape_Transform;

   procedure Body_Remove_Shape (Body_Value : Godot.RID; Shape_Idx : Integer) is
   begin
      Body_Remove_Shape (Singleton, Body_Value => Body_Value, Shape_Idx => Shape_Idx);
   end Body_Remove_Shape;

   procedure Body_Clear_Shapes (Body_Value : Godot.RID) is
   begin
      Body_Clear_Shapes (Singleton, Body_Value => Body_Value);
   end Body_Clear_Shapes;

   procedure Body_Attach_Object_Instance_Id (Body_Value : Godot.RID; Id : Interfaces.Unsigned_64) is
   begin
      Body_Attach_Object_Instance_Id (Singleton, Body_Value => Body_Value, Id => Id);
   end Body_Attach_Object_Instance_Id;

   function Body_Get_Object_Instance_Id (Body_Value : Godot.RID) return Interfaces.Unsigned_64 is
   begin
      return Body_Get_Object_Instance_Id (Singleton, Body_Value => Body_Value);
   end Body_Get_Object_Instance_Id;

   procedure Body_Set_Enable_Continuous_Collision_Detection (Body_Value : Godot.RID; Enable : Boolean) is
   begin
      Body_Set_Enable_Continuous_Collision_Detection (Singleton, Body_Value => Body_Value, Enable => Enable);
   end Body_Set_Enable_Continuous_Collision_Detection;

   function Body_Is_Continuous_Collision_Detection_Enabled (Body_Value : Godot.RID) return Boolean is
   begin
      return Body_Is_Continuous_Collision_Detection_Enabled (Singleton, Body_Value => Body_Value);
   end Body_Is_Continuous_Collision_Detection_Enabled;

   procedure Body_Set_Param
     (Body_Value : Godot.RID;
      Param      : Godot.PhysicsServer3D.BodyParameter;
      Value      : Godot.Variant) is
   begin
      Body_Set_Param (Singleton, Body_Value => Body_Value, Param => Param, Value => Value);
   end Body_Set_Param;

   function Body_Get_Param (Body_Value : Godot.RID; Param : Godot.PhysicsServer3D.BodyParameter) return Godot.Variant is
   begin
      return Body_Get_Param (Singleton, Body_Value => Body_Value, Param => Param);
   end Body_Get_Param;

   procedure Body_Reset_Mass_Properties (Body_Value : Godot.RID) is
   begin
      Body_Reset_Mass_Properties (Singleton, Body_Value => Body_Value);
   end Body_Reset_Mass_Properties;

   procedure Body_Set_State
     (Body_Value : Godot.RID;
      State      : Godot.PhysicsServer3D.BodyState;
      Value      : Godot.Variant) is
   begin
      Body_Set_State (Singleton, Body_Value => Body_Value, State => State, Value => Value);
   end Body_Set_State;

   function Body_Get_State (Body_Value : Godot.RID; State : Godot.PhysicsServer3D.BodyState) return Godot.Variant is
   begin
      return Body_Get_State (Singleton, Body_Value => Body_Value, State => State);
   end Body_Get_State;

   procedure Body_Apply_Central_Impulse (Body_Value : Godot.RID; Impulse : Godot.Vector3) is
   begin
      Body_Apply_Central_Impulse (Singleton, Body_Value => Body_Value, Impulse => Impulse);
   end Body_Apply_Central_Impulse;

   procedure Body_Apply_Impulse
     (Body_Value : Godot.RID;
      Impulse    : Godot.Vector3;
      Position   : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0)) is
   begin
      Body_Apply_Impulse (Singleton, Body_Value => Body_Value, Impulse => Impulse, Position => Position);
   end Body_Apply_Impulse;

   procedure Body_Apply_Torque_Impulse (Body_Value : Godot.RID; Impulse : Godot.Vector3) is
   begin
      Body_Apply_Torque_Impulse (Singleton, Body_Value => Body_Value, Impulse => Impulse);
   end Body_Apply_Torque_Impulse;

   procedure Body_Apply_Central_Force (Body_Value : Godot.RID; Force : Godot.Vector3) is
   begin
      Body_Apply_Central_Force (Singleton, Body_Value => Body_Value, Force => Force);
   end Body_Apply_Central_Force;

   procedure Body_Apply_Force
     (Body_Value : Godot.RID;
      Force      : Godot.Vector3;
      Position   : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0)) is
   begin
      Body_Apply_Force (Singleton, Body_Value => Body_Value, Force => Force, Position => Position);
   end Body_Apply_Force;

   procedure Body_Apply_Torque (Body_Value : Godot.RID; Torque : Godot.Vector3) is
   begin
      Body_Apply_Torque (Singleton, Body_Value => Body_Value, Torque => Torque);
   end Body_Apply_Torque;

   procedure Body_Add_Constant_Central_Force (Body_Value : Godot.RID; Force : Godot.Vector3) is
   begin
      Body_Add_Constant_Central_Force (Singleton, Body_Value => Body_Value, Force => Force);
   end Body_Add_Constant_Central_Force;

   procedure Body_Add_Constant_Force
     (Body_Value : Godot.RID;
      Force      : Godot.Vector3;
      Position   : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0)) is
   begin
      Body_Add_Constant_Force (Singleton, Body_Value => Body_Value, Force => Force, Position => Position);
   end Body_Add_Constant_Force;

   procedure Body_Add_Constant_Torque (Body_Value : Godot.RID; Torque : Godot.Vector3) is
   begin
      Body_Add_Constant_Torque (Singleton, Body_Value => Body_Value, Torque => Torque);
   end Body_Add_Constant_Torque;

   procedure Body_Set_Constant_Force (Body_Value : Godot.RID; Force : Godot.Vector3) is
   begin
      Body_Set_Constant_Force (Singleton, Body_Value => Body_Value, Force => Force);
   end Body_Set_Constant_Force;

   function Body_Get_Constant_Force (Body_Value : Godot.RID) return Godot.Vector3 is
   begin
      return Body_Get_Constant_Force (Singleton, Body_Value => Body_Value);
   end Body_Get_Constant_Force;

   procedure Body_Set_Constant_Torque (Body_Value : Godot.RID; Torque : Godot.Vector3) is
   begin
      Body_Set_Constant_Torque (Singleton, Body_Value => Body_Value, Torque => Torque);
   end Body_Set_Constant_Torque;

   function Body_Get_Constant_Torque (Body_Value : Godot.RID) return Godot.Vector3 is
   begin
      return Body_Get_Constant_Torque (Singleton, Body_Value => Body_Value);
   end Body_Get_Constant_Torque;

   procedure Body_Set_Axis_Velocity (Body_Value : Godot.RID; Axis_Velocity : Godot.Vector3) is
   begin
      Body_Set_Axis_Velocity (Singleton, Body_Value => Body_Value, Axis_Velocity => Axis_Velocity);
   end Body_Set_Axis_Velocity;

   procedure Body_Set_Axis_Lock
     (Body_Value : Godot.RID;
      Axis       : Godot.PhysicsServer3D.BodyAxis;
      Lock       : Boolean) is
   begin
      Body_Set_Axis_Lock (Singleton, Body_Value => Body_Value, Axis => Axis, Lock => Lock);
   end Body_Set_Axis_Lock;

   function Body_Is_Axis_Locked (Body_Value : Godot.RID; Axis : Godot.PhysicsServer3D.BodyAxis) return Boolean is
   begin
      return Body_Is_Axis_Locked (Singleton, Body_Value => Body_Value, Axis => Axis);
   end Body_Is_Axis_Locked;

   procedure Body_Add_Collision_Exception (Body_Value : Godot.RID; Excepted_Body : Godot.RID) is
   begin
      Body_Add_Collision_Exception (Singleton, Body_Value => Body_Value, Excepted_Body => Excepted_Body);
   end Body_Add_Collision_Exception;

   procedure Body_Remove_Collision_Exception (Body_Value : Godot.RID; Excepted_Body : Godot.RID) is
   begin
      Body_Remove_Collision_Exception (Singleton, Body_Value => Body_Value, Excepted_Body => Excepted_Body);
   end Body_Remove_Collision_Exception;

   procedure Body_Set_Max_Contacts_Reported (Body_Value : Godot.RID; Amount : Integer) is
   begin
      Body_Set_Max_Contacts_Reported (Singleton, Body_Value => Body_Value, Amount => Amount);
   end Body_Set_Max_Contacts_Reported;

   function Body_Get_Max_Contacts_Reported (Body_Value : Godot.RID) return Integer is
   begin
      return Body_Get_Max_Contacts_Reported (Singleton, Body_Value => Body_Value);
   end Body_Get_Max_Contacts_Reported;

   procedure Body_Set_Omit_Force_Integration (Body_Value : Godot.RID; Enable : Boolean) is
   begin
      Body_Set_Omit_Force_Integration (Singleton, Body_Value => Body_Value, Enable => Enable);
   end Body_Set_Omit_Force_Integration;

   function Body_Is_Omitting_Force_Integration (Body_Value : Godot.RID) return Boolean is
   begin
      return Body_Is_Omitting_Force_Integration (Singleton, Body_Value => Body_Value);
   end Body_Is_Omitting_Force_Integration;

   procedure Body_Set_State_Sync_Callback (Body_Value : Godot.RID; Callable_Value : Godot.Callable) is
   begin
      Body_Set_State_Sync_Callback (Singleton, Body_Value => Body_Value, Callable_Value => Callable_Value);
   end Body_Set_State_Sync_Callback;

   procedure Body_Set_Force_Integration_Callback
     (Body_Value     : Godot.RID;
      Callable_Value : Godot.Callable;
      Userdata       : Godot.Variant := Godot.NIL) is
   begin
      Body_Set_Force_Integration_Callback (Singleton, Body_Value => Body_Value, Callable_Value => Callable_Value,
        Userdata => Userdata);
   end Body_Set_Force_Integration_Callback;

   procedure Body_Set_Ray_Pickable (Body_Value : Godot.RID; Enable : Boolean) is
   begin
      Body_Set_Ray_Pickable (Singleton, Body_Value => Body_Value, Enable => Enable);
   end Body_Set_Ray_Pickable;

   function Body_Test_Motion
     (Body_Value   : Godot.RID;
      Parameters   : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D'Class;
      Result_Value : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D'Class) return Boolean is
   begin
      return Body_Test_Motion (Singleton, Body_Value => Body_Value, Parameters => Parameters,
        Result_Value => Result_Value);
   end Body_Test_Motion;

   function Body_Test_Motion
     (Body_Value : Godot.RID;
      Parameters : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D'Class) return Boolean is
   begin
      return Body_Test_Motion (Singleton, Body_Value => Body_Value, Parameters => Parameters);
   end Body_Test_Motion;

   function Body_Get_Direct_State
     (Body_Value : Godot.RID) return Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Class is
   begin
      return Body_Get_Direct_State (Singleton, Body_Value => Body_Value);
   end Body_Get_Direct_State;

   function Soft_Body_Create return Godot.RID is
   begin
      return Soft_Body_Create (Singleton);
   end Soft_Body_Create;

   procedure Soft_Body_Update_Rendering_Server
     (Body_Value               : Godot.RID;
      Rendering_Server_Handler :
          Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler'Class) is
   begin
      Soft_Body_Update_Rendering_Server (Singleton, Body_Value => Body_Value,
        Rendering_Server_Handler => Rendering_Server_Handler);
   end Soft_Body_Update_Rendering_Server;

   procedure Soft_Body_Set_Space (Body_Value : Godot.RID; Space : Godot.RID) is
   begin
      Soft_Body_Set_Space (Singleton, Body_Value => Body_Value, Space => Space);
   end Soft_Body_Set_Space;

   function Soft_Body_Get_Space (Body_Value : Godot.RID) return Godot.RID is
   begin
      return Soft_Body_Get_Space (Singleton, Body_Value => Body_Value);
   end Soft_Body_Get_Space;

   procedure Soft_Body_Set_Mesh (Body_Value : Godot.RID; Mesh : Godot.RID) is
   begin
      Soft_Body_Set_Mesh (Singleton, Body_Value => Body_Value, Mesh => Mesh);
   end Soft_Body_Set_Mesh;

   function Soft_Body_Get_Bounds (Body_Value : Godot.RID) return Godot.AABB is
   begin
      return Soft_Body_Get_Bounds (Singleton, Body_Value => Body_Value);
   end Soft_Body_Get_Bounds;

   procedure Soft_Body_Set_Collision_Layer (Body_Value : Godot.RID; Layer : Interfaces.Unsigned_32) is
   begin
      Soft_Body_Set_Collision_Layer (Singleton, Body_Value => Body_Value, Layer => Layer);
   end Soft_Body_Set_Collision_Layer;

   function Soft_Body_Get_Collision_Layer (Body_Value : Godot.RID) return Interfaces.Unsigned_32 is
   begin
      return Soft_Body_Get_Collision_Layer (Singleton, Body_Value => Body_Value);
   end Soft_Body_Get_Collision_Layer;

   procedure Soft_Body_Set_Collision_Mask (Body_Value : Godot.RID; Mask : Interfaces.Unsigned_32) is
   begin
      Soft_Body_Set_Collision_Mask (Singleton, Body_Value => Body_Value, Mask => Mask);
   end Soft_Body_Set_Collision_Mask;

   function Soft_Body_Get_Collision_Mask (Body_Value : Godot.RID) return Interfaces.Unsigned_32 is
   begin
      return Soft_Body_Get_Collision_Mask (Singleton, Body_Value => Body_Value);
   end Soft_Body_Get_Collision_Mask;

   procedure Soft_Body_Add_Collision_Exception (Body_Value : Godot.RID; Body_B : Godot.RID) is
   begin
      Soft_Body_Add_Collision_Exception (Singleton, Body_Value => Body_Value, Body_B => Body_B);
   end Soft_Body_Add_Collision_Exception;

   procedure Soft_Body_Remove_Collision_Exception (Body_Value : Godot.RID; Body_B : Godot.RID) is
   begin
      Soft_Body_Remove_Collision_Exception (Singleton, Body_Value => Body_Value, Body_B => Body_B);
   end Soft_Body_Remove_Collision_Exception;

   procedure Soft_Body_Set_State
     (Body_Value    : Godot.RID;
      State         : Godot.PhysicsServer3D.BodyState;
      Variant_Value : Godot.Variant) is
   begin
      Soft_Body_Set_State (Singleton, Body_Value => Body_Value, State => State, Variant_Value => Variant_Value);
   end Soft_Body_Set_State;

   function Soft_Body_Get_State
     (Body_Value : Godot.RID;
      State      : Godot.PhysicsServer3D.BodyState) return Godot.Variant is
   begin
      return Soft_Body_Get_State (Singleton, Body_Value => Body_Value, State => State);
   end Soft_Body_Get_State;

   procedure Soft_Body_Set_Transform (Body_Value : Godot.RID; Transform : Godot.Transform3D) is
   begin
      Soft_Body_Set_Transform (Singleton, Body_Value => Body_Value, Transform => Transform);
   end Soft_Body_Set_Transform;

   procedure Soft_Body_Set_Ray_Pickable (Body_Value : Godot.RID; Enable : Boolean) is
   begin
      Soft_Body_Set_Ray_Pickable (Singleton, Body_Value => Body_Value, Enable => Enable);
   end Soft_Body_Set_Ray_Pickable;

   procedure Soft_Body_Set_Simulation_Precision (Body_Value : Godot.RID; Simulation_Precision : Integer) is
   begin
      Soft_Body_Set_Simulation_Precision (Singleton, Body_Value => Body_Value,
        Simulation_Precision => Simulation_Precision);
   end Soft_Body_Set_Simulation_Precision;

   function Soft_Body_Get_Simulation_Precision (Body_Value : Godot.RID) return Integer is
   begin
      return Soft_Body_Get_Simulation_Precision (Singleton, Body_Value => Body_Value);
   end Soft_Body_Get_Simulation_Precision;

   procedure Soft_Body_Set_Total_Mass (Body_Value : Godot.RID; Total_Mass : Float) is
   begin
      Soft_Body_Set_Total_Mass (Singleton, Body_Value => Body_Value, Total_Mass => Total_Mass);
   end Soft_Body_Set_Total_Mass;

   function Soft_Body_Get_Total_Mass (Body_Value : Godot.RID) return Float is
   begin
      return Soft_Body_Get_Total_Mass (Singleton, Body_Value => Body_Value);
   end Soft_Body_Get_Total_Mass;

   procedure Soft_Body_Set_Linear_Stiffness (Body_Value : Godot.RID; Stiffness : Float) is
   begin
      Soft_Body_Set_Linear_Stiffness (Singleton, Body_Value => Body_Value, Stiffness => Stiffness);
   end Soft_Body_Set_Linear_Stiffness;

   function Soft_Body_Get_Linear_Stiffness (Body_Value : Godot.RID) return Float is
   begin
      return Soft_Body_Get_Linear_Stiffness (Singleton, Body_Value => Body_Value);
   end Soft_Body_Get_Linear_Stiffness;

   procedure Soft_Body_Set_Shrinking_Factor (Body_Value : Godot.RID; Shrinking_Factor : Float) is
   begin
      Soft_Body_Set_Shrinking_Factor (Singleton, Body_Value => Body_Value, Shrinking_Factor => Shrinking_Factor);
   end Soft_Body_Set_Shrinking_Factor;

   function Soft_Body_Get_Shrinking_Factor (Body_Value : Godot.RID) return Float is
   begin
      return Soft_Body_Get_Shrinking_Factor (Singleton, Body_Value => Body_Value);
   end Soft_Body_Get_Shrinking_Factor;

   procedure Soft_Body_Set_Pressure_Coefficient (Body_Value : Godot.RID; Pressure_Coefficient : Float) is
   begin
      Soft_Body_Set_Pressure_Coefficient (Singleton, Body_Value => Body_Value,
        Pressure_Coefficient => Pressure_Coefficient);
   end Soft_Body_Set_Pressure_Coefficient;

   function Soft_Body_Get_Pressure_Coefficient (Body_Value : Godot.RID) return Float is
   begin
      return Soft_Body_Get_Pressure_Coefficient (Singleton, Body_Value => Body_Value);
   end Soft_Body_Get_Pressure_Coefficient;

   procedure Soft_Body_Set_Damping_Coefficient (Body_Value : Godot.RID; Damping_Coefficient : Float) is
   begin
      Soft_Body_Set_Damping_Coefficient (Singleton, Body_Value => Body_Value,
        Damping_Coefficient => Damping_Coefficient);
   end Soft_Body_Set_Damping_Coefficient;

   function Soft_Body_Get_Damping_Coefficient (Body_Value : Godot.RID) return Float is
   begin
      return Soft_Body_Get_Damping_Coefficient (Singleton, Body_Value => Body_Value);
   end Soft_Body_Get_Damping_Coefficient;

   procedure Soft_Body_Set_Drag_Coefficient (Body_Value : Godot.RID; Drag_Coefficient : Float) is
   begin
      Soft_Body_Set_Drag_Coefficient (Singleton, Body_Value => Body_Value, Drag_Coefficient => Drag_Coefficient);
   end Soft_Body_Set_Drag_Coefficient;

   function Soft_Body_Get_Drag_Coefficient (Body_Value : Godot.RID) return Float is
   begin
      return Soft_Body_Get_Drag_Coefficient (Singleton, Body_Value => Body_Value);
   end Soft_Body_Get_Drag_Coefficient;

   procedure Soft_Body_Move_Point
     (Body_Value      : Godot.RID;
      Point_Index     : Integer;
      Global_Position : Godot.Vector3) is
   begin
      Soft_Body_Move_Point (Singleton, Body_Value => Body_Value, Point_Index => Point_Index,
        Global_Position => Global_Position);
   end Soft_Body_Move_Point;

   function Soft_Body_Get_Point_Global_Position (Body_Value : Godot.RID; Point_Index : Integer) return Godot.Vector3 is
   begin
      return Soft_Body_Get_Point_Global_Position (Singleton, Body_Value => Body_Value, Point_Index => Point_Index);
   end Soft_Body_Get_Point_Global_Position;

   procedure Soft_Body_Remove_All_Pinned_Points (Body_Value : Godot.RID) is
   begin
      Soft_Body_Remove_All_Pinned_Points (Singleton, Body_Value => Body_Value);
   end Soft_Body_Remove_All_Pinned_Points;

   procedure Soft_Body_Pin_Point
     (Body_Value  : Godot.RID;
      Point_Index : Integer;
      Pin         : Boolean) is
   begin
      Soft_Body_Pin_Point (Singleton, Body_Value => Body_Value, Point_Index => Point_Index, Pin => Pin);
   end Soft_Body_Pin_Point;

   function Soft_Body_Is_Point_Pinned (Body_Value : Godot.RID; Point_Index : Integer) return Boolean is
   begin
      return Soft_Body_Is_Point_Pinned (Singleton, Body_Value => Body_Value, Point_Index => Point_Index);
   end Soft_Body_Is_Point_Pinned;

   procedure Soft_Body_Apply_Point_Impulse
     (Body_Value  : Godot.RID;
      Point_Index : Integer;
      Impulse     : Godot.Vector3) is
   begin
      Soft_Body_Apply_Point_Impulse (Singleton, Body_Value => Body_Value, Point_Index => Point_Index,
        Impulse => Impulse);
   end Soft_Body_Apply_Point_Impulse;

   procedure Soft_Body_Apply_Point_Force
     (Body_Value  : Godot.RID;
      Point_Index : Integer;
      Force       : Godot.Vector3) is
   begin
      Soft_Body_Apply_Point_Force (Singleton, Body_Value => Body_Value, Point_Index => Point_Index, Force => Force);
   end Soft_Body_Apply_Point_Force;

   procedure Soft_Body_Apply_Central_Impulse (Body_Value : Godot.RID; Impulse : Godot.Vector3) is
   begin
      Soft_Body_Apply_Central_Impulse (Singleton, Body_Value => Body_Value, Impulse => Impulse);
   end Soft_Body_Apply_Central_Impulse;

   procedure Soft_Body_Apply_Central_Force (Body_Value : Godot.RID; Force : Godot.Vector3) is
   begin
      Soft_Body_Apply_Central_Force (Singleton, Body_Value => Body_Value, Force => Force);
   end Soft_Body_Apply_Central_Force;

   function Joint_Create return Godot.RID is
   begin
      return Joint_Create (Singleton);
   end Joint_Create;

   procedure Joint_Clear (Joint : Godot.RID) is
   begin
      Joint_Clear (Singleton, Joint => Joint);
   end Joint_Clear;

   procedure Joint_Make_Pin
     (Joint   : Godot.RID;
      Body_A  : Godot.RID;
      Local_A : Godot.Vector3;
      Body_B  : Godot.RID;
      Local_B : Godot.Vector3) is
   begin
      Joint_Make_Pin (Singleton, Joint => Joint, Body_A => Body_A, Local_A => Local_A, Body_B => Body_B,
        Local_B => Local_B);
   end Joint_Make_Pin;

   procedure Pin_Joint_Set_Param
     (Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.PinJointParam;
      Value : Float) is
   begin
      Pin_Joint_Set_Param (Singleton, Joint => Joint, Param => Param, Value => Value);
   end Pin_Joint_Set_Param;

   function Pin_Joint_Get_Param (Joint : Godot.RID; Param : Godot.PhysicsServer3D.PinJointParam) return Float is
   begin
      return Pin_Joint_Get_Param (Singleton, Joint => Joint, Param => Param);
   end Pin_Joint_Get_Param;

   procedure Pin_Joint_Set_Local_A (Joint : Godot.RID; Local_A : Godot.Vector3) is
   begin
      Pin_Joint_Set_Local_A (Singleton, Joint => Joint, Local_A => Local_A);
   end Pin_Joint_Set_Local_A;

   function Pin_Joint_Get_Local_A (Joint : Godot.RID) return Godot.Vector3 is
   begin
      return Pin_Joint_Get_Local_A (Singleton, Joint => Joint);
   end Pin_Joint_Get_Local_A;

   procedure Pin_Joint_Set_Local_B (Joint : Godot.RID; Local_B : Godot.Vector3) is
   begin
      Pin_Joint_Set_Local_B (Singleton, Joint => Joint, Local_B => Local_B);
   end Pin_Joint_Set_Local_B;

   function Pin_Joint_Get_Local_B (Joint : Godot.RID) return Godot.Vector3 is
   begin
      return Pin_Joint_Get_Local_B (Singleton, Joint => Joint);
   end Pin_Joint_Get_Local_B;

   procedure Joint_Make_Hinge
     (Joint   : Godot.RID;
      Body_A  : Godot.RID;
      Hinge_A : Godot.Transform3D;
      Body_B  : Godot.RID;
      Hinge_B : Godot.Transform3D) is
   begin
      Joint_Make_Hinge (Singleton, Joint => Joint, Body_A => Body_A, Hinge_A => Hinge_A, Body_B => Body_B,
        Hinge_B => Hinge_B);
   end Joint_Make_Hinge;

   procedure Hinge_Joint_Set_Param
     (Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.HingeJointParam;
      Value : Float) is
   begin
      Hinge_Joint_Set_Param (Singleton, Joint => Joint, Param => Param, Value => Value);
   end Hinge_Joint_Set_Param;

   function Hinge_Joint_Get_Param (Joint : Godot.RID; Param : Godot.PhysicsServer3D.HingeJointParam) return Float is
   begin
      return Hinge_Joint_Get_Param (Singleton, Joint => Joint, Param => Param);
   end Hinge_Joint_Get_Param;

   procedure Hinge_Joint_Set_Flag
     (Joint   : Godot.RID;
      Flag    : Godot.PhysicsServer3D.HingeJointFlag;
      Enabled : Boolean) is
   begin
      Hinge_Joint_Set_Flag (Singleton, Joint => Joint, Flag => Flag, Enabled => Enabled);
   end Hinge_Joint_Set_Flag;

   function Hinge_Joint_Get_Flag (Joint : Godot.RID; Flag : Godot.PhysicsServer3D.HingeJointFlag) return Boolean is
   begin
      return Hinge_Joint_Get_Flag (Singleton, Joint => Joint, Flag => Flag);
   end Hinge_Joint_Get_Flag;

   procedure Joint_Make_Slider
     (Joint       : Godot.RID;
      Body_A      : Godot.RID;
      Local_Ref_A : Godot.Transform3D;
      Body_B      : Godot.RID;
      Local_Ref_B : Godot.Transform3D) is
   begin
      Joint_Make_Slider (Singleton, Joint => Joint, Body_A => Body_A, Local_Ref_A => Local_Ref_A, Body_B => Body_B,
        Local_Ref_B => Local_Ref_B);
   end Joint_Make_Slider;

   procedure Slider_Joint_Set_Param
     (Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.SliderJointParam;
      Value : Float) is
   begin
      Slider_Joint_Set_Param (Singleton, Joint => Joint, Param => Param, Value => Value);
   end Slider_Joint_Set_Param;

   function Slider_Joint_Get_Param (Joint : Godot.RID; Param : Godot.PhysicsServer3D.SliderJointParam) return Float is
   begin
      return Slider_Joint_Get_Param (Singleton, Joint => Joint, Param => Param);
   end Slider_Joint_Get_Param;

   procedure Joint_Make_Cone_Twist
     (Joint       : Godot.RID;
      Body_A      : Godot.RID;
      Local_Ref_A : Godot.Transform3D;
      Body_B      : Godot.RID;
      Local_Ref_B : Godot.Transform3D) is
   begin
      Joint_Make_Cone_Twist (Singleton, Joint => Joint, Body_A => Body_A, Local_Ref_A => Local_Ref_A, Body_B => Body_B,
        Local_Ref_B => Local_Ref_B);
   end Joint_Make_Cone_Twist;

   procedure Cone_Twist_Joint_Set_Param
     (Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.ConeTwistJointParam;
      Value : Float) is
   begin
      Cone_Twist_Joint_Set_Param (Singleton, Joint => Joint, Param => Param, Value => Value);
   end Cone_Twist_Joint_Set_Param;

   function Cone_Twist_Joint_Get_Param
     (Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.ConeTwistJointParam) return Float is
   begin
      return Cone_Twist_Joint_Get_Param (Singleton, Joint => Joint, Param => Param);
   end Cone_Twist_Joint_Get_Param;

   function Joint_Get_Type (Joint : Godot.RID) return Godot.PhysicsServer3D.JointType is
   begin
      return Joint_Get_Type (Singleton, Joint => Joint);
   end Joint_Get_Type;

   procedure Joint_Set_Solver_Priority (Joint : Godot.RID; Priority : Integer) is
   begin
      Joint_Set_Solver_Priority (Singleton, Joint => Joint, Priority => Priority);
   end Joint_Set_Solver_Priority;

   function Joint_Get_Solver_Priority (Joint : Godot.RID) return Integer is
   begin
      return Joint_Get_Solver_Priority (Singleton, Joint => Joint);
   end Joint_Get_Solver_Priority;

   procedure Joint_Disable_Collisions_Between_Bodies (Joint : Godot.RID; Disable : Boolean) is
   begin
      Joint_Disable_Collisions_Between_Bodies (Singleton, Joint => Joint, Disable => Disable);
   end Joint_Disable_Collisions_Between_Bodies;

   function Joint_Is_Disabled_Collisions_Between_Bodies (Joint : Godot.RID) return Boolean is
   begin
      return Joint_Is_Disabled_Collisions_Between_Bodies (Singleton, Joint => Joint);
   end Joint_Is_Disabled_Collisions_Between_Bodies;

   procedure Joint_Make_Generic_6dof
     (Joint       : Godot.RID;
      Body_A      : Godot.RID;
      Local_Ref_A : Godot.Transform3D;
      Body_B      : Godot.RID;
      Local_Ref_B : Godot.Transform3D) is
   begin
      Joint_Make_Generic_6dof (Singleton, Joint => Joint, Body_A => Body_A, Local_Ref_A => Local_Ref_A,
        Body_B => Body_B, Local_Ref_B => Local_Ref_B);
   end Joint_Make_Generic_6dof;

   procedure Generic_6dof_Joint_Set_Param
     (Joint : Godot.RID;
      Axis  : Godot.Vector3_Axis;
      Param : Godot.PhysicsServer3D.G6DOFJointAxisParam;
      Value : Float) is
   begin
      Generic_6dof_Joint_Set_Param (Singleton, Joint => Joint, Axis => Axis, Param => Param, Value => Value);
   end Generic_6dof_Joint_Set_Param;

   function Generic_6dof_Joint_Get_Param
     (Joint : Godot.RID;
      Axis  : Godot.Vector3_Axis;
      Param : Godot.PhysicsServer3D.G6DOFJointAxisParam) return Float is
   begin
      return Generic_6dof_Joint_Get_Param (Singleton, Joint => Joint, Axis => Axis, Param => Param);
   end Generic_6dof_Joint_Get_Param;

   procedure Generic_6dof_Joint_Set_Flag
     (Joint  : Godot.RID;
      Axis   : Godot.Vector3_Axis;
      Flag   : Godot.PhysicsServer3D.G6DOFJointAxisFlag;
      Enable : Boolean) is
   begin
      Generic_6dof_Joint_Set_Flag (Singleton, Joint => Joint, Axis => Axis, Flag => Flag, Enable => Enable);
   end Generic_6dof_Joint_Set_Flag;

   function Generic_6dof_Joint_Get_Flag
     (Joint : Godot.RID;
      Axis  : Godot.Vector3_Axis;
      Flag  : Godot.PhysicsServer3D.G6DOFJointAxisFlag) return Boolean is
   begin
      return Generic_6dof_Joint_Get_Flag (Singleton, Joint => Joint, Axis => Axis, Flag => Flag);
   end Generic_6dof_Joint_Get_Flag;

   procedure Generic_6dof_Joint_Set_Angular_Target_Rotation (Joint : Godot.RID; Target_Rotation : Godot.Quaternion) is
   begin
      Generic_6dof_Joint_Set_Angular_Target_Rotation (Singleton, Joint => Joint, Target_Rotation => Target_Rotation);
   end Generic_6dof_Joint_Set_Angular_Target_Rotation;

   function Generic_6dof_Joint_Get_Angular_Target_Rotation (Joint : Godot.RID) return Godot.Quaternion is
   begin
      return Generic_6dof_Joint_Get_Angular_Target_Rotation (Singleton, Joint => Joint);
   end Generic_6dof_Joint_Get_Angular_Target_Rotation;

   procedure Free_Rid (Rid_Value : Godot.RID) is
   begin
      Free_Rid (Singleton, Rid_Value => Rid_Value);
   end Free_Rid;

   procedure Set_Active (Active : Boolean) is
   begin
      Set_Active (Singleton, Active => Active);
   end Set_Active;

   function Get_Process_Info (Process_Info : Godot.PhysicsServer3D.ProcessInfo) return Integer is
   begin
      return Get_Process_Info (Singleton, Process_Info => Process_Info);
   end Get_Process_Info;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "PhysicsServer3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("PhysicsServer3D", Godot.PhysicsServer3D.PhysicsServer3D'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.PhysicsServer3D;
