--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.PhysicsServer3D;
with Godot.Signals;
with Interfaces;
with System;
limited with Godot.PhysicsDirectBodyState3D;
limited with Godot.PhysicsDirectSpaceState3D;
limited with Godot.PhysicsServer3DRenderingServerHandler;

package Godot.PhysicsServer3DExtension is

   type PhysicsServer3DExtension is new Godot.PhysicsServer3D.PhysicsServer3D with null record;

   --  A new PhysicsServer3DExtension, like PhysicsServer3DExtension.new () in GDScript.
   function Create return PhysicsServer3DExtension'Class;

   function Body_Test_Motion_Is_Excluding_Body
     (Self       : Godot.PhysicsServer3DExtension.PhysicsServer3DExtension;
      Body_Value : Godot.RID) return Boolean;

   function Body_Test_Motion_Is_Excluding_Object
     (Self   : Godot.PhysicsServer3DExtension.PhysicsServer3DExtension;
      Object : Interfaces.Unsigned_64) return Boolean;

   --  Make Extended, an Ada type derived from PhysicsServer3DExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsServer3DExtension.PhysicsServer3DExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      World_Boundary_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Separation_Ray_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Sphere_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Box_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Capsule_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Cylinder_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Convex_Polygon_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Concave_Polygon_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Heightmap_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Custom_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Shape_Set_Data :
        access procedure
          (Self  : in out Extended;
           Shape : Godot.RID;
           Data  : Godot.Variant) := null;
      Shape_Set_Custom_Solver_Bias :
        access procedure
          (Self  : in out Extended;
           Shape : Godot.RID;
           Bias  : Float) := null;
      Shape_Set_Margin :
        access procedure
          (Self   : in out Extended;
           Shape  : Godot.RID;
           Margin : Float) := null;
      Shape_Get_Margin :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Float := null;
      Shape_Get_Type :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Godot.PhysicsServer3D.ShapeType := null;
      Shape_Get_Data :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Godot.Variant := null;
      Shape_Get_Custom_Solver_Bias :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Float := null;
      Space_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Space_Set_Active :
        access procedure
          (Self   : in out Extended;
           Space  : Godot.RID;
           Active : Boolean) := null;
      Space_Is_Active :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Boolean := null;
      Space_Set_Param :
        access procedure
          (Self  : in out Extended;
           Space : Godot.RID;
           Param : Godot.PhysicsServer3D.SpaceParameter;
           Value : Float) := null;
      Space_Get_Param :
        access function
          (Self  : in out Extended;
           Space : Godot.RID;
           Param : Godot.PhysicsServer3D.SpaceParameter)
          return Float := null;
      Space_Get_Direct_State :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class := null;
      Space_Set_Debug_Contacts :
        access procedure
          (Self         : in out Extended;
           Space        : Godot.RID;
           Max_Contacts : Integer) := null;
      Space_Get_Contacts :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Godot.PackedVector3Array := null;
      Space_Get_Contact_Count :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Integer := null;
      Area_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Area_Set_Space :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Space : Godot.RID) := null;
      Area_Get_Space :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Godot.RID := null;
      Area_Add_Shape :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape     : Godot.RID;
           Transform : Godot.Transform3D;
           Disabled  : Boolean) := null;
      Area_Set_Shape :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Shape     : Godot.RID) := null;
      Area_Set_Shape_Transform :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Transform : Godot.Transform3D) := null;
      Area_Set_Shape_Disabled :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Disabled  : Boolean) := null;
      Area_Get_Shape_Count :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Integer := null;
      Area_Get_Shape :
        access function
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer)
          return Godot.RID := null;
      Area_Get_Shape_Transform :
        access function
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer)
          return Godot.Transform3D := null;
      Area_Remove_Shape :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer) := null;
      Area_Clear_Shapes :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID) := null;
      Area_Attach_Object_Instance_Id :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID;
           Id   : Interfaces.Unsigned_64) := null;
      Area_Get_Object_Instance_Id :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_64 := null;
      Area_Set_Param :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Param : Godot.PhysicsServer3D.AreaParameter;
           Value : Godot.Variant) := null;
      Area_Set_Transform :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Transform : Godot.Transform3D) := null;
      Area_Get_Param :
        access function
          (Self  : in out Extended;
           Area  : Godot.RID;
           Param : Godot.PhysicsServer3D.AreaParameter)
          return Godot.Variant := null;
      Area_Get_Transform :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Godot.Transform3D := null;
      Area_Set_Collision_Layer :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Layer : Interfaces.Unsigned_32) := null;
      Area_Get_Collision_Layer :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_32 := null;
      Area_Set_Collision_Mask :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID;
           Mask : Interfaces.Unsigned_32) := null;
      Area_Get_Collision_Mask :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_32 := null;
      Area_Set_Monitorable :
        access procedure
          (Self        : in out Extended;
           Area        : Godot.RID;
           Monitorable : Boolean) := null;
      Area_Set_Ray_Pickable :
        access procedure
          (Self   : in out Extended;
           Area   : Godot.RID;
           Enable : Boolean) := null;
      Area_Set_Monitor_Callback :
        access procedure
          (Self           : in out Extended;
           Area           : Godot.RID;
           Callback_Value : Godot.Callable) := null;
      Area_Set_Area_Monitor_Callback :
        access procedure
          (Self           : in out Extended;
           Area           : Godot.RID;
           Callback_Value : Godot.Callable) := null;
      Body_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Body_Set_Space :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Space      : Godot.RID) := null;
      Body_Get_Space :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.RID := null;
      Body_Set_Mode :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mode       : Godot.PhysicsServer3D.BodyMode) := null;
      Body_Get_Mode :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsServer3D.BodyMode := null;
      Body_Add_Shape :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape      : Godot.RID;
           Transform  : Godot.Transform3D;
           Disabled   : Boolean) := null;
      Body_Set_Shape :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Shape      : Godot.RID) := null;
      Body_Set_Shape_Transform :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Transform  : Godot.Transform3D) := null;
      Body_Set_Shape_Disabled :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Disabled   : Boolean) := null;
      Body_Get_Shape_Count :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Integer := null;
      Body_Get_Shape :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer)
          return Godot.RID := null;
      Body_Get_Shape_Transform :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer)
          return Godot.Transform3D := null;
      Body_Remove_Shape :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer) := null;
      Body_Clear_Shapes :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID) := null;
      Body_Attach_Object_Instance_Id :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Id         : Interfaces.Unsigned_64) := null;
      Body_Get_Object_Instance_Id :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_64 := null;
      Body_Set_Enable_Continuous_Collision_Detection :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Enable     : Boolean) := null;
      Body_Is_Continuous_Collision_Detection_Enabled :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Boolean := null;
      Body_Set_Collision_Layer :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Layer      : Interfaces.Unsigned_32) := null;
      Body_Get_Collision_Layer :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32 := null;
      Body_Set_Collision_Mask :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mask       : Interfaces.Unsigned_32) := null;
      Body_Get_Collision_Mask :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32 := null;
      Body_Set_Collision_Priority :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Priority   : Float) := null;
      Body_Get_Collision_Priority :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := null;
      Body_Set_User_Flags :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Flags      : Interfaces.Unsigned_32) := null;
      Body_Get_User_Flags :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32 := null;
      Body_Set_Param :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Param      : Godot.PhysicsServer3D.BodyParameter;
           Value      : Godot.Variant) := null;
      Body_Get_Param :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Param      : Godot.PhysicsServer3D.BodyParameter)
          return Godot.Variant := null;
      Body_Reset_Mass_Properties :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID) := null;
      Body_Set_State :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer3D.BodyState;
           Value      : Godot.Variant) := null;
      Body_Get_State :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer3D.BodyState)
          return Godot.Variant := null;
      Body_Apply_Central_Impulse :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector3) := null;
      Body_Apply_Impulse :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector3;
           Position   : Godot.Vector3) := null;
      Body_Apply_Torque_Impulse :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector3) := null;
      Body_Apply_Central_Force :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3) := null;
      Body_Apply_Force :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3;
           Position   : Godot.Vector3) := null;
      Body_Apply_Torque :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Godot.Vector3) := null;
      Body_Add_Constant_Central_Force :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3) := null;
      Body_Add_Constant_Force :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3;
           Position   : Godot.Vector3) := null;
      Body_Add_Constant_Torque :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Godot.Vector3) := null;
      Body_Set_Constant_Force :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3) := null;
      Body_Get_Constant_Force :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.Vector3 := null;
      Body_Set_Constant_Torque :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Godot.Vector3) := null;
      Body_Get_Constant_Torque :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.Vector3 := null;
      Body_Set_Axis_Velocity :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Axis_Velocity : Godot.Vector3) := null;
      Body_Set_Axis_Lock :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Axis       : Godot.PhysicsServer3D.BodyAxis;
           Lock       : Boolean) := null;
      Body_Is_Axis_Locked :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Axis       : Godot.PhysicsServer3D.BodyAxis)
          return Boolean := null;
      Body_Add_Collision_Exception :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Excepted_Body : Godot.RID) := null;
      Body_Remove_Collision_Exception :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Excepted_Body : Godot.RID) := null;
      Body_Get_Collision_Exceptions :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.GArray := null;
      Body_Set_Max_Contacts_Reported :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Amount     : Integer) := null;
      Body_Get_Max_Contacts_Reported :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Integer := null;
      Body_Set_Contacts_Reported_Depth_Threshold :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Threshold  : Float) := null;
      Body_Get_Contacts_Reported_Depth_Threshold :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := null;
      Body_Set_Omit_Force_Integration :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Enable     : Boolean) := null;
      Body_Is_Omitting_Force_Integration :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Boolean := null;
      Body_Set_State_Sync_Callback :
        access procedure
          (Self           : in out Extended;
           Body_Value     : Godot.RID;
           Callable_Value : Godot.Callable) := null;
      Body_Set_Force_Integration_Callback :
        access procedure
          (Self           : in out Extended;
           Body_Value     : Godot.RID;
           Callable_Value : Godot.Callable;
           Userdata       : Godot.Variant) := null;
      Body_Set_Ray_Pickable :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Enable     : Boolean) := null;
      Body_Test_Motion :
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
          return Boolean := null;
      Body_Get_Direct_State :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Class := null;
      Soft_Body_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Soft_Body_Update_Rendering_Server :
        access procedure
          (Self                     : in out Extended;
           Body_Value               : Godot.RID;
           Rendering_Server_Handler :
               Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler'Class) := null;
      Soft_Body_Set_Space :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Space      : Godot.RID) := null;
      Soft_Body_Get_Space :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.RID := null;
      Soft_Body_Set_Ray_Pickable :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Enable     : Boolean) := null;
      Soft_Body_Set_Collision_Layer :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Layer      : Interfaces.Unsigned_32) := null;
      Soft_Body_Get_Collision_Layer :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32 := null;
      Soft_Body_Set_Collision_Mask :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mask       : Interfaces.Unsigned_32) := null;
      Soft_Body_Get_Collision_Mask :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32 := null;
      Soft_Body_Add_Collision_Exception :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Body_B     : Godot.RID) := null;
      Soft_Body_Remove_Collision_Exception :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Body_B     : Godot.RID) := null;
      Soft_Body_Get_Collision_Exceptions :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.GArray := null;
      Soft_Body_Set_State :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           State         : Godot.PhysicsServer3D.BodyState;
           Variant_Value : Godot.Variant) := null;
      Soft_Body_Get_State :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer3D.BodyState)
          return Godot.Variant := null;
      Soft_Body_Set_Transform :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Transform  : Godot.Transform3D) := null;
      Soft_Body_Set_Simulation_Precision :
        access procedure
          (Self                 : in out Extended;
           Body_Value           : Godot.RID;
           Simulation_Precision : Integer) := null;
      Soft_Body_Get_Simulation_Precision :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Integer := null;
      Soft_Body_Set_Total_Mass :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Total_Mass : Float) := null;
      Soft_Body_Get_Total_Mass :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := null;
      Soft_Body_Set_Linear_Stiffness :
        access procedure
          (Self             : in out Extended;
           Body_Value       : Godot.RID;
           Linear_Stiffness : Float) := null;
      Soft_Body_Get_Linear_Stiffness :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := null;
      Soft_Body_Set_Shrinking_Factor :
        access procedure
          (Self             : in out Extended;
           Body_Value       : Godot.RID;
           Shrinking_Factor : Float) := null;
      Soft_Body_Get_Shrinking_Factor :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := null;
      Soft_Body_Set_Pressure_Coefficient :
        access procedure
          (Self                 : in out Extended;
           Body_Value           : Godot.RID;
           Pressure_Coefficient : Float) := null;
      Soft_Body_Get_Pressure_Coefficient :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := null;
      Soft_Body_Set_Damping_Coefficient :
        access procedure
          (Self                : in out Extended;
           Body_Value          : Godot.RID;
           Damping_Coefficient : Float) := null;
      Soft_Body_Get_Damping_Coefficient :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := null;
      Soft_Body_Set_Drag_Coefficient :
        access procedure
          (Self             : in out Extended;
           Body_Value       : Godot.RID;
           Drag_Coefficient : Float) := null;
      Soft_Body_Get_Drag_Coefficient :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := null;
      Soft_Body_Set_Mesh :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mesh       : Godot.RID) := null;
      Soft_Body_Get_Bounds :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.AABB := null;
      Soft_Body_Move_Point :
        access procedure
          (Self            : in out Extended;
           Body_Value      : Godot.RID;
           Point_Index     : Integer;
           Global_Position : Godot.Vector3) := null;
      Soft_Body_Get_Point_Global_Position :
        access function
          (Self        : in out Extended;
           Body_Value  : Godot.RID;
           Point_Index : Integer)
          return Godot.Vector3 := null;
      Soft_Body_Remove_All_Pinned_Points :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID) := null;
      Soft_Body_Pin_Point :
        access procedure
          (Self        : in out Extended;
           Body_Value  : Godot.RID;
           Point_Index : Integer;
           Pin         : Boolean) := null;
      Soft_Body_Is_Point_Pinned :
        access function
          (Self        : in out Extended;
           Body_Value  : Godot.RID;
           Point_Index : Integer)
          return Boolean := null;
      Soft_Body_Apply_Point_Impulse :
        access procedure
          (Self        : in out Extended;
           Body_Value  : Godot.RID;
           Point_Index : Integer;
           Impulse     : Godot.Vector3) := null;
      Soft_Body_Apply_Point_Force :
        access procedure
          (Self        : in out Extended;
           Body_Value  : Godot.RID;
           Point_Index : Integer;
           Force       : Godot.Vector3) := null;
      Soft_Body_Apply_Central_Impulse :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector3) := null;
      Soft_Body_Apply_Central_Force :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3) := null;
      Joint_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Joint_Clear :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID) := null;
      Joint_Make_Pin :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Body_A  : Godot.RID;
           Local_A : Godot.Vector3;
           Body_B  : Godot.RID;
           Local_B : Godot.Vector3) := null;
      Pin_Joint_Set_Param :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.PinJointParam;
           Value : Float) := null;
      Pin_Joint_Get_Param :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.PinJointParam)
          return Float := null;
      Pin_Joint_Set_Local_A :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Local_A : Godot.Vector3) := null;
      Pin_Joint_Get_Local_A :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Godot.Vector3 := null;
      Pin_Joint_Set_Local_B :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Local_B : Godot.Vector3) := null;
      Pin_Joint_Get_Local_B :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Godot.Vector3 := null;
      Joint_Make_Hinge :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Body_A  : Godot.RID;
           Hinge_A : Godot.Transform3D;
           Body_B  : Godot.RID;
           Hinge_B : Godot.Transform3D) := null;
      Joint_Make_Hinge_Simple :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Body_A  : Godot.RID;
           Pivot_A : Godot.Vector3;
           Axis_A  : Godot.Vector3;
           Body_B  : Godot.RID;
           Pivot_B : Godot.Vector3;
           Axis_B  : Godot.Vector3) := null;
      Hinge_Joint_Set_Param :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.HingeJointParam;
           Value : Float) := null;
      Hinge_Joint_Get_Param :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.HingeJointParam)
          return Float := null;
      Hinge_Joint_Set_Flag :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Flag    : Godot.PhysicsServer3D.HingeJointFlag;
           Enabled : Boolean) := null;
      Hinge_Joint_Get_Flag :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Flag  : Godot.PhysicsServer3D.HingeJointFlag)
          return Boolean := null;
      Joint_Make_Slider :
        access procedure
          (Self        : in out Extended;
           Joint       : Godot.RID;
           Body_A      : Godot.RID;
           Local_Ref_A : Godot.Transform3D;
           Body_B      : Godot.RID;
           Local_Ref_B : Godot.Transform3D) := null;
      Slider_Joint_Set_Param :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.SliderJointParam;
           Value : Float) := null;
      Slider_Joint_Get_Param :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.SliderJointParam)
          return Float := null;
      Joint_Make_Cone_Twist :
        access procedure
          (Self        : in out Extended;
           Joint       : Godot.RID;
           Body_A      : Godot.RID;
           Local_Ref_A : Godot.Transform3D;
           Body_B      : Godot.RID;
           Local_Ref_B : Godot.Transform3D) := null;
      Cone_Twist_Joint_Set_Param :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.ConeTwistJointParam;
           Value : Float) := null;
      Cone_Twist_Joint_Get_Param :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.ConeTwistJointParam)
          return Float := null;
      Joint_Make_Generic_6dof :
        access procedure
          (Self        : in out Extended;
           Joint       : Godot.RID;
           Body_A      : Godot.RID;
           Local_Ref_A : Godot.Transform3D;
           Body_B      : Godot.RID;
           Local_Ref_B : Godot.Transform3D) := null;
      Generic_6dof_Joint_Set_Param :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Axis  : Godot.Vector3_Axis;
           Param : Godot.PhysicsServer3D.G6DOFJointAxisParam;
           Value : Float) := null;
      Generic_6dof_Joint_Get_Param :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Axis  : Godot.Vector3_Axis;
           Param : Godot.PhysicsServer3D.G6DOFJointAxisParam)
          return Float := null;
      Generic_6dof_Joint_Set_Flag :
        access procedure
          (Self   : in out Extended;
           Joint  : Godot.RID;
           Axis   : Godot.Vector3_Axis;
           Flag   : Godot.PhysicsServer3D.G6DOFJointAxisFlag;
           Enable : Boolean) := null;
      Generic_6dof_Joint_Get_Flag :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Axis  : Godot.Vector3_Axis;
           Flag  : Godot.PhysicsServer3D.G6DOFJointAxisFlag)
          return Boolean := null;
      Generic_6dof_Joint_Set_Angular_Target_Rotation :
        access procedure
          (Self            : in out Extended;
           Joint           : Godot.RID;
           Target_Rotation : Godot.Quaternion) := null;
      Generic_6dof_Joint_Get_Angular_Target_Rotation :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Godot.Quaternion := null;
      Joint_Get_Type :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Godot.PhysicsServer3D.JointType := null;
      Joint_Set_Solver_Priority :
        access procedure
          (Self     : in out Extended;
           Joint    : Godot.RID;
           Priority : Integer) := null;
      Joint_Get_Solver_Priority :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Integer := null;
      Joint_Disable_Collisions_Between_Bodies :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Disable : Boolean) := null;
      Joint_Is_Disabled_Collisions_Between_Bodies :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Boolean := null;
      Free_Rid :
        access procedure
          (Self      : in out Extended;
           Rid_Value : Godot.RID) := null;
      Set_Active :
        access procedure
          (Self   : in out Extended;
           Active : Boolean) := null;
      Init :
        access procedure
          (Self : in out Extended) := null;
      Step :
        access procedure
          (Self : in out Extended;
           Step : Float) := null;
      Sync :
        access procedure
          (Self : in out Extended) := null;
      Flush_Queries :
        access procedure
          (Self : in out Extended) := null;
      End_Sync :
        access procedure
          (Self : in out Extended) := null;
      Finish :
        access procedure
          (Self : in out Extended) := null;
      Is_Flushing_Queries :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Process_Info :
        access function
          (Self         : in out Extended;
           Process_Info : Godot.PhysicsServer3D.ProcessInfo)
          return Integer := null;
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PhysicsServer3DExtension;
