--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PhysicsServer2D;
with Godot.Signals;
with Interfaces;
with System;
limited with Godot.PhysicsDirectBodyState2D;
limited with Godot.PhysicsDirectSpaceState2D;

package Godot.PhysicsServer2DExtension is

   type PhysicsServer2DExtension is new Godot.PhysicsServer2D.PhysicsServer2D with null record;

   --  A new PhysicsServer2DExtension, like PhysicsServer2DExtension.new () in GDScript.
   function Create return PhysicsServer2DExtension'Class;

   function Body_Test_Motion_Is_Excluding_Body
     (Self       : Godot.PhysicsServer2DExtension.PhysicsServer2DExtension;
      Body_Value : Godot.RID) return Boolean;

   function Body_Test_Motion_Is_Excluding_Object
     (Self   : Godot.PhysicsServer2DExtension.PhysicsServer2DExtension;
      Object : Interfaces.Unsigned_64) return Boolean;

   --  Make Extended, an Ada type derived from PhysicsServer2DExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsServer2DExtension.PhysicsServer2DExtension with private;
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
      Segment_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Circle_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Rectangle_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Capsule_Shape_Create :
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
      Shape_Get_Type :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Godot.PhysicsServer2D.ShapeType := null;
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
      Shape_Collide :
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
          return Boolean := null;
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
           Param : Godot.PhysicsServer2D.SpaceParameter;
           Value : Float) := null;
      Space_Get_Param :
        access function
          (Self  : in out Extended;
           Space : Godot.RID;
           Param : Godot.PhysicsServer2D.SpaceParameter)
          return Float := null;
      Space_Get_Direct_State :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Class := null;
      Space_Set_Debug_Contacts :
        access procedure
          (Self         : in out Extended;
           Space        : Godot.RID;
           Max_Contacts : Integer) := null;
      Space_Get_Contacts :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Godot.PackedVector2Array := null;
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
           Transform : Godot.Transform2D;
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
           Transform : Godot.Transform2D) := null;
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
          return Godot.Transform2D := null;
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
      Area_Attach_Canvas_Instance_Id :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID;
           Id   : Interfaces.Unsigned_64) := null;
      Area_Get_Canvas_Instance_Id :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_64 := null;
      Area_Set_Param :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Param : Godot.PhysicsServer2D.AreaParameter;
           Value : Godot.Variant) := null;
      Area_Set_Transform :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Transform : Godot.Transform2D) := null;
      Area_Get_Param :
        access function
          (Self  : in out Extended;
           Area  : Godot.RID;
           Param : Godot.PhysicsServer2D.AreaParameter)
          return Godot.Variant := null;
      Area_Get_Transform :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Godot.Transform2D := null;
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
      Area_Set_Pickable :
        access procedure
          (Self     : in out Extended;
           Area     : Godot.RID;
           Pickable : Boolean) := null;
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
           Mode       : Godot.PhysicsServer2D.BodyMode) := null;
      Body_Get_Mode :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsServer2D.BodyMode := null;
      Body_Add_Shape :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape      : Godot.RID;
           Transform  : Godot.Transform2D;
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
           Transform  : Godot.Transform2D) := null;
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
          return Godot.Transform2D := null;
      Body_Set_Shape_Disabled :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Disabled   : Boolean) := null;
      Body_Set_Shape_As_One_Way_Collision :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Enable     : Boolean;
           Margin     : Float;
           Direction  : Godot.Vector2) := null;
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
      Body_Attach_Canvas_Instance_Id :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Id         : Interfaces.Unsigned_64) := null;
      Body_Get_Canvas_Instance_Id :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_64 := null;
      Body_Set_Continuous_Collision_Detection_Mode :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mode       : Godot.PhysicsServer2D.CCDMode) := null;
      Body_Get_Continuous_Collision_Detection_Mode :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsServer2D.CCDMode := null;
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
      Body_Set_Param :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Param      : Godot.PhysicsServer2D.BodyParameter;
           Value      : Godot.Variant) := null;
      Body_Get_Param :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Param      : Godot.PhysicsServer2D.BodyParameter)
          return Godot.Variant := null;
      Body_Reset_Mass_Properties :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID) := null;
      Body_Set_State :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer2D.BodyState;
           Value      : Godot.Variant) := null;
      Body_Get_State :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer2D.BodyState)
          return Godot.Variant := null;
      Body_Apply_Central_Impulse :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector2) := null;
      Body_Apply_Torque_Impulse :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Float) := null;
      Body_Apply_Impulse :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector2;
           Position   : Godot.Vector2) := null;
      Body_Apply_Central_Force :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2) := null;
      Body_Apply_Force :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2;
           Position   : Godot.Vector2) := null;
      Body_Apply_Torque :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Float) := null;
      Body_Add_Constant_Central_Force :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2) := null;
      Body_Add_Constant_Force :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2;
           Position   : Godot.Vector2) := null;
      Body_Add_Constant_Torque :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Float) := null;
      Body_Set_Constant_Force :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2) := null;
      Body_Get_Constant_Force :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.Vector2 := null;
      Body_Set_Constant_Torque :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Float) := null;
      Body_Get_Constant_Torque :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := null;
      Body_Set_Axis_Velocity :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Axis_Velocity : Godot.Vector2) := null;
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
      Body_Collide_Shape :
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
          return Boolean := null;
      Body_Set_Pickable :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Pickable   : Boolean) := null;
      Body_Get_Direct_State :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D'Class := null;
      Body_Test_Motion :
        access function
          (Self                   : in out Extended;
           Body_Value             : Godot.RID;
           From                   : Godot.Transform2D;
           Motion                 : Godot.Vector2;
           Margin                 : Float;
           Collide_Separation_Ray : Boolean;
           Recovery_As_Collision  : Boolean;
           R_Result               : System.Address)
          return Boolean := null;
      Joint_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Joint_Clear :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID) := null;
      Joint_Set_Param :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.JointParam;
           Value : Float) := null;
      Joint_Get_Param :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.JointParam)
          return Float := null;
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
      Joint_Make_Pin :
        access procedure
          (Self   : in out Extended;
           Joint  : Godot.RID;
           Anchor : Godot.Vector2;
           Body_A : Godot.RID;
           Body_B : Godot.RID) := null;
      Joint_Make_Groove :
        access procedure
          (Self       : in out Extended;
           Joint      : Godot.RID;
           A_Groove_1 : Godot.Vector2;
           A_Groove_2 : Godot.Vector2;
           B_Anchor   : Godot.Vector2;
           Body_A     : Godot.RID;
           Body_B     : Godot.RID) := null;
      Joint_Make_Damped_Spring :
        access procedure
          (Self     : in out Extended;
           Joint    : Godot.RID;
           Anchor_A : Godot.Vector2;
           Anchor_B : Godot.Vector2;
           Body_A   : Godot.RID;
           Body_B   : Godot.RID) := null;
      Pin_Joint_Set_Flag :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Flag    : Godot.PhysicsServer2D.PinJointFlag;
           Enabled : Boolean) := null;
      Pin_Joint_Get_Flag :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Flag  : Godot.PhysicsServer2D.PinJointFlag)
          return Boolean := null;
      Pin_Joint_Set_Param :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.PinJointParam;
           Value : Float) := null;
      Pin_Joint_Get_Param :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.PinJointParam)
          return Float := null;
      Damped_Spring_Joint_Set_Param :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.DampedSpringParam;
           Value : Float) := null;
      Damped_Spring_Joint_Get_Param :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.DampedSpringParam)
          return Float := null;
      Joint_Get_Type :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Godot.PhysicsServer2D.JointType := null;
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
           Process_Info : Godot.PhysicsServer2D.ProcessInfo)
          return Integer := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "PhysicsServer2DExtension", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PhysicsServer2DExtension;
