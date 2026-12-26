--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsDirectBodyState3D;
with Godot.PhysicsDirectSpaceState3D;
with Godot.PhysicsServer3D;
with Godot.PhysicsServer3DExtension;
with Godot.PhysicsServer3DRenderingServerHandler;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of PhysicsServer3DExtension.
package Godot.Virtuals.PhysicsServer3DExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure World_Boundary_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Separation_Ray_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Sphere_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Box_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Capsule_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Cylinder_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Convex_Polygon_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Concave_Polygon_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Heightmap_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Custom_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Shape : Godot.RID;
           Data  : Godot.Variant);
   procedure Shape_Set_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Shape : Godot.RID;
           Bias  : Float);
   procedure Shape_Set_Custom_Solver_Bias (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Shape  : Godot.RID;
           Margin : Float);
   procedure Shape_Set_Margin (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Float;
   procedure Shape_Get_Margin (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Godot.PhysicsServer3D.ShapeType;
   procedure Shape_Get_Type (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Godot.Variant;
   procedure Shape_Get_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Float;
   procedure Shape_Get_Custom_Solver_Bias (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Space_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Space  : Godot.RID;
           Active : Boolean);
   procedure Space_Set_Active (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Boolean;
   procedure Space_Is_Active (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Space : Godot.RID;
           Param : Godot.PhysicsServer3D.SpaceParameter;
           Value : Float);
   procedure Space_Set_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID;
           Param : Godot.PhysicsServer3D.SpaceParameter)
          return Float;
   procedure Space_Get_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class;
   procedure Space_Get_Direct_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Space        : Godot.RID;
           Max_Contacts : Integer);
   procedure Space_Set_Debug_Contacts (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Godot.PackedVector3Array;
   procedure Space_Get_Contacts (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Integer;
   procedure Space_Get_Contact_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Area_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Space : Godot.RID);
   procedure Area_Set_Space (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Godot.RID;
   procedure Area_Get_Space (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape     : Godot.RID;
           Transform : Godot.Transform3D;
           Disabled  : Boolean);
   procedure Area_Add_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Shape     : Godot.RID);
   procedure Area_Set_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Transform : Godot.Transform3D);
   procedure Area_Set_Shape_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Disabled  : Boolean);
   procedure Area_Set_Shape_Disabled (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Integer;
   procedure Area_Get_Shape_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer)
          return Godot.RID;
   procedure Area_Get_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer)
          return Godot.Transform3D;
   procedure Area_Get_Shape_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer);
   procedure Area_Remove_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID);
   procedure Area_Clear_Shapes (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID;
           Id   : Interfaces.Unsigned_64);
   procedure Area_Attach_Object_Instance_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_64;
   procedure Area_Get_Object_Instance_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Param : Godot.PhysicsServer3D.AreaParameter;
           Value : Godot.Variant);
   procedure Area_Set_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Transform : Godot.Transform3D);
   procedure Area_Set_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Area  : Godot.RID;
           Param : Godot.PhysicsServer3D.AreaParameter)
          return Godot.Variant;
   procedure Area_Get_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Godot.Transform3D;
   procedure Area_Get_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Layer : Interfaces.Unsigned_32);
   procedure Area_Set_Collision_Layer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_32;
   procedure Area_Get_Collision_Layer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID;
           Mask : Interfaces.Unsigned_32);
   procedure Area_Set_Collision_Mask (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_32;
   procedure Area_Get_Collision_Mask (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Area        : Godot.RID;
           Monitorable : Boolean);
   procedure Area_Set_Monitorable (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Area   : Godot.RID;
           Enable : Boolean);
   procedure Area_Set_Ray_Pickable (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           Area           : Godot.RID;
           Callback_Value : Godot.Callable);
   procedure Area_Set_Monitor_Callback (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           Area           : Godot.RID;
           Callback_Value : Godot.Callable);
   procedure Area_Set_Area_Monitor_Callback (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Body_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Space      : Godot.RID);
   procedure Body_Set_Space (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.RID;
   procedure Body_Get_Space (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mode       : Godot.PhysicsServer3D.BodyMode);
   procedure Body_Set_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsServer3D.BodyMode;
   procedure Body_Get_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape      : Godot.RID;
           Transform  : Godot.Transform3D;
           Disabled   : Boolean);
   procedure Body_Add_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Shape      : Godot.RID);
   procedure Body_Set_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Transform  : Godot.Transform3D);
   procedure Body_Set_Shape_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Disabled   : Boolean);
   procedure Body_Set_Shape_Disabled (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Integer;
   procedure Body_Get_Shape_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer)
          return Godot.RID;
   procedure Body_Get_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer)
          return Godot.Transform3D;
   procedure Body_Get_Shape_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer);
   procedure Body_Remove_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID);
   procedure Body_Clear_Shapes (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Id         : Interfaces.Unsigned_64);
   procedure Body_Attach_Object_Instance_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_64;
   procedure Body_Get_Object_Instance_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Enable     : Boolean);
   procedure Body_Set_Enable_Continuous_Collision_Detection (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Boolean;
   procedure Body_Is_Continuous_Collision_Detection_Enabled (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Layer      : Interfaces.Unsigned_32);
   procedure Body_Set_Collision_Layer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32;
   procedure Body_Get_Collision_Layer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mask       : Interfaces.Unsigned_32);
   procedure Body_Set_Collision_Mask (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32;
   procedure Body_Get_Collision_Mask (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Priority   : Float);
   procedure Body_Set_Collision_Priority (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float;
   procedure Body_Get_Collision_Priority (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Flags      : Interfaces.Unsigned_32);
   procedure Body_Set_User_Flags (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32;
   procedure Body_Get_User_Flags (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Param      : Godot.PhysicsServer3D.BodyParameter;
           Value      : Godot.Variant);
   procedure Body_Set_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Param      : Godot.PhysicsServer3D.BodyParameter)
          return Godot.Variant;
   procedure Body_Get_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID);
   procedure Body_Reset_Mass_Properties (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer3D.BodyState;
           Value      : Godot.Variant);
   procedure Body_Set_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer3D.BodyState)
          return Godot.Variant;
   procedure Body_Get_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector3);
   procedure Body_Apply_Central_Impulse (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector3;
           Position   : Godot.Vector3);
   procedure Body_Apply_Impulse (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector3);
   procedure Body_Apply_Torque_Impulse (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3);
   procedure Body_Apply_Central_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3;
           Position   : Godot.Vector3);
   procedure Body_Apply_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Godot.Vector3);
   procedure Body_Apply_Torque (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3);
   procedure Body_Add_Constant_Central_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3;
           Position   : Godot.Vector3);
   procedure Body_Add_Constant_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Godot.Vector3);
   procedure Body_Add_Constant_Torque (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3);
   procedure Body_Set_Constant_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.Vector3;
   procedure Body_Get_Constant_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Godot.Vector3);
   procedure Body_Set_Constant_Torque (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.Vector3;
   procedure Body_Get_Constant_Torque (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Axis_Velocity : Godot.Vector3);
   procedure Body_Set_Axis_Velocity (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Axis       : Godot.PhysicsServer3D.BodyAxis;
           Lock       : Boolean);
   procedure Body_Set_Axis_Lock (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Axis       : Godot.PhysicsServer3D.BodyAxis)
          return Boolean;
   procedure Body_Is_Axis_Locked (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Excepted_Body : Godot.RID);
   procedure Body_Add_Collision_Exception (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Excepted_Body : Godot.RID);
   procedure Body_Remove_Collision_Exception (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.GArray;
   procedure Body_Get_Collision_Exceptions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Amount     : Integer);
   procedure Body_Set_Max_Contacts_Reported (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Integer;
   procedure Body_Get_Max_Contacts_Reported (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Threshold  : Float);
   procedure Body_Set_Contacts_Reported_Depth_Threshold (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float;
   procedure Body_Get_Contacts_Reported_Depth_Threshold (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Enable     : Boolean);
   procedure Body_Set_Omit_Force_Integration (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Boolean;
   procedure Body_Is_Omitting_Force_Integration (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           Body_Value     : Godot.RID;
           Callable_Value : Godot.Callable);
   procedure Body_Set_State_Sync_Callback (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           Body_Value     : Godot.RID;
           Callable_Value : Godot.Callable;
           Userdata       : Godot.Variant);
   procedure Body_Set_Force_Integration_Callback (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Enable     : Boolean);
   procedure Body_Set_Ray_Pickable (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self                   : in out Extended;
           Body_Value             : Godot.RID;
           From                   : Godot.Transform3D;
           Motion                 : Godot.Vector3;
           Margin                 : Float;
           Max_Collisions         : Integer;
           Collide_Separation_Ray : Boolean;
           Recovery_As_Collision  : Boolean;
           R_Result               : System.Address)
          return Boolean;
   procedure Body_Test_Motion (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Class;
   procedure Body_Get_Direct_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Soft_Body_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self                     : in out Extended;
           Body_Value               : Godot.RID;
           Rendering_Server_Handler :
               Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler'Class);
   procedure Soft_Body_Update_Rendering_Server (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Space      : Godot.RID);
   procedure Soft_Body_Set_Space (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.RID;
   procedure Soft_Body_Get_Space (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Enable     : Boolean);
   procedure Soft_Body_Set_Ray_Pickable (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Layer      : Interfaces.Unsigned_32);
   procedure Soft_Body_Set_Collision_Layer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32;
   procedure Soft_Body_Get_Collision_Layer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mask       : Interfaces.Unsigned_32);
   procedure Soft_Body_Set_Collision_Mask (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32;
   procedure Soft_Body_Get_Collision_Mask (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Body_B     : Godot.RID);
   procedure Soft_Body_Add_Collision_Exception (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Body_B     : Godot.RID);
   procedure Soft_Body_Remove_Collision_Exception (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.GArray;
   procedure Soft_Body_Get_Collision_Exceptions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           State         : Godot.PhysicsServer3D.BodyState;
           Variant_Value : Godot.Variant);
   procedure Soft_Body_Set_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer3D.BodyState)
          return Godot.Variant;
   procedure Soft_Body_Get_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Transform  : Godot.Transform3D);
   procedure Soft_Body_Set_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self                 : in out Extended;
           Body_Value           : Godot.RID;
           Simulation_Precision : Integer);
   procedure Soft_Body_Set_Simulation_Precision (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Integer;
   procedure Soft_Body_Get_Simulation_Precision (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Total_Mass : Float);
   procedure Soft_Body_Set_Total_Mass (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float;
   procedure Soft_Body_Get_Total_Mass (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self             : in out Extended;
           Body_Value       : Godot.RID;
           Linear_Stiffness : Float);
   procedure Soft_Body_Set_Linear_Stiffness (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float;
   procedure Soft_Body_Get_Linear_Stiffness (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self             : in out Extended;
           Body_Value       : Godot.RID;
           Shrinking_Factor : Float);
   procedure Soft_Body_Set_Shrinking_Factor (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float;
   procedure Soft_Body_Get_Shrinking_Factor (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self                 : in out Extended;
           Body_Value           : Godot.RID;
           Pressure_Coefficient : Float);
   procedure Soft_Body_Set_Pressure_Coefficient (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float;
   procedure Soft_Body_Get_Pressure_Coefficient (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self                : in out Extended;
           Body_Value          : Godot.RID;
           Damping_Coefficient : Float);
   procedure Soft_Body_Set_Damping_Coefficient (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float;
   procedure Soft_Body_Get_Damping_Coefficient (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self             : in out Extended;
           Body_Value       : Godot.RID;
           Drag_Coefficient : Float);
   procedure Soft_Body_Set_Drag_Coefficient (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float;
   procedure Soft_Body_Get_Drag_Coefficient (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mesh       : Godot.RID);
   procedure Soft_Body_Set_Mesh (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.AABB;
   procedure Soft_Body_Get_Bounds (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self            : in out Extended;
           Body_Value      : Godot.RID;
           Point_Index     : Integer;
           Global_Position : Godot.Vector3);
   procedure Soft_Body_Move_Point (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Body_Value  : Godot.RID;
           Point_Index : Integer)
          return Godot.Vector3;
   procedure Soft_Body_Get_Point_Global_Position (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID);
   procedure Soft_Body_Remove_All_Pinned_Points (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Body_Value  : Godot.RID;
           Point_Index : Integer;
           Pin         : Boolean);
   procedure Soft_Body_Pin_Point (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Body_Value  : Godot.RID;
           Point_Index : Integer)
          return Boolean;
   procedure Soft_Body_Is_Point_Pinned (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Body_Value  : Godot.RID;
           Point_Index : Integer;
           Impulse     : Godot.Vector3);
   procedure Soft_Body_Apply_Point_Impulse (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Body_Value  : Godot.RID;
           Point_Index : Integer;
           Force       : Godot.Vector3);
   procedure Soft_Body_Apply_Point_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector3);
   procedure Soft_Body_Apply_Central_Impulse (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3);
   procedure Soft_Body_Apply_Central_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Joint_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID);
   procedure Joint_Clear (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Body_A  : Godot.RID;
           Local_A : Godot.Vector3;
           Body_B  : Godot.RID;
           Local_B : Godot.Vector3);
   procedure Joint_Make_Pin (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.PinJointParam;
           Value : Float);
   procedure Pin_Joint_Set_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.PinJointParam)
          return Float;
   procedure Pin_Joint_Get_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Local_A : Godot.Vector3);
   procedure Pin_Joint_Set_Local_A (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Godot.Vector3;
   procedure Pin_Joint_Get_Local_A (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Local_B : Godot.Vector3);
   procedure Pin_Joint_Set_Local_B (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Godot.Vector3;
   procedure Pin_Joint_Get_Local_B (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Body_A  : Godot.RID;
           Hinge_A : Godot.Transform3D;
           Body_B  : Godot.RID;
           Hinge_B : Godot.Transform3D);
   procedure Joint_Make_Hinge (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Body_A  : Godot.RID;
           Pivot_A : Godot.Vector3;
           Axis_A  : Godot.Vector3;
           Body_B  : Godot.RID;
           Pivot_B : Godot.Vector3;
           Axis_B  : Godot.Vector3);
   procedure Joint_Make_Hinge_Simple (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.HingeJointParam;
           Value : Float);
   procedure Hinge_Joint_Set_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.HingeJointParam)
          return Float;
   procedure Hinge_Joint_Get_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Flag    : Godot.PhysicsServer3D.HingeJointFlag;
           Enabled : Boolean);
   procedure Hinge_Joint_Set_Flag (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Flag  : Godot.PhysicsServer3D.HingeJointFlag)
          return Boolean;
   procedure Hinge_Joint_Get_Flag (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Joint       : Godot.RID;
           Body_A      : Godot.RID;
           Local_Ref_A : Godot.Transform3D;
           Body_B      : Godot.RID;
           Local_Ref_B : Godot.Transform3D);
   procedure Joint_Make_Slider (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.SliderJointParam;
           Value : Float);
   procedure Slider_Joint_Set_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.SliderJointParam)
          return Float;
   procedure Slider_Joint_Get_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Joint       : Godot.RID;
           Body_A      : Godot.RID;
           Local_Ref_A : Godot.Transform3D;
           Body_B      : Godot.RID;
           Local_Ref_B : Godot.Transform3D);
   procedure Joint_Make_Cone_Twist (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.ConeTwistJointParam;
           Value : Float);
   procedure Cone_Twist_Joint_Set_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.ConeTwistJointParam)
          return Float;
   procedure Cone_Twist_Joint_Get_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Joint       : Godot.RID;
           Body_A      : Godot.RID;
           Local_Ref_A : Godot.Transform3D;
           Body_B      : Godot.RID;
           Local_Ref_B : Godot.Transform3D);
   procedure Joint_Make_Generic_6dof (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Axis  : Godot.Vector3_Axis;
           Param : Godot.PhysicsServer3D.G6DOFJointAxisParam;
           Value : Float);
   procedure Generic_6dof_Joint_Set_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Axis  : Godot.Vector3_Axis;
           Param : Godot.PhysicsServer3D.G6DOFJointAxisParam)
          return Float;
   procedure Generic_6dof_Joint_Get_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Joint  : Godot.RID;
           Axis   : Godot.Vector3_Axis;
           Flag   : Godot.PhysicsServer3D.G6DOFJointAxisFlag;
           Enable : Boolean);
   procedure Generic_6dof_Joint_Set_Flag (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Axis  : Godot.Vector3_Axis;
           Flag  : Godot.PhysicsServer3D.G6DOFJointAxisFlag)
          return Boolean;
   procedure Generic_6dof_Joint_Get_Flag (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self            : in out Extended;
           Joint           : Godot.RID;
           Target_Rotation : Godot.Quaternion);
   procedure Generic_6dof_Joint_Set_Angular_Target_Rotation (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Godot.Quaternion;
   procedure Generic_6dof_Joint_Get_Angular_Target_Rotation (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Godot.PhysicsServer3D.JointType;
   procedure Joint_Get_Type (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Joint    : Godot.RID;
           Priority : Integer);
   procedure Joint_Set_Solver_Priority (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Integer;
   procedure Joint_Get_Solver_Priority (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Disable : Boolean);
   procedure Joint_Disable_Collisions_Between_Bodies (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Boolean;
   procedure Joint_Is_Disabled_Collisions_Between_Bodies (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Rid_Value : Godot.RID);
   procedure Free_Rid (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Active : Boolean);
   procedure Set_Active (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Init (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Step : Float);
   procedure Step (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Sync (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Flush_Queries (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure End_Sync (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Finish (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Flushing_Queries (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           Process_Info : Godot.PhysicsServer3D.ProcessInfo)
          return Integer;
   procedure Get_Process_Info (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.PhysicsServer3DExtension;
