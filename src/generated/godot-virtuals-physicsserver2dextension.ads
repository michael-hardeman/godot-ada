--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsDirectBodyState2D;
with Godot.PhysicsDirectSpaceState2D;
with Godot.PhysicsServer2D;
with Godot.PhysicsServer2DExtension;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of PhysicsServer2DExtension.
package Godot.Virtuals.PhysicsServer2DExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure World_Boundary_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Separation_Ray_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Segment_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Circle_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Rectangle_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Capsule_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Convex_Polygon_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Concave_Polygon_Shape_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Shape : Godot.RID;
           Data  : Godot.Variant);
   procedure Shape_Set_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Shape : Godot.RID;
           Bias  : Float);
   procedure Shape_Set_Custom_Solver_Bias (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Godot.PhysicsServer2D.ShapeType;
   procedure Shape_Get_Type (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Godot.Variant;
   procedure Shape_Get_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Float;
   procedure Shape_Get_Custom_Solver_Bias (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self           : in out Extended;
           Shape_A        : Godot.RID;
           Xform_A        : Godot.Transform2D;
           Motion_A       : Godot.Vector2;
           Shape_B        : Godot.RID;
           Xform_B        : Godot.Transform2D;
           Motion_B       : Godot.Vector2;
           R_Results      : System.Address;
           Result_Max     : Integer;
           R_Result_Count : System.Address)
          return Boolean;
   procedure Shape_Collide (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Space_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Space  : Godot.RID;
           Active : Boolean);
   procedure Space_Set_Active (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Boolean;
   procedure Space_Is_Active (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Space : Godot.RID;
           Param : Godot.PhysicsServer2D.SpaceParameter;
           Value : Float);
   procedure Space_Set_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID;
           Param : Godot.PhysicsServer2D.SpaceParameter)
          return Float;
   procedure Space_Get_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Class;
   procedure Space_Get_Direct_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Space        : Godot.RID;
           Max_Contacts : Integer);
   procedure Space_Set_Debug_Contacts (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Godot.PackedVector2Array;
   procedure Space_Get_Contacts (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Integer;
   procedure Space_Get_Contact_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Area_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Space : Godot.RID);
   procedure Area_Set_Space (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Godot.RID;
   procedure Area_Get_Space (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape     : Godot.RID;
           Transform : Godot.Transform2D;
           Disabled  : Boolean);
   procedure Area_Add_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Shape     : Godot.RID);
   procedure Area_Set_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Transform : Godot.Transform2D);
   procedure Area_Set_Shape_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Disabled  : Boolean);
   procedure Area_Set_Shape_Disabled (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Integer;
   procedure Area_Get_Shape_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer)
          return Godot.RID;
   procedure Area_Get_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer)
          return Godot.Transform2D;
   procedure Area_Get_Shape_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer);
   procedure Area_Remove_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID);
   procedure Area_Clear_Shapes (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID;
           Id   : Interfaces.Unsigned_64);
   procedure Area_Attach_Object_Instance_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_64;
   procedure Area_Get_Object_Instance_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID;
           Id   : Interfaces.Unsigned_64);
   procedure Area_Attach_Canvas_Instance_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_64;
   procedure Area_Get_Canvas_Instance_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Param : Godot.PhysicsServer2D.AreaParameter;
           Value : Godot.Variant);
   procedure Area_Set_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Transform : Godot.Transform2D);
   procedure Area_Set_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Area  : Godot.RID;
           Param : Godot.PhysicsServer2D.AreaParameter)
          return Godot.Variant;
   procedure Area_Get_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Godot.Transform2D;
   procedure Area_Get_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Layer : Interfaces.Unsigned_32);
   procedure Area_Set_Collision_Layer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_32;
   procedure Area_Get_Collision_Layer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID;
           Mask : Interfaces.Unsigned_32);
   procedure Area_Set_Collision_Mask (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_32;
   procedure Area_Get_Collision_Mask (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Area        : Godot.RID;
           Monitorable : Boolean);
   procedure Area_Set_Monitorable (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Area     : Godot.RID;
           Pickable : Boolean);
   procedure Area_Set_Pickable (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           Area           : Godot.RID;
           Callback_Value : Godot.Callable);
   procedure Area_Set_Monitor_Callback (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           Area           : Godot.RID;
           Callback_Value : Godot.Callable);
   procedure Area_Set_Area_Monitor_Callback (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Body_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Space      : Godot.RID);
   procedure Body_Set_Space (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.RID;
   procedure Body_Get_Space (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mode       : Godot.PhysicsServer2D.BodyMode);
   procedure Body_Set_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsServer2D.BodyMode;
   procedure Body_Get_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape      : Godot.RID;
           Transform  : Godot.Transform2D;
           Disabled   : Boolean);
   procedure Body_Add_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Shape      : Godot.RID);
   procedure Body_Set_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Transform  : Godot.Transform2D);
   procedure Body_Set_Shape_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Integer;
   procedure Body_Get_Shape_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer)
          return Godot.RID;
   procedure Body_Get_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer)
          return Godot.Transform2D;
   procedure Body_Get_Shape_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Disabled   : Boolean);
   procedure Body_Set_Shape_Disabled (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Enable     : Boolean;
           Margin     : Float;
           Direction  : Godot.Vector2);
   procedure Body_Set_Shape_As_One_Way_Collision (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer);
   procedure Body_Remove_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID);
   procedure Body_Clear_Shapes (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Id         : Interfaces.Unsigned_64);
   procedure Body_Attach_Object_Instance_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_64;
   procedure Body_Get_Object_Instance_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Id         : Interfaces.Unsigned_64);
   procedure Body_Attach_Canvas_Instance_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_64;
   procedure Body_Get_Canvas_Instance_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mode       : Godot.PhysicsServer2D.CCDMode);
   procedure Body_Set_Continuous_Collision_Detection_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsServer2D.CCDMode;
   procedure Body_Get_Continuous_Collision_Detection_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Layer      : Interfaces.Unsigned_32);
   procedure Body_Set_Collision_Layer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32;
   procedure Body_Get_Collision_Layer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mask       : Interfaces.Unsigned_32);
   procedure Body_Set_Collision_Mask (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32;
   procedure Body_Get_Collision_Mask (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Priority   : Float);
   procedure Body_Set_Collision_Priority (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float;
   procedure Body_Get_Collision_Priority (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Param      : Godot.PhysicsServer2D.BodyParameter;
           Value      : Godot.Variant);
   procedure Body_Set_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Param      : Godot.PhysicsServer2D.BodyParameter)
          return Godot.Variant;
   procedure Body_Get_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID);
   procedure Body_Reset_Mass_Properties (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer2D.BodyState;
           Value      : Godot.Variant);
   procedure Body_Set_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer2D.BodyState)
          return Godot.Variant;
   procedure Body_Get_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector2);
   procedure Body_Apply_Central_Impulse (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Float);
   procedure Body_Apply_Torque_Impulse (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector2;
           Position   : Godot.Vector2);
   procedure Body_Apply_Impulse (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2);
   procedure Body_Apply_Central_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2;
           Position   : Godot.Vector2);
   procedure Body_Apply_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Float);
   procedure Body_Apply_Torque (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2);
   procedure Body_Add_Constant_Central_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2;
           Position   : Godot.Vector2);
   procedure Body_Add_Constant_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Float);
   procedure Body_Add_Constant_Torque (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2);
   procedure Body_Set_Constant_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.Vector2;
   procedure Body_Get_Constant_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Float);
   procedure Body_Set_Constant_Torque (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float;
   procedure Body_Get_Constant_Torque (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Axis_Velocity : Godot.Vector2);
   procedure Body_Set_Axis_Velocity (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Excepted_Body : Godot.RID);
   procedure Body_Add_Collision_Exception (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Excepted_Body : Godot.RID);
   procedure Body_Remove_Collision_Exception (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.GArray;
   procedure Body_Get_Collision_Exceptions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Amount     : Integer);
   procedure Body_Set_Max_Contacts_Reported (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Integer;
   procedure Body_Get_Max_Contacts_Reported (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Threshold  : Float);
   procedure Body_Set_Contacts_Reported_Depth_Threshold (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float;
   procedure Body_Get_Contacts_Reported_Depth_Threshold (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Enable     : Boolean);
   procedure Body_Set_Omit_Force_Integration (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Boolean;
   procedure Body_Is_Omitting_Force_Integration (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           Body_Value     : Godot.RID;
           Callable_Value : Godot.Callable);
   procedure Body_Set_State_Sync_Callback (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           Body_Value     : Godot.RID;
           Callable_Value : Godot.Callable;
           Userdata       : Godot.Variant);
   procedure Body_Set_Force_Integration_Callback (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self           : in out Extended;
           Body_Value     : Godot.RID;
           Body_Shape     : Integer;
           Shape          : Godot.RID;
           Shape_Xform    : Godot.Transform2D;
           Motion         : Godot.Vector2;
           R_Results      : System.Address;
           Result_Max     : Integer;
           R_Result_Count : System.Address)
          return Boolean;
   procedure Body_Collide_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Pickable   : Boolean);
   procedure Body_Set_Pickable (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D'Class;
   procedure Body_Get_Direct_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self                   : in out Extended;
           Body_Value             : Godot.RID;
           From                   : Godot.Transform2D;
           Motion                 : Godot.Vector2;
           Margin                 : Float;
           Collide_Separation_Ray : Boolean;
           Recovery_As_Collision  : Boolean;
           R_Result               : System.Address)
          return Boolean;
   procedure Body_Test_Motion (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Joint_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID);
   procedure Joint_Clear (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.JointParam;
           Value : Float);
   procedure Joint_Set_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.JointParam)
          return Float;
   procedure Joint_Get_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Disable : Boolean);
   procedure Joint_Disable_Collisions_Between_Bodies (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Boolean;
   procedure Joint_Is_Disabled_Collisions_Between_Bodies (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Joint  : Godot.RID;
           Anchor : Godot.Vector2;
           Body_A : Godot.RID;
           Body_B : Godot.RID);
   procedure Joint_Make_Pin (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Joint      : Godot.RID;
           A_Groove_1 : Godot.Vector2;
           A_Groove_2 : Godot.Vector2;
           B_Anchor   : Godot.Vector2;
           Body_A     : Godot.RID;
           Body_B     : Godot.RID);
   procedure Joint_Make_Groove (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Joint    : Godot.RID;
           Anchor_A : Godot.Vector2;
           Anchor_B : Godot.Vector2;
           Body_A   : Godot.RID;
           Body_B   : Godot.RID);
   procedure Joint_Make_Damped_Spring (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Flag    : Godot.PhysicsServer2D.PinJointFlag;
           Enabled : Boolean);
   procedure Pin_Joint_Set_Flag (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Flag  : Godot.PhysicsServer2D.PinJointFlag)
          return Boolean;
   procedure Pin_Joint_Get_Flag (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.PinJointParam;
           Value : Float);
   procedure Pin_Joint_Set_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.PinJointParam)
          return Float;
   procedure Pin_Joint_Get_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.DampedSpringParam;
           Value : Float);
   procedure Damped_Spring_Joint_Set_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.DampedSpringParam)
          return Float;
   procedure Damped_Spring_Joint_Get_Param (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Godot.PhysicsServer2D.JointType;
   procedure Joint_Get_Type (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Rid_Value : Godot.RID);
   procedure Free_Rid (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Active : Boolean);
   procedure Set_Active (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Init (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Step : Float);
   procedure Step (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Sync (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Flush_Queries (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure End_Sync (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Finish (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Flushing_Queries (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           Process_Info : Godot.PhysicsServer2D.ProcessInfo)
          return Integer;
   procedure Get_Process_Info (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.PhysicsServer2DExtension;
