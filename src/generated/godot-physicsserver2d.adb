--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsDirectBodyState2D;
with Godot.PhysicsDirectSpaceState2D;
with Godot.PhysicsTestMotionParameters2D;
with Godot.PhysicsTestMotionResult2D;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.PhysicsServer2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsServer2D.PhysicsServer2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return PhysicsServer2D is
   begin
      return PhysicsServer2D (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "PhysicsServer2D"),
        PhysicsServer2D'Tag, Counted => False, Owned => False));
   end Singleton;

   World_Boundary_Shape_Create_Bind : Runtime.Method_Cache;

   function World_Boundary_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (World_Boundary_Shape_Create_Bind, "PhysicsServer2D", "world_boundary_shape_create", 529393457,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end World_Boundary_Shape_Create;

   Separation_Ray_Shape_Create_Bind : Runtime.Method_Cache;

   function Separation_Ray_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Separation_Ray_Shape_Create_Bind, "PhysicsServer2D", "separation_ray_shape_create", 529393457,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Separation_Ray_Shape_Create;

   Segment_Shape_Create_Bind : Runtime.Method_Cache;

   function Segment_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Segment_Shape_Create_Bind, "PhysicsServer2D", "segment_shape_create", 529393457,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Segment_Shape_Create;

   Circle_Shape_Create_Bind : Runtime.Method_Cache;

   function Circle_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Circle_Shape_Create_Bind, "PhysicsServer2D", "circle_shape_create", 529393457,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Circle_Shape_Create;

   Rectangle_Shape_Create_Bind : Runtime.Method_Cache;

   function Rectangle_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Rectangle_Shape_Create_Bind, "PhysicsServer2D", "rectangle_shape_create", 529393457,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Rectangle_Shape_Create;

   Capsule_Shape_Create_Bind : Runtime.Method_Cache;

   function Capsule_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Capsule_Shape_Create_Bind, "PhysicsServer2D", "capsule_shape_create", 529393457,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Capsule_Shape_Create;

   Convex_Polygon_Shape_Create_Bind : Runtime.Method_Cache;

   function Convex_Polygon_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Convex_Polygon_Shape_Create_Bind, "PhysicsServer2D", "convex_polygon_shape_create", 529393457,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Convex_Polygon_Shape_Create;

   Concave_Polygon_Shape_Create_Bind : Runtime.Method_Cache;

   function Concave_Polygon_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Concave_Polygon_Shape_Create_Bind, "PhysicsServer2D", "concave_polygon_shape_create", 529393457,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Concave_Polygon_Shape_Create;

   Shape_Set_Data_Bind : Runtime.Method_Cache;

   procedure Shape_Set_Data
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Shape : Godot.RID;
      Data  : Godot.Variant) is
      Shape_Argument : aliased constant Godot.RID := Shape;
   begin
      Runtime.Call (Shape_Set_Data_Bind, "PhysicsServer2D", "shape_set_data", 3175752987, Godot.Handle (Self),
         [Shape_Argument'Address, Data.Value.Native'Address], System.Null_Address);
   end Shape_Set_Data;

   Shape_Get_Type_Bind : Runtime.Method_Cache;

   function Shape_Get_Type
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Shape : Godot.RID) return Godot.PhysicsServer2D.ShapeType is
      Shape_Argument : aliased constant Godot.RID := Shape;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shape_Get_Type_Bind, "PhysicsServer2D", "shape_get_type", 1240598777, Godot.Handle (Self),
         [Shape_Argument'Address], Result'Address);
      return Godot.PhysicsServer2D.ShapeType'Enum_Val (Result);
   end Shape_Get_Type;

   Shape_Get_Data_Bind : Runtime.Method_Cache;

   function Shape_Get_Data (Self : Godot.PhysicsServer2D.PhysicsServer2D; Shape : Godot.RID) return Godot.Variant is
      Shape_Argument : aliased constant Godot.RID := Shape;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Shape_Get_Data_Bind, "PhysicsServer2D", "shape_get_data", 4171304767, Godot.Handle (Self),
         [Shape_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Shape_Get_Data;

   Space_Create_Bind : Runtime.Method_Cache;

   function Space_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Space_Create_Bind, "PhysicsServer2D", "space_create", 529393457, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Space_Create;

   Space_Set_Active_Bind : Runtime.Method_Cache;

   procedure Space_Set_Active
     (Self   : Godot.PhysicsServer2D.PhysicsServer2D;
      Space  : Godot.RID;
      Active : Boolean) is
      Space_Argument : aliased constant Godot.RID := Space;
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
   begin
      Runtime.Call (Space_Set_Active_Bind, "PhysicsServer2D", "space_set_active", 1265174801, Godot.Handle (Self),
         [Space_Argument'Address, Active_Argument'Address], System.Null_Address);
   end Space_Set_Active;

   Space_Is_Active_Bind : Runtime.Method_Cache;

   function Space_Is_Active (Self : Godot.PhysicsServer2D.PhysicsServer2D; Space : Godot.RID) return Boolean is
      Space_Argument : aliased constant Godot.RID := Space;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Space_Is_Active_Bind, "PhysicsServer2D", "space_is_active", 4155700596, Godot.Handle (Self),
         [Space_Argument'Address], Result'Address);
      return Result /= 0;
   end Space_Is_Active;

   Space_Set_Param_Bind : Runtime.Method_Cache;

   procedure Space_Set_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Space : Godot.RID;
      Param : Godot.PhysicsServer2D.SpaceParameter;
      Value : Float) is
      Space_Argument : aliased constant Godot.RID := Space;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer2D.SpaceParameter'Enum_Rep (Param);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Space_Set_Param_Bind, "PhysicsServer2D", "space_set_param", 949194586, Godot.Handle (Self),
         [Space_Argument'Address, Param_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Space_Set_Param;

   Space_Get_Param_Bind : Runtime.Method_Cache;

   function Space_Get_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Space : Godot.RID;
      Param : Godot.PhysicsServer2D.SpaceParameter) return Float is
      Space_Argument : aliased constant Godot.RID := Space;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer2D.SpaceParameter'Enum_Rep (Param);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Space_Get_Param_Bind, "PhysicsServer2D", "space_get_param", 874111783, Godot.Handle (Self),
         [Space_Argument'Address, Param_Argument'Address], Result'Address);
      return Float (Result);
   end Space_Get_Param;

   Space_Get_Direct_State_Bind : Runtime.Method_Cache;

   function Space_Get_Direct_State
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Space : Godot.RID) return Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Class is
      Space_Argument : aliased constant Godot.RID := Space;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Space_Get_Direct_State_Bind, "PhysicsServer2D", "space_get_direct_state", 3160173886,
         Godot.Handle (Self), [Space_Argument'Address], Result'Address);
      return Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Class (Runtime.Wrap (Result,
         Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Tag, Counted => False, Owned => True));
   end Space_Get_Direct_State;

   Area_Create_Bind : Runtime.Method_Cache;

   function Area_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Area_Create_Bind, "PhysicsServer2D", "area_create", 529393457, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Area_Create;

   Area_Set_Space_Bind : Runtime.Method_Cache;

   procedure Area_Set_Space
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Area  : Godot.RID;
      Space : Godot.RID) is
      Area_Argument : aliased constant Godot.RID := Area;
      Space_Argument : aliased constant Godot.RID := Space;
   begin
      Runtime.Call (Area_Set_Space_Bind, "PhysicsServer2D", "area_set_space", 395945892, Godot.Handle (Self),
         [Area_Argument'Address, Space_Argument'Address], System.Null_Address);
   end Area_Set_Space;

   Area_Get_Space_Bind : Runtime.Method_Cache;

   function Area_Get_Space (Self : Godot.PhysicsServer2D.PhysicsServer2D; Area : Godot.RID) return Godot.RID is
      Area_Argument : aliased constant Godot.RID := Area;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Area_Get_Space_Bind, "PhysicsServer2D", "area_get_space", 3814569979, Godot.Handle (Self),
         [Area_Argument'Address], Result'Address);
      return Result;
   end Area_Get_Space;

   Area_Add_Shape_Bind : Runtime.Method_Cache;

   procedure Area_Add_Shape
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape     : Godot.RID;
      Transform : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Disabled  : Boolean := False) is
      Area_Argument : aliased constant Godot.RID := Area;
      Shape_Argument : aliased constant Godot.RID := Shape;
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Area_Add_Shape_Bind, "PhysicsServer2D", "area_add_shape", 339056240, Godot.Handle (Self),
         [Area_Argument'Address, Shape_Argument'Address, Transform_Argument'Address, Disabled_Argument'Address],
         System.Null_Address);
   end Area_Add_Shape;

   Area_Set_Shape_Bind : Runtime.Method_Cache;

   procedure Area_Set_Shape
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer;
      Shape     : Godot.RID) is
      Area_Argument : aliased constant Godot.RID := Area;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Shape_Argument : aliased constant Godot.RID := Shape;
   begin
      Runtime.Call (Area_Set_Shape_Bind, "PhysicsServer2D", "area_set_shape", 2310537182, Godot.Handle (Self),
         [Area_Argument'Address, Shape_Idx_Argument'Address, Shape_Argument'Address], System.Null_Address);
   end Area_Set_Shape;

   Area_Set_Shape_Transform_Bind : Runtime.Method_Cache;

   procedure Area_Set_Shape_Transform
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer;
      Transform : Godot.Transform2D) is
      Area_Argument : aliased constant Godot.RID := Area;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Area_Set_Shape_Transform_Bind, "PhysicsServer2D", "area_set_shape_transform", 736082694,
         Godot.Handle (Self), [Area_Argument'Address, Shape_Idx_Argument'Address, Transform_Argument'Address],
         System.Null_Address);
   end Area_Set_Shape_Transform;

   Area_Set_Shape_Disabled_Bind : Runtime.Method_Cache;

   procedure Area_Set_Shape_Disabled
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer;
      Disabled  : Boolean) is
      Area_Argument : aliased constant Godot.RID := Area;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Area_Set_Shape_Disabled_Bind, "PhysicsServer2D", "area_set_shape_disabled", 2658558584,
         Godot.Handle (Self), [Area_Argument'Address, Shape_Idx_Argument'Address, Disabled_Argument'Address],
         System.Null_Address);
   end Area_Set_Shape_Disabled;

   Area_Get_Shape_Count_Bind : Runtime.Method_Cache;

   function Area_Get_Shape_Count (Self : Godot.PhysicsServer2D.PhysicsServer2D; Area : Godot.RID) return Integer is
      Area_Argument : aliased constant Godot.RID := Area;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Area_Get_Shape_Count_Bind, "PhysicsServer2D", "area_get_shape_count", 2198884583,
         Godot.Handle (Self), [Area_Argument'Address], Result'Address);
      return Integer (Result);
   end Area_Get_Shape_Count;

   Area_Get_Shape_Bind : Runtime.Method_Cache;

   function Area_Get_Shape
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer) return Godot.RID is
      Area_Argument : aliased constant Godot.RID := Area;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Area_Get_Shape_Bind, "PhysicsServer2D", "area_get_shape", 1066463050, Godot.Handle (Self),
         [Area_Argument'Address, Shape_Idx_Argument'Address], Result'Address);
      return Result;
   end Area_Get_Shape;

   Area_Get_Shape_Transform_Bind : Runtime.Method_Cache;

   function Area_Get_Shape_Transform
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer) return Godot.Transform2D is
      Area_Argument : aliased constant Godot.RID := Area;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Area_Get_Shape_Transform_Bind, "PhysicsServer2D", "area_get_shape_transform", 1324854622,
         Godot.Handle (Self), [Area_Argument'Address, Shape_Idx_Argument'Address], Result'Address);
      return Result;
   end Area_Get_Shape_Transform;

   Area_Remove_Shape_Bind : Runtime.Method_Cache;

   procedure Area_Remove_Shape
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer) is
      Area_Argument : aliased constant Godot.RID := Area;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
   begin
      Runtime.Call (Area_Remove_Shape_Bind, "PhysicsServer2D", "area_remove_shape", 3411492887, Godot.Handle (Self),
         [Area_Argument'Address, Shape_Idx_Argument'Address], System.Null_Address);
   end Area_Remove_Shape;

   Area_Clear_Shapes_Bind : Runtime.Method_Cache;

   procedure Area_Clear_Shapes (Self : Godot.PhysicsServer2D.PhysicsServer2D; Area : Godot.RID) is
      Area_Argument : aliased constant Godot.RID := Area;
   begin
      Runtime.Call (Area_Clear_Shapes_Bind, "PhysicsServer2D", "area_clear_shapes", 2722037293, Godot.Handle (Self),
         [Area_Argument'Address], System.Null_Address);
   end Area_Clear_Shapes;

   Area_Set_Collision_Layer_Bind : Runtime.Method_Cache;

   procedure Area_Set_Collision_Layer
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Area  : Godot.RID;
      Layer : Interfaces.Unsigned_32) is
      Area_Argument : aliased constant Godot.RID := Area;
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Area_Set_Collision_Layer_Bind, "PhysicsServer2D", "area_set_collision_layer", 3411492887,
         Godot.Handle (Self), [Area_Argument'Address, Layer_Argument'Address], System.Null_Address);
   end Area_Set_Collision_Layer;

   Area_Get_Collision_Layer_Bind : Runtime.Method_Cache;

   function Area_Get_Collision_Layer
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID) return Interfaces.Unsigned_32 is
      Area_Argument : aliased constant Godot.RID := Area;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Area_Get_Collision_Layer_Bind, "PhysicsServer2D", "area_get_collision_layer", 2198884583,
         Godot.Handle (Self), [Area_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Area_Get_Collision_Layer;

   Area_Set_Collision_Mask_Bind : Runtime.Method_Cache;

   procedure Area_Set_Collision_Mask
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID;
      Mask : Interfaces.Unsigned_32) is
      Area_Argument : aliased constant Godot.RID := Area;
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Area_Set_Collision_Mask_Bind, "PhysicsServer2D", "area_set_collision_mask", 3411492887,
         Godot.Handle (Self), [Area_Argument'Address, Mask_Argument'Address], System.Null_Address);
   end Area_Set_Collision_Mask;

   Area_Get_Collision_Mask_Bind : Runtime.Method_Cache;

   function Area_Get_Collision_Mask
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID) return Interfaces.Unsigned_32 is
      Area_Argument : aliased constant Godot.RID := Area;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Area_Get_Collision_Mask_Bind, "PhysicsServer2D", "area_get_collision_mask", 2198884583,
         Godot.Handle (Self), [Area_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Area_Get_Collision_Mask;

   Area_Set_Param_Bind : Runtime.Method_Cache;

   procedure Area_Set_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Area  : Godot.RID;
      Param : Godot.PhysicsServer2D.AreaParameter;
      Value : Godot.Variant) is
      Area_Argument : aliased constant Godot.RID := Area;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer2D.AreaParameter'Enum_Rep (Param);
   begin
      Runtime.Call (Area_Set_Param_Bind, "PhysicsServer2D", "area_set_param", 1257146028, Godot.Handle (Self),
         [Area_Argument'Address, Param_Argument'Address, Value.Value.Native'Address], System.Null_Address);
   end Area_Set_Param;

   Area_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Area_Set_Transform
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Transform : Godot.Transform2D) is
      Area_Argument : aliased constant Godot.RID := Area;
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Area_Set_Transform_Bind, "PhysicsServer2D", "area_set_transform", 1246044741, Godot.Handle (Self),
         [Area_Argument'Address, Transform_Argument'Address], System.Null_Address);
   end Area_Set_Transform;

   Area_Get_Param_Bind : Runtime.Method_Cache;

   function Area_Get_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Area  : Godot.RID;
      Param : Godot.PhysicsServer2D.AreaParameter) return Godot.Variant is
      Area_Argument : aliased constant Godot.RID := Area;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer2D.AreaParameter'Enum_Rep (Param);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Area_Get_Param_Bind, "PhysicsServer2D", "area_get_param", 3047435120, Godot.Handle (Self),
         [Area_Argument'Address, Param_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Area_Get_Param;

   Area_Get_Transform_Bind : Runtime.Method_Cache;

   function Area_Get_Transform
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID) return Godot.Transform2D is
      Area_Argument : aliased constant Godot.RID := Area;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Area_Get_Transform_Bind, "PhysicsServer2D", "area_get_transform", 213527486, Godot.Handle (Self),
         [Area_Argument'Address], Result'Address);
      return Result;
   end Area_Get_Transform;

   Area_Attach_Object_Instance_Id_Bind : Runtime.Method_Cache;

   procedure Area_Attach_Object_Instance_Id
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID;
      Id   : Interfaces.Unsigned_64) is
      Area_Argument : aliased constant Godot.RID := Area;
      Id_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Id);
   begin
      Runtime.Call (Area_Attach_Object_Instance_Id_Bind, "PhysicsServer2D", "area_attach_object_instance_id",
         3411492887, Godot.Handle (Self), [Area_Argument'Address, Id_Argument'Address], System.Null_Address);
   end Area_Attach_Object_Instance_Id;

   Area_Get_Object_Instance_Id_Bind : Runtime.Method_Cache;

   function Area_Get_Object_Instance_Id
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID) return Interfaces.Unsigned_64 is
      Area_Argument : aliased constant Godot.RID := Area;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Area_Get_Object_Instance_Id_Bind, "PhysicsServer2D", "area_get_object_instance_id", 2198884583,
         Godot.Handle (Self), [Area_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Area_Get_Object_Instance_Id;

   Area_Attach_Canvas_Instance_Id_Bind : Runtime.Method_Cache;

   procedure Area_Attach_Canvas_Instance_Id
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID;
      Id   : Interfaces.Unsigned_64) is
      Area_Argument : aliased constant Godot.RID := Area;
      Id_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Id);
   begin
      Runtime.Call (Area_Attach_Canvas_Instance_Id_Bind, "PhysicsServer2D", "area_attach_canvas_instance_id",
         3411492887, Godot.Handle (Self), [Area_Argument'Address, Id_Argument'Address], System.Null_Address);
   end Area_Attach_Canvas_Instance_Id;

   Area_Get_Canvas_Instance_Id_Bind : Runtime.Method_Cache;

   function Area_Get_Canvas_Instance_Id
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID) return Interfaces.Unsigned_64 is
      Area_Argument : aliased constant Godot.RID := Area;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Area_Get_Canvas_Instance_Id_Bind, "PhysicsServer2D", "area_get_canvas_instance_id", 2198884583,
         Godot.Handle (Self), [Area_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Area_Get_Canvas_Instance_Id;

   Area_Set_Monitor_Callback_Bind : Runtime.Method_Cache;

   procedure Area_Set_Monitor_Callback
     (Self     : Godot.PhysicsServer2D.PhysicsServer2D;
      Area     : Godot.RID;
      Callback : Godot.Callable) is
      Area_Argument : aliased constant Godot.RID := Area;
   begin
      Runtime.Call (Area_Set_Monitor_Callback_Bind, "PhysicsServer2D", "area_set_monitor_callback", 3379118538,
         Godot.Handle (Self), [Area_Argument'Address, Callback.Value.Native'Address], System.Null_Address);
   end Area_Set_Monitor_Callback;

   Area_Set_Area_Monitor_Callback_Bind : Runtime.Method_Cache;

   procedure Area_Set_Area_Monitor_Callback
     (Self     : Godot.PhysicsServer2D.PhysicsServer2D;
      Area     : Godot.RID;
      Callback : Godot.Callable) is
      Area_Argument : aliased constant Godot.RID := Area;
   begin
      Runtime.Call (Area_Set_Area_Monitor_Callback_Bind, "PhysicsServer2D", "area_set_area_monitor_callback",
         3379118538, Godot.Handle (Self), [Area_Argument'Address, Callback.Value.Native'Address], System.Null_Address);
   end Area_Set_Area_Monitor_Callback;

   Area_Set_Monitorable_Bind : Runtime.Method_Cache;

   procedure Area_Set_Monitorable
     (Self        : Godot.PhysicsServer2D.PhysicsServer2D;
      Area        : Godot.RID;
      Monitorable : Boolean) is
      Area_Argument : aliased constant Godot.RID := Area;
      Monitorable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Monitorable);
   begin
      Runtime.Call (Area_Set_Monitorable_Bind, "PhysicsServer2D", "area_set_monitorable", 1265174801,
         Godot.Handle (Self), [Area_Argument'Address, Monitorable_Argument'Address], System.Null_Address);
   end Area_Set_Monitorable;

   Body_Create_Bind : Runtime.Method_Cache;

   function Body_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Body_Create_Bind, "PhysicsServer2D", "body_create", 529393457, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Body_Create;

   Body_Set_Space_Bind : Runtime.Method_Cache;

   procedure Body_Set_Space
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Space      : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Space_Argument : aliased constant Godot.RID := Space;
   begin
      Runtime.Call (Body_Set_Space_Bind, "PhysicsServer2D", "body_set_space", 395945892, Godot.Handle (Self),
         [Body_Value_Argument'Address, Space_Argument'Address], System.Null_Address);
   end Body_Set_Space;

   Body_Get_Space_Bind : Runtime.Method_Cache;

   function Body_Get_Space (Self : Godot.PhysicsServer2D.PhysicsServer2D; Body_Value : Godot.RID) return Godot.RID is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Body_Get_Space_Bind, "PhysicsServer2D", "body_get_space", 3814569979, Godot.Handle (Self),
         [Body_Value_Argument'Address], Result'Address);
      return Result;
   end Body_Get_Space;

   Body_Set_Mode_Bind : Runtime.Method_Cache;

   procedure Body_Set_Mode
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Mode       : Godot.PhysicsServer2D.BodyMode) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer2D.BodyMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Body_Set_Mode_Bind, "PhysicsServer2D", "body_set_mode", 1658067650, Godot.Handle (Self),
         [Body_Value_Argument'Address, Mode_Argument'Address], System.Null_Address);
   end Body_Set_Mode;

   Body_Get_Mode_Bind : Runtime.Method_Cache;

   function Body_Get_Mode
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Godot.PhysicsServer2D.BodyMode is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Body_Get_Mode_Bind, "PhysicsServer2D", "body_get_mode", 3261702585, Godot.Handle (Self),
         [Body_Value_Argument'Address], Result'Address);
      return Godot.PhysicsServer2D.BodyMode'Enum_Val (Result);
   end Body_Get_Mode;

   Body_Add_Shape_Bind : Runtime.Method_Cache;

   procedure Body_Add_Shape
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape      : Godot.RID;
      Transform  : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Disabled   : Boolean := False) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Shape_Argument : aliased constant Godot.RID := Shape;
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Body_Add_Shape_Bind, "PhysicsServer2D", "body_add_shape", 339056240, Godot.Handle (Self),
         [Body_Value_Argument'Address, Shape_Argument'Address, Transform_Argument'Address, Disabled_Argument'Address],
         System.Null_Address);
   end Body_Add_Shape;

   Body_Set_Shape_Bind : Runtime.Method_Cache;

   procedure Body_Set_Shape
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Shape      : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Shape_Argument : aliased constant Godot.RID := Shape;
   begin
      Runtime.Call (Body_Set_Shape_Bind, "PhysicsServer2D", "body_set_shape", 2310537182, Godot.Handle (Self),
         [Body_Value_Argument'Address, Shape_Idx_Argument'Address, Shape_Argument'Address], System.Null_Address);
   end Body_Set_Shape;

   Body_Set_Shape_Transform_Bind : Runtime.Method_Cache;

   procedure Body_Set_Shape_Transform
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Transform  : Godot.Transform2D) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Body_Set_Shape_Transform_Bind, "PhysicsServer2D", "body_set_shape_transform", 736082694,
         Godot.Handle (Self), [Body_Value_Argument'Address, Shape_Idx_Argument'Address, Transform_Argument'Address],
         System.Null_Address);
   end Body_Set_Shape_Transform;

   Body_Get_Shape_Count_Bind : Runtime.Method_Cache;

   function Body_Get_Shape_Count
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Integer is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Body_Get_Shape_Count_Bind, "PhysicsServer2D", "body_get_shape_count", 2198884583,
         Godot.Handle (Self), [Body_Value_Argument'Address], Result'Address);
      return Integer (Result);
   end Body_Get_Shape_Count;

   Body_Get_Shape_Bind : Runtime.Method_Cache;

   function Body_Get_Shape
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer) return Godot.RID is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Body_Get_Shape_Bind, "PhysicsServer2D", "body_get_shape", 1066463050, Godot.Handle (Self),
         [Body_Value_Argument'Address, Shape_Idx_Argument'Address], Result'Address);
      return Result;
   end Body_Get_Shape;

   Body_Get_Shape_Transform_Bind : Runtime.Method_Cache;

   function Body_Get_Shape_Transform
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer) return Godot.Transform2D is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Body_Get_Shape_Transform_Bind, "PhysicsServer2D", "body_get_shape_transform", 1324854622,
         Godot.Handle (Self), [Body_Value_Argument'Address, Shape_Idx_Argument'Address], Result'Address);
      return Result;
   end Body_Get_Shape_Transform;

   Body_Remove_Shape_Bind : Runtime.Method_Cache;

   procedure Body_Remove_Shape
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
   begin
      Runtime.Call (Body_Remove_Shape_Bind, "PhysicsServer2D", "body_remove_shape", 3411492887, Godot.Handle (Self),
         [Body_Value_Argument'Address, Shape_Idx_Argument'Address], System.Null_Address);
   end Body_Remove_Shape;

   Body_Clear_Shapes_Bind : Runtime.Method_Cache;

   procedure Body_Clear_Shapes (Self : Godot.PhysicsServer2D.PhysicsServer2D; Body_Value : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
   begin
      Runtime.Call (Body_Clear_Shapes_Bind, "PhysicsServer2D", "body_clear_shapes", 2722037293, Godot.Handle (Self),
         [Body_Value_Argument'Address], System.Null_Address);
   end Body_Clear_Shapes;

   Body_Set_Shape_Disabled_Bind : Runtime.Method_Cache;

   procedure Body_Set_Shape_Disabled
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Disabled   : Boolean) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Body_Set_Shape_Disabled_Bind, "PhysicsServer2D", "body_set_shape_disabled", 2658558584,
         Godot.Handle (Self), [Body_Value_Argument'Address, Shape_Idx_Argument'Address, Disabled_Argument'Address],
         System.Null_Address);
   end Body_Set_Shape_Disabled;

   Body_Set_Shape_As_One_Way_Collision_Bind : Runtime.Method_Cache;

   procedure Body_Set_Shape_As_One_Way_Collision
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Enable     : Boolean;
      Margin     : Float;
      Direction  : Godot.Vector2 := Godot.Vector2'(0.0, 1.0)) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Idx);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
      Margin_Argument : aliased constant Long_Float := Long_Float (Margin);
      Direction_Argument : aliased constant Godot.Vector2 := Direction;
   begin
      Runtime.Call (Body_Set_Shape_As_One_Way_Collision_Bind, "PhysicsServer2D",
         "body_set_shape_as_one_way_collision", 2389283141, Godot.Handle (Self), [Body_Value_Argument'Address,
         Shape_Idx_Argument'Address, Enable_Argument'Address, Margin_Argument'Address, Direction_Argument'Address],
         System.Null_Address);
   end Body_Set_Shape_As_One_Way_Collision;

   Body_Attach_Object_Instance_Id_Bind : Runtime.Method_Cache;

   procedure Body_Attach_Object_Instance_Id
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Id         : Interfaces.Unsigned_64) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Id_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Id);
   begin
      Runtime.Call (Body_Attach_Object_Instance_Id_Bind, "PhysicsServer2D", "body_attach_object_instance_id",
         3411492887, Godot.Handle (Self), [Body_Value_Argument'Address, Id_Argument'Address], System.Null_Address);
   end Body_Attach_Object_Instance_Id;

   Body_Get_Object_Instance_Id_Bind : Runtime.Method_Cache;

   function Body_Get_Object_Instance_Id
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_64 is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Body_Get_Object_Instance_Id_Bind, "PhysicsServer2D", "body_get_object_instance_id", 2198884583,
         Godot.Handle (Self), [Body_Value_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Body_Get_Object_Instance_Id;

   Body_Attach_Canvas_Instance_Id_Bind : Runtime.Method_Cache;

   procedure Body_Attach_Canvas_Instance_Id
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Id         : Interfaces.Unsigned_64) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Id_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Id);
   begin
      Runtime.Call (Body_Attach_Canvas_Instance_Id_Bind, "PhysicsServer2D", "body_attach_canvas_instance_id",
         3411492887, Godot.Handle (Self), [Body_Value_Argument'Address, Id_Argument'Address], System.Null_Address);
   end Body_Attach_Canvas_Instance_Id;

   Body_Get_Canvas_Instance_Id_Bind : Runtime.Method_Cache;

   function Body_Get_Canvas_Instance_Id
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_64 is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Body_Get_Canvas_Instance_Id_Bind, "PhysicsServer2D", "body_get_canvas_instance_id", 2198884583,
         Godot.Handle (Self), [Body_Value_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Body_Get_Canvas_Instance_Id;

   Body_Set_Continuous_Collision_Detection_Mode_Bind : Runtime.Method_Cache;

   procedure Body_Set_Continuous_Collision_Detection_Mode
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Mode       : Godot.PhysicsServer2D.CCDMode) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer2D.CCDMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Body_Set_Continuous_Collision_Detection_Mode_Bind, "PhysicsServer2D",
         "body_set_continuous_collision_detection_mode", 1882257015, Godot.Handle (Self),
         [Body_Value_Argument'Address, Mode_Argument'Address], System.Null_Address);
   end Body_Set_Continuous_Collision_Detection_Mode;

   Body_Get_Continuous_Collision_Detection_Mode_Bind : Runtime.Method_Cache;

   function Body_Get_Continuous_Collision_Detection_Mode
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Godot.PhysicsServer2D.CCDMode is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Body_Get_Continuous_Collision_Detection_Mode_Bind, "PhysicsServer2D",
         "body_get_continuous_collision_detection_mode", 2661282217, Godot.Handle (Self),
         [Body_Value_Argument'Address], Result'Address);
      return Godot.PhysicsServer2D.CCDMode'Enum_Val (Result);
   end Body_Get_Continuous_Collision_Detection_Mode;

   Body_Set_Collision_Layer_Bind : Runtime.Method_Cache;

   procedure Body_Set_Collision_Layer
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Layer      : Interfaces.Unsigned_32) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Body_Set_Collision_Layer_Bind, "PhysicsServer2D", "body_set_collision_layer", 3411492887,
         Godot.Handle (Self), [Body_Value_Argument'Address, Layer_Argument'Address], System.Null_Address);
   end Body_Set_Collision_Layer;

   Body_Get_Collision_Layer_Bind : Runtime.Method_Cache;

   function Body_Get_Collision_Layer
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32 is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Body_Get_Collision_Layer_Bind, "PhysicsServer2D", "body_get_collision_layer", 2198884583,
         Godot.Handle (Self), [Body_Value_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Body_Get_Collision_Layer;

   Body_Set_Collision_Mask_Bind : Runtime.Method_Cache;

   procedure Body_Set_Collision_Mask
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Mask       : Interfaces.Unsigned_32) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Body_Set_Collision_Mask_Bind, "PhysicsServer2D", "body_set_collision_mask", 3411492887,
         Godot.Handle (Self), [Body_Value_Argument'Address, Mask_Argument'Address], System.Null_Address);
   end Body_Set_Collision_Mask;

   Body_Get_Collision_Mask_Bind : Runtime.Method_Cache;

   function Body_Get_Collision_Mask
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32 is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Body_Get_Collision_Mask_Bind, "PhysicsServer2D", "body_get_collision_mask", 2198884583,
         Godot.Handle (Self), [Body_Value_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Body_Get_Collision_Mask;

   Body_Set_Collision_Priority_Bind : Runtime.Method_Cache;

   procedure Body_Set_Collision_Priority
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Priority   : Float) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Priority_Argument : aliased constant Long_Float := Long_Float (Priority);
   begin
      Runtime.Call (Body_Set_Collision_Priority_Bind, "PhysicsServer2D", "body_set_collision_priority", 1794382983,
         Godot.Handle (Self), [Body_Value_Argument'Address, Priority_Argument'Address], System.Null_Address);
   end Body_Set_Collision_Priority;

   Body_Get_Collision_Priority_Bind : Runtime.Method_Cache;

   function Body_Get_Collision_Priority
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Float is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Body_Get_Collision_Priority_Bind, "PhysicsServer2D", "body_get_collision_priority", 866169185,
         Godot.Handle (Self), [Body_Value_Argument'Address], Result'Address);
      return Float (Result);
   end Body_Get_Collision_Priority;

   Body_Set_Param_Bind : Runtime.Method_Cache;

   procedure Body_Set_Param
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Param      : Godot.PhysicsServer2D.BodyParameter;
      Value      : Godot.Variant) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer2D.BodyParameter'Enum_Rep (Param);
   begin
      Runtime.Call (Body_Set_Param_Bind, "PhysicsServer2D", "body_set_param", 2715630609, Godot.Handle (Self),
         [Body_Value_Argument'Address, Param_Argument'Address, Value.Value.Native'Address], System.Null_Address);
   end Body_Set_Param;

   Body_Get_Param_Bind : Runtime.Method_Cache;

   function Body_Get_Param
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Param      : Godot.PhysicsServer2D.BodyParameter) return Godot.Variant is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer2D.BodyParameter'Enum_Rep (Param);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Body_Get_Param_Bind, "PhysicsServer2D", "body_get_param", 3208033526, Godot.Handle (Self),
         [Body_Value_Argument'Address, Param_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Body_Get_Param;

   Body_Reset_Mass_Properties_Bind : Runtime.Method_Cache;

   procedure Body_Reset_Mass_Properties (Self : Godot.PhysicsServer2D.PhysicsServer2D; Body_Value : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
   begin
      Runtime.Call (Body_Reset_Mass_Properties_Bind, "PhysicsServer2D", "body_reset_mass_properties", 2722037293,
         Godot.Handle (Self), [Body_Value_Argument'Address], System.Null_Address);
   end Body_Reset_Mass_Properties;

   Body_Set_State_Bind : Runtime.Method_Cache;

   procedure Body_Set_State
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      State      : Godot.PhysicsServer2D.BodyState;
      Value      : Godot.Variant) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      State_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer2D.BodyState'Enum_Rep (State);
   begin
      Runtime.Call (Body_Set_State_Bind, "PhysicsServer2D", "body_set_state", 1706355209, Godot.Handle (Self),
         [Body_Value_Argument'Address, State_Argument'Address, Value.Value.Native'Address], System.Null_Address);
   end Body_Set_State;

   Body_Get_State_Bind : Runtime.Method_Cache;

   function Body_Get_State
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      State      : Godot.PhysicsServer2D.BodyState) return Godot.Variant is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      State_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer2D.BodyState'Enum_Rep (State);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Body_Get_State_Bind, "PhysicsServer2D", "body_get_state", 4036367961, Godot.Handle (Self),
         [Body_Value_Argument'Address, State_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Body_Get_State;

   Body_Apply_Central_Impulse_Bind : Runtime.Method_Cache;

   procedure Body_Apply_Central_Impulse
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector2) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Impulse_Argument : aliased constant Godot.Vector2 := Impulse;
   begin
      Runtime.Call (Body_Apply_Central_Impulse_Bind, "PhysicsServer2D", "body_apply_central_impulse", 3201125042,
         Godot.Handle (Self), [Body_Value_Argument'Address, Impulse_Argument'Address], System.Null_Address);
   end Body_Apply_Central_Impulse;

   Body_Apply_Torque_Impulse_Bind : Runtime.Method_Cache;

   procedure Body_Apply_Torque_Impulse
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Impulse    : Float) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Impulse_Argument : aliased constant Long_Float := Long_Float (Impulse);
   begin
      Runtime.Call (Body_Apply_Torque_Impulse_Bind, "PhysicsServer2D", "body_apply_torque_impulse", 1794382983,
         Godot.Handle (Self), [Body_Value_Argument'Address, Impulse_Argument'Address], System.Null_Address);
   end Body_Apply_Torque_Impulse;

   Body_Apply_Impulse_Bind : Runtime.Method_Cache;

   procedure Body_Apply_Impulse
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector2;
      Position   : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Impulse_Argument : aliased constant Godot.Vector2 := Impulse;
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Body_Apply_Impulse_Bind, "PhysicsServer2D", "body_apply_impulse", 205485391, Godot.Handle (Self),
         [Body_Value_Argument'Address, Impulse_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Body_Apply_Impulse;

   Body_Apply_Central_Force_Bind : Runtime.Method_Cache;

   procedure Body_Apply_Central_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector2) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Force_Argument : aliased constant Godot.Vector2 := Force;
   begin
      Runtime.Call (Body_Apply_Central_Force_Bind, "PhysicsServer2D", "body_apply_central_force", 3201125042,
         Godot.Handle (Self), [Body_Value_Argument'Address, Force_Argument'Address], System.Null_Address);
   end Body_Apply_Central_Force;

   Body_Apply_Force_Bind : Runtime.Method_Cache;

   procedure Body_Apply_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector2;
      Position   : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Force_Argument : aliased constant Godot.Vector2 := Force;
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Body_Apply_Force_Bind, "PhysicsServer2D", "body_apply_force", 205485391, Godot.Handle (Self),
         [Body_Value_Argument'Address, Force_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Body_Apply_Force;

   Body_Apply_Torque_Bind : Runtime.Method_Cache;

   procedure Body_Apply_Torque
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Torque     : Float) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Torque_Argument : aliased constant Long_Float := Long_Float (Torque);
   begin
      Runtime.Call (Body_Apply_Torque_Bind, "PhysicsServer2D", "body_apply_torque", 1794382983, Godot.Handle (Self),
         [Body_Value_Argument'Address, Torque_Argument'Address], System.Null_Address);
   end Body_Apply_Torque;

   Body_Add_Constant_Central_Force_Bind : Runtime.Method_Cache;

   procedure Body_Add_Constant_Central_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector2) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Force_Argument : aliased constant Godot.Vector2 := Force;
   begin
      Runtime.Call (Body_Add_Constant_Central_Force_Bind, "PhysicsServer2D", "body_add_constant_central_force",
         3201125042, Godot.Handle (Self), [Body_Value_Argument'Address, Force_Argument'Address], System.Null_Address);
   end Body_Add_Constant_Central_Force;

   Body_Add_Constant_Force_Bind : Runtime.Method_Cache;

   procedure Body_Add_Constant_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector2;
      Position   : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Force_Argument : aliased constant Godot.Vector2 := Force;
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Body_Add_Constant_Force_Bind, "PhysicsServer2D", "body_add_constant_force", 205485391,
         Godot.Handle (Self), [Body_Value_Argument'Address, Force_Argument'Address, Position_Argument'Address],
         System.Null_Address);
   end Body_Add_Constant_Force;

   Body_Add_Constant_Torque_Bind : Runtime.Method_Cache;

   procedure Body_Add_Constant_Torque
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Torque     : Float) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Torque_Argument : aliased constant Long_Float := Long_Float (Torque);
   begin
      Runtime.Call (Body_Add_Constant_Torque_Bind, "PhysicsServer2D", "body_add_constant_torque", 1794382983,
         Godot.Handle (Self), [Body_Value_Argument'Address, Torque_Argument'Address], System.Null_Address);
   end Body_Add_Constant_Torque;

   Body_Set_Constant_Force_Bind : Runtime.Method_Cache;

   procedure Body_Set_Constant_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector2) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Force_Argument : aliased constant Godot.Vector2 := Force;
   begin
      Runtime.Call (Body_Set_Constant_Force_Bind, "PhysicsServer2D", "body_set_constant_force", 3201125042,
         Godot.Handle (Self), [Body_Value_Argument'Address, Force_Argument'Address], System.Null_Address);
   end Body_Set_Constant_Force;

   Body_Get_Constant_Force_Bind : Runtime.Method_Cache;

   function Body_Get_Constant_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Godot.Vector2 is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Body_Get_Constant_Force_Bind, "PhysicsServer2D", "body_get_constant_force", 2440833711,
         Godot.Handle (Self), [Body_Value_Argument'Address], Result'Address);
      return Result;
   end Body_Get_Constant_Force;

   Body_Set_Constant_Torque_Bind : Runtime.Method_Cache;

   procedure Body_Set_Constant_Torque
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Torque     : Float) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Torque_Argument : aliased constant Long_Float := Long_Float (Torque);
   begin
      Runtime.Call (Body_Set_Constant_Torque_Bind, "PhysicsServer2D", "body_set_constant_torque", 1794382983,
         Godot.Handle (Self), [Body_Value_Argument'Address, Torque_Argument'Address], System.Null_Address);
   end Body_Set_Constant_Torque;

   Body_Get_Constant_Torque_Bind : Runtime.Method_Cache;

   function Body_Get_Constant_Torque
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Float is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Body_Get_Constant_Torque_Bind, "PhysicsServer2D", "body_get_constant_torque", 866169185,
         Godot.Handle (Self), [Body_Value_Argument'Address], Result'Address);
      return Float (Result);
   end Body_Get_Constant_Torque;

   Body_Set_Axis_Velocity_Bind : Runtime.Method_Cache;

   procedure Body_Set_Axis_Velocity
     (Self          : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value    : Godot.RID;
      Axis_Velocity : Godot.Vector2) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Axis_Velocity_Argument : aliased constant Godot.Vector2 := Axis_Velocity;
   begin
      Runtime.Call (Body_Set_Axis_Velocity_Bind, "PhysicsServer2D", "body_set_axis_velocity", 3201125042,
         Godot.Handle (Self), [Body_Value_Argument'Address, Axis_Velocity_Argument'Address], System.Null_Address);
   end Body_Set_Axis_Velocity;

   Body_Add_Collision_Exception_Bind : Runtime.Method_Cache;

   procedure Body_Add_Collision_Exception
     (Self          : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value    : Godot.RID;
      Excepted_Body : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Excepted_Body_Argument : aliased constant Godot.RID := Excepted_Body;
   begin
      Runtime.Call (Body_Add_Collision_Exception_Bind, "PhysicsServer2D", "body_add_collision_exception", 395945892,
         Godot.Handle (Self), [Body_Value_Argument'Address, Excepted_Body_Argument'Address], System.Null_Address);
   end Body_Add_Collision_Exception;

   Body_Remove_Collision_Exception_Bind : Runtime.Method_Cache;

   procedure Body_Remove_Collision_Exception
     (Self          : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value    : Godot.RID;
      Excepted_Body : Godot.RID) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Excepted_Body_Argument : aliased constant Godot.RID := Excepted_Body;
   begin
      Runtime.Call (Body_Remove_Collision_Exception_Bind, "PhysicsServer2D", "body_remove_collision_exception",
         395945892, Godot.Handle (Self), [Body_Value_Argument'Address, Excepted_Body_Argument'Address],
         System.Null_Address);
   end Body_Remove_Collision_Exception;

   Body_Set_Max_Contacts_Reported_Bind : Runtime.Method_Cache;

   procedure Body_Set_Max_Contacts_Reported
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Amount     : Integer) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Body_Set_Max_Contacts_Reported_Bind, "PhysicsServer2D", "body_set_max_contacts_reported",
         3411492887, Godot.Handle (Self), [Body_Value_Argument'Address, Amount_Argument'Address], System.Null_Address);
   end Body_Set_Max_Contacts_Reported;

   Body_Get_Max_Contacts_Reported_Bind : Runtime.Method_Cache;

   function Body_Get_Max_Contacts_Reported
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Integer is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Body_Get_Max_Contacts_Reported_Bind, "PhysicsServer2D", "body_get_max_contacts_reported",
         2198884583, Godot.Handle (Self), [Body_Value_Argument'Address], Result'Address);
      return Integer (Result);
   end Body_Get_Max_Contacts_Reported;

   Body_Set_Omit_Force_Integration_Bind : Runtime.Method_Cache;

   procedure Body_Set_Omit_Force_Integration
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Enable     : Boolean) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Body_Set_Omit_Force_Integration_Bind, "PhysicsServer2D", "body_set_omit_force_integration",
         1265174801, Godot.Handle (Self), [Body_Value_Argument'Address, Enable_Argument'Address], System.Null_Address);
   end Body_Set_Omit_Force_Integration;

   Body_Is_Omitting_Force_Integration_Bind : Runtime.Method_Cache;

   function Body_Is_Omitting_Force_Integration
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Boolean is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Body_Is_Omitting_Force_Integration_Bind, "PhysicsServer2D", "body_is_omitting_force_integration",
         4155700596, Godot.Handle (Self), [Body_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Body_Is_Omitting_Force_Integration;

   Body_Set_State_Sync_Callback_Bind : Runtime.Method_Cache;

   procedure Body_Set_State_Sync_Callback
     (Self           : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value     : Godot.RID;
      Callable_Value : Godot.Callable) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
   begin
      Runtime.Call (Body_Set_State_Sync_Callback_Bind, "PhysicsServer2D", "body_set_state_sync_callback", 3379118538,
         Godot.Handle (Self), [Body_Value_Argument'Address, Callable_Value.Value.Native'Address], System.Null_Address);
   end Body_Set_State_Sync_Callback;

   Body_Set_Force_Integration_Callback_Bind : Runtime.Method_Cache;

   procedure Body_Set_Force_Integration_Callback
     (Self           : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value     : Godot.RID;
      Callable_Value : Godot.Callable;
      Userdata       : Godot.Variant := Godot.NIL) is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
   begin
      Runtime.Call (Body_Set_Force_Integration_Callback_Bind, "PhysicsServer2D",
         "body_set_force_integration_callback", 3059434249, Godot.Handle (Self), [Body_Value_Argument'Address,
         Callable_Value.Value.Native'Address, Userdata.Value.Native'Address], System.Null_Address);
   end Body_Set_Force_Integration_Callback;

   Body_Test_Motion_Bind : Runtime.Method_Cache;

   function Body_Test_Motion
     (Self         : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value   : Godot.RID;
      Parameters   : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D'Class;
      Result_Value : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D'Class) return Boolean is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Body_Test_Motion_Bind, "PhysicsServer2D", "body_test_motion", 1699844009, Godot.Handle (Self),
         [Body_Value_Argument'Address, Parameters_Argument'Address, Result_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Body_Test_Motion;

   Body_Get_Direct_State_Bind : Runtime.Method_Cache;

   function Body_Get_Direct_State
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D'Class is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Body_Get_Direct_State_Bind, "PhysicsServer2D", "body_get_direct_state", 1191931871,
         Godot.Handle (Self), [Body_Value_Argument'Address], Result'Address);
      return Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D'Class (Runtime.Wrap (Result,
         Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D'Tag, Counted => False, Owned => True));
   end Body_Get_Direct_State;

   Joint_Create_Bind : Runtime.Method_Cache;

   function Joint_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Joint_Create_Bind, "PhysicsServer2D", "joint_create", 529393457, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Joint_Create;

   Joint_Clear_Bind : Runtime.Method_Cache;

   procedure Joint_Clear (Self : Godot.PhysicsServer2D.PhysicsServer2D; Joint : Godot.RID) is
      Joint_Argument : aliased constant Godot.RID := Joint;
   begin
      Runtime.Call (Joint_Clear_Bind, "PhysicsServer2D", "joint_clear", 2722037293, Godot.Handle (Self),
         [Joint_Argument'Address], System.Null_Address);
   end Joint_Clear;

   Joint_Set_Param_Bind : Runtime.Method_Cache;

   procedure Joint_Set_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.JointParam;
      Value : Float) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer2D.JointParam'Enum_Rep (Param);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Joint_Set_Param_Bind, "PhysicsServer2D", "joint_set_param", 3972556514, Godot.Handle (Self),
         [Joint_Argument'Address, Param_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Joint_Set_Param;

   Joint_Get_Param_Bind : Runtime.Method_Cache;

   function Joint_Get_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.JointParam) return Float is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer2D.JointParam'Enum_Rep (Param);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Joint_Get_Param_Bind, "PhysicsServer2D", "joint_get_param", 4016448949, Godot.Handle (Self),
         [Joint_Argument'Address, Param_Argument'Address], Result'Address);
      return Float (Result);
   end Joint_Get_Param;

   Joint_Disable_Collisions_Between_Bodies_Bind : Runtime.Method_Cache;

   procedure Joint_Disable_Collisions_Between_Bodies
     (Self    : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint   : Godot.RID;
      Disable : Boolean) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Disable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disable);
   begin
      Runtime.Call (Joint_Disable_Collisions_Between_Bodies_Bind, "PhysicsServer2D",
         "joint_disable_collisions_between_bodies", 1265174801, Godot.Handle (Self), [Joint_Argument'Address,
         Disable_Argument'Address], System.Null_Address);
   end Joint_Disable_Collisions_Between_Bodies;

   Joint_Is_Disabled_Collisions_Between_Bodies_Bind : Runtime.Method_Cache;

   function Joint_Is_Disabled_Collisions_Between_Bodies
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID) return Boolean is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Joint_Is_Disabled_Collisions_Between_Bodies_Bind, "PhysicsServer2D",
         "joint_is_disabled_collisions_between_bodies", 4155700596, Godot.Handle (Self), [Joint_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Joint_Is_Disabled_Collisions_Between_Bodies;

   Joint_Make_Pin_Bind : Runtime.Method_Cache;

   procedure Joint_Make_Pin
     (Self   : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint  : Godot.RID;
      Anchor : Godot.Vector2;
      Body_A : Godot.RID;
      Body_B : Godot.RID) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Anchor_Argument : aliased constant Godot.Vector2 := Anchor;
      Body_A_Argument : aliased constant Godot.RID := Body_A;
      Body_B_Argument : aliased constant Godot.RID := Body_B;
   begin
      Runtime.Call (Joint_Make_Pin_Bind, "PhysicsServer2D", "joint_make_pin", 1612646186, Godot.Handle (Self),
         [Joint_Argument'Address, Anchor_Argument'Address, Body_A_Argument'Address, Body_B_Argument'Address],
         System.Null_Address);
   end Joint_Make_Pin;

   Joint_Make_Groove_Bind : Runtime.Method_Cache;

   procedure Joint_Make_Groove
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint      : Godot.RID;
      Groove_1_A : Godot.Vector2;
      Groove_2_A : Godot.Vector2;
      Anchor_B   : Godot.Vector2;
      Body_A     : Godot.RID;
      Body_B     : Godot.RID) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Groove_1_A_Argument : aliased constant Godot.Vector2 := Groove_1_A;
      Groove_2_A_Argument : aliased constant Godot.Vector2 := Groove_2_A;
      Anchor_B_Argument : aliased constant Godot.Vector2 := Anchor_B;
      Body_A_Argument : aliased constant Godot.RID := Body_A;
      Body_B_Argument : aliased constant Godot.RID := Body_B;
   begin
      Runtime.Call (Joint_Make_Groove_Bind, "PhysicsServer2D", "joint_make_groove", 481430435, Godot.Handle (Self),
         [Joint_Argument'Address, Groove_1_A_Argument'Address, Groove_2_A_Argument'Address, Anchor_B_Argument'Address,
         Body_A_Argument'Address, Body_B_Argument'Address], System.Null_Address);
   end Joint_Make_Groove;

   Joint_Make_Damped_Spring_Bind : Runtime.Method_Cache;

   procedure Joint_Make_Damped_Spring
     (Self     : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint    : Godot.RID;
      Anchor_A : Godot.Vector2;
      Anchor_B : Godot.Vector2;
      Body_A   : Godot.RID;
      Body_B   : Godot.RID) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Anchor_A_Argument : aliased constant Godot.Vector2 := Anchor_A;
      Anchor_B_Argument : aliased constant Godot.Vector2 := Anchor_B;
      Body_A_Argument : aliased constant Godot.RID := Body_A;
      Body_B_Argument : aliased constant Godot.RID := Body_B;
   begin
      Runtime.Call (Joint_Make_Damped_Spring_Bind, "PhysicsServer2D", "joint_make_damped_spring", 1994657646,
         Godot.Handle (Self), [Joint_Argument'Address, Anchor_A_Argument'Address, Anchor_B_Argument'Address,
         Body_A_Argument'Address, Body_B_Argument'Address], System.Null_Address);
   end Joint_Make_Damped_Spring;

   Pin_Joint_Set_Flag_Bind : Runtime.Method_Cache;

   procedure Pin_Joint_Set_Flag
     (Self    : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint   : Godot.RID;
      Flag    : Godot.PhysicsServer2D.PinJointFlag;
      Enabled : Boolean) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer2D.PinJointFlag'Enum_Rep (Flag);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Pin_Joint_Set_Flag_Bind, "PhysicsServer2D", "pin_joint_set_flag", 3520002352, Godot.Handle (Self),
         [Joint_Argument'Address, Flag_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Pin_Joint_Set_Flag;

   Pin_Joint_Get_Flag_Bind : Runtime.Method_Cache;

   function Pin_Joint_Get_Flag
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Flag  : Godot.PhysicsServer2D.PinJointFlag) return Boolean is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer2D.PinJointFlag'Enum_Rep (Flag);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Pin_Joint_Get_Flag_Bind, "PhysicsServer2D", "pin_joint_get_flag", 2647867364, Godot.Handle (Self),
         [Joint_Argument'Address, Flag_Argument'Address], Result'Address);
      return Result /= 0;
   end Pin_Joint_Get_Flag;

   Pin_Joint_Set_Param_Bind : Runtime.Method_Cache;

   procedure Pin_Joint_Set_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.PinJointParam;
      Value : Float) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer2D.PinJointParam'Enum_Rep (Param);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Pin_Joint_Set_Param_Bind, "PhysicsServer2D", "pin_joint_set_param", 550574241,
         Godot.Handle (Self), [Joint_Argument'Address, Param_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Pin_Joint_Set_Param;

   Pin_Joint_Get_Param_Bind : Runtime.Method_Cache;

   function Pin_Joint_Get_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.PinJointParam) return Float is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.PhysicsServer2D.PinJointParam'Enum_Rep (Param);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Pin_Joint_Get_Param_Bind, "PhysicsServer2D", "pin_joint_get_param", 348281383,
         Godot.Handle (Self), [Joint_Argument'Address, Param_Argument'Address], Result'Address);
      return Float (Result);
   end Pin_Joint_Get_Param;

   Damped_Spring_Joint_Set_Param_Bind : Runtime.Method_Cache;

   procedure Damped_Spring_Joint_Set_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.DampedSpringParam;
      Value : Float) is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Param_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PhysicsServer2D.DampedSpringParam'Enum_Rep (Param);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Damped_Spring_Joint_Set_Param_Bind, "PhysicsServer2D", "damped_spring_joint_set_param", 220564071,
         Godot.Handle (Self), [Joint_Argument'Address, Param_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Damped_Spring_Joint_Set_Param;

   Damped_Spring_Joint_Get_Param_Bind : Runtime.Method_Cache;

   function Damped_Spring_Joint_Get_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.DampedSpringParam) return Float is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Param_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PhysicsServer2D.DampedSpringParam'Enum_Rep (Param);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Damped_Spring_Joint_Get_Param_Bind, "PhysicsServer2D", "damped_spring_joint_get_param",
         2075871277, Godot.Handle (Self), [Joint_Argument'Address, Param_Argument'Address], Result'Address);
      return Float (Result);
   end Damped_Spring_Joint_Get_Param;

   Joint_Get_Type_Bind : Runtime.Method_Cache;

   function Joint_Get_Type
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID) return Godot.PhysicsServer2D.JointType is
      Joint_Argument : aliased constant Godot.RID := Joint;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Joint_Get_Type_Bind, "PhysicsServer2D", "joint_get_type", 4262502231, Godot.Handle (Self),
         [Joint_Argument'Address], Result'Address);
      return Godot.PhysicsServer2D.JointType'Enum_Val (Result);
   end Joint_Get_Type;

   Free_Rid_Bind : Runtime.Method_Cache;

   procedure Free_Rid (Self : Godot.PhysicsServer2D.PhysicsServer2D; Rid_Value : Godot.RID) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
   begin
      Runtime.Call (Free_Rid_Bind, "PhysicsServer2D", "free_rid", 2722037293, Godot.Handle (Self),
         [Rid_Value_Argument'Address], System.Null_Address);
   end Free_Rid;

   Set_Active_Bind : Runtime.Method_Cache;

   procedure Set_Active (Self : Godot.PhysicsServer2D.PhysicsServer2D; Active : Boolean) is
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
   begin
      Runtime.Call (Set_Active_Bind, "PhysicsServer2D", "set_active", 2586408642, Godot.Handle (Self),
         [Active_Argument'Address], System.Null_Address);
   end Set_Active;

   Get_Process_Info_Bind : Runtime.Method_Cache;

   function Get_Process_Info
     (Self         : Godot.PhysicsServer2D.PhysicsServer2D;
      Process_Info : Godot.PhysicsServer2D.ProcessInfo) return Integer is
      Process_Info_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PhysicsServer2D.ProcessInfo'Enum_Rep (Process_Info);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Process_Info_Bind, "PhysicsServer2D", "get_process_info", 576496006, Godot.Handle (Self),
         [Process_Info_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Process_Info;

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
         Class := Registry.New_Class (Name, "PhysicsServer2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsServer2D", Godot.PhysicsServer2D.PhysicsServer2D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PhysicsServer2D;
