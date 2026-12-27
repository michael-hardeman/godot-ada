--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PhysicsServer3D;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
with System;
limited with Godot.PhysicsDirectBodyState3D;
limited with Godot.PhysicsDirectSpaceState3D;
limited with Godot.PhysicsServer3DRenderingServerHandler;

package Godot.PhysicsServer3DExtension is

   --  Provides virtual methods that can be overridden to create custom PhysicsServer3D implementations.
   --
   --  This class extends PhysicsServer3D by providing additional virtual methods that can be overridden. When
   --  these methods are overridden, they will be called instead of the internal methods of the physics server.
   --  Intended for use with GDExtension to create custom implementations of PhysicsServer3D.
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
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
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

      package Shared is new Godot.Classes
        (Extended, Name, "PhysicsServer3DExtension", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PhysicsServer3DExtension;
