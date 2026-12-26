--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsDirectBodyState2D;
with Godot.PhysicsDirectSpaceState2D;
with Godot.Runtime;
with Godot.Virtuals;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.PhysicsServer2DExtension;

package body Godot.PhysicsServer2DExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsServer2DExtension.PhysicsServer2DExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicsServer2DExtension'Class is
   begin
      return PhysicsServer2DExtension'Class (Runtime.Construct_Object ("PhysicsServer2DExtension",
        PhysicsServer2DExtension'Tag));
   end Create;

   Body_Test_Motion_Is_Excluding_Body_Bind : Runtime.Method_Cache;

   function Body_Test_Motion_Is_Excluding_Body
     (Self       : Godot.PhysicsServer2DExtension.PhysicsServer2DExtension;
      Body_Value : Godot.RID) return Boolean is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Body_Test_Motion_Is_Excluding_Body_Bind, "PhysicsServer2DExtension",
         "body_test_motion_is_excluding_body", 4155700596, Runtime.Not_Null (Godot.Handle (Self)),
         [Body_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Body_Test_Motion_Is_Excluding_Body;

   Body_Test_Motion_Is_Excluding_Object_Bind : Runtime.Method_Cache;

   function Body_Test_Motion_Is_Excluding_Object
     (Self   : Godot.PhysicsServer2DExtension.PhysicsServer2DExtension;
      Object : Interfaces.Unsigned_64) return Boolean is
      Object_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Object);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Body_Test_Motion_Is_Excluding_Object_Bind, "PhysicsServer2DExtension",
         "body_test_motion_is_excluding_object", 1116898809, Runtime.Not_Null (Godot.Handle (Self)),
         [Object_Argument'Address], Result'Address);
      return Result /= 0;
   end Body_Test_Motion_Is_Excluding_Object;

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
      World_Boundary_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := World_Boundary_Shape_Create;
      procedure World_Boundary_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.World_Boundary_Shape_Create
          (Extended, World_Boundary_Shape_Create_Callback);
      Separation_Ray_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Separation_Ray_Shape_Create;
      procedure Separation_Ray_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Separation_Ray_Shape_Create
          (Extended, Separation_Ray_Shape_Create_Callback);
      Segment_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Segment_Shape_Create;
      procedure Segment_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Segment_Shape_Create
          (Extended, Segment_Shape_Create_Callback);
      Circle_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Circle_Shape_Create;
      procedure Circle_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Circle_Shape_Create
          (Extended, Circle_Shape_Create_Callback);
      Rectangle_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Rectangle_Shape_Create;
      procedure Rectangle_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Rectangle_Shape_Create
          (Extended, Rectangle_Shape_Create_Callback);
      Capsule_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Capsule_Shape_Create;
      procedure Capsule_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Capsule_Shape_Create
          (Extended, Capsule_Shape_Create_Callback);
      Convex_Polygon_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Convex_Polygon_Shape_Create;
      procedure Convex_Polygon_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Convex_Polygon_Shape_Create
          (Extended, Convex_Polygon_Shape_Create_Callback);
      Concave_Polygon_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Concave_Polygon_Shape_Create;
      procedure Concave_Polygon_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Concave_Polygon_Shape_Create
          (Extended, Concave_Polygon_Shape_Create_Callback);
      Shape_Set_Data_Callback :
        access procedure
          (Self  : in out Extended;
           Shape : Godot.RID;
           Data  : Godot.Variant) := Shape_Set_Data;
      procedure Shape_Set_Data_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Shape_Set_Data
          (Extended, Shape_Set_Data_Callback);
      Shape_Set_Custom_Solver_Bias_Callback :
        access procedure
          (Self  : in out Extended;
           Shape : Godot.RID;
           Bias  : Float) := Shape_Set_Custom_Solver_Bias;
      procedure Shape_Set_Custom_Solver_Bias_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Shape_Set_Custom_Solver_Bias
          (Extended, Shape_Set_Custom_Solver_Bias_Callback);
      Shape_Get_Type_Callback :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Godot.PhysicsServer2D.ShapeType := Shape_Get_Type;
      procedure Shape_Get_Type_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Shape_Get_Type
          (Extended, Shape_Get_Type_Callback);
      Shape_Get_Data_Callback :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Godot.Variant := Shape_Get_Data;
      procedure Shape_Get_Data_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Shape_Get_Data
          (Extended, Shape_Get_Data_Callback);
      Shape_Get_Custom_Solver_Bias_Callback :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Float := Shape_Get_Custom_Solver_Bias;
      procedure Shape_Get_Custom_Solver_Bias_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Shape_Get_Custom_Solver_Bias
          (Extended, Shape_Get_Custom_Solver_Bias_Callback);
      Shape_Collide_Callback :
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
          return Boolean := Shape_Collide;
      procedure Shape_Collide_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Shape_Collide
          (Extended, Shape_Collide_Callback);
      Space_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Space_Create;
      procedure Space_Create_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Space_Create
          (Extended, Space_Create_Callback);
      Space_Set_Active_Callback :
        access procedure
          (Self   : in out Extended;
           Space  : Godot.RID;
           Active : Boolean) := Space_Set_Active;
      procedure Space_Set_Active_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Space_Set_Active
          (Extended, Space_Set_Active_Callback);
      Space_Is_Active_Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Boolean := Space_Is_Active;
      procedure Space_Is_Active_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Space_Is_Active
          (Extended, Space_Is_Active_Callback);
      Space_Set_Param_Callback :
        access procedure
          (Self  : in out Extended;
           Space : Godot.RID;
           Param : Godot.PhysicsServer2D.SpaceParameter;
           Value : Float) := Space_Set_Param;
      procedure Space_Set_Param_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Space_Set_Param
          (Extended, Space_Set_Param_Callback);
      Space_Get_Param_Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID;
           Param : Godot.PhysicsServer2D.SpaceParameter)
          return Float := Space_Get_Param;
      procedure Space_Get_Param_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Space_Get_Param
          (Extended, Space_Get_Param_Callback);
      Space_Get_Direct_State_Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Class := Space_Get_Direct_State;
      procedure Space_Get_Direct_State_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Space_Get_Direct_State
          (Extended, Space_Get_Direct_State_Callback);
      Space_Set_Debug_Contacts_Callback :
        access procedure
          (Self         : in out Extended;
           Space        : Godot.RID;
           Max_Contacts : Integer) := Space_Set_Debug_Contacts;
      procedure Space_Set_Debug_Contacts_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Space_Set_Debug_Contacts
          (Extended, Space_Set_Debug_Contacts_Callback);
      Space_Get_Contacts_Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Godot.PackedVector2Array := Space_Get_Contacts;
      procedure Space_Get_Contacts_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Space_Get_Contacts
          (Extended, Space_Get_Contacts_Callback);
      Space_Get_Contact_Count_Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Integer := Space_Get_Contact_Count;
      procedure Space_Get_Contact_Count_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Space_Get_Contact_Count
          (Extended, Space_Get_Contact_Count_Callback);
      Area_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Area_Create;
      procedure Area_Create_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Create
          (Extended, Area_Create_Callback);
      Area_Set_Space_Callback :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Space : Godot.RID) := Area_Set_Space;
      procedure Area_Set_Space_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Set_Space
          (Extended, Area_Set_Space_Callback);
      Area_Get_Space_Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Godot.RID := Area_Get_Space;
      procedure Area_Get_Space_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Get_Space
          (Extended, Area_Get_Space_Callback);
      Area_Add_Shape_Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape     : Godot.RID;
           Transform : Godot.Transform2D;
           Disabled  : Boolean) := Area_Add_Shape;
      procedure Area_Add_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Add_Shape
          (Extended, Area_Add_Shape_Callback);
      Area_Set_Shape_Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Shape     : Godot.RID) := Area_Set_Shape;
      procedure Area_Set_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Set_Shape
          (Extended, Area_Set_Shape_Callback);
      Area_Set_Shape_Transform_Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Transform : Godot.Transform2D) := Area_Set_Shape_Transform;
      procedure Area_Set_Shape_Transform_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Set_Shape_Transform
          (Extended, Area_Set_Shape_Transform_Callback);
      Area_Set_Shape_Disabled_Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Disabled  : Boolean) := Area_Set_Shape_Disabled;
      procedure Area_Set_Shape_Disabled_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Set_Shape_Disabled
          (Extended, Area_Set_Shape_Disabled_Callback);
      Area_Get_Shape_Count_Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Integer := Area_Get_Shape_Count;
      procedure Area_Get_Shape_Count_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Get_Shape_Count
          (Extended, Area_Get_Shape_Count_Callback);
      Area_Get_Shape_Callback :
        access function
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer)
          return Godot.RID := Area_Get_Shape;
      procedure Area_Get_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Get_Shape
          (Extended, Area_Get_Shape_Callback);
      Area_Get_Shape_Transform_Callback :
        access function
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer)
          return Godot.Transform2D := Area_Get_Shape_Transform;
      procedure Area_Get_Shape_Transform_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Get_Shape_Transform
          (Extended, Area_Get_Shape_Transform_Callback);
      Area_Remove_Shape_Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer) := Area_Remove_Shape;
      procedure Area_Remove_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Remove_Shape
          (Extended, Area_Remove_Shape_Callback);
      Area_Clear_Shapes_Callback :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID) := Area_Clear_Shapes;
      procedure Area_Clear_Shapes_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Clear_Shapes
          (Extended, Area_Clear_Shapes_Callback);
      Area_Attach_Object_Instance_Id_Callback :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID;
           Id   : Interfaces.Unsigned_64) := Area_Attach_Object_Instance_Id;
      procedure Area_Attach_Object_Instance_Id_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Attach_Object_Instance_Id
          (Extended, Area_Attach_Object_Instance_Id_Callback);
      Area_Get_Object_Instance_Id_Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_64 := Area_Get_Object_Instance_Id;
      procedure Area_Get_Object_Instance_Id_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Get_Object_Instance_Id
          (Extended, Area_Get_Object_Instance_Id_Callback);
      Area_Attach_Canvas_Instance_Id_Callback :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID;
           Id   : Interfaces.Unsigned_64) := Area_Attach_Canvas_Instance_Id;
      procedure Area_Attach_Canvas_Instance_Id_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Attach_Canvas_Instance_Id
          (Extended, Area_Attach_Canvas_Instance_Id_Callback);
      Area_Get_Canvas_Instance_Id_Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_64 := Area_Get_Canvas_Instance_Id;
      procedure Area_Get_Canvas_Instance_Id_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Get_Canvas_Instance_Id
          (Extended, Area_Get_Canvas_Instance_Id_Callback);
      Area_Set_Param_Callback :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Param : Godot.PhysicsServer2D.AreaParameter;
           Value : Godot.Variant) := Area_Set_Param;
      procedure Area_Set_Param_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Set_Param
          (Extended, Area_Set_Param_Callback);
      Area_Set_Transform_Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Transform : Godot.Transform2D) := Area_Set_Transform;
      procedure Area_Set_Transform_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Set_Transform
          (Extended, Area_Set_Transform_Callback);
      Area_Get_Param_Callback :
        access function
          (Self  : in out Extended;
           Area  : Godot.RID;
           Param : Godot.PhysicsServer2D.AreaParameter)
          return Godot.Variant := Area_Get_Param;
      procedure Area_Get_Param_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Get_Param
          (Extended, Area_Get_Param_Callback);
      Area_Get_Transform_Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Godot.Transform2D := Area_Get_Transform;
      procedure Area_Get_Transform_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Get_Transform
          (Extended, Area_Get_Transform_Callback);
      Area_Set_Collision_Layer_Callback :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Layer : Interfaces.Unsigned_32) := Area_Set_Collision_Layer;
      procedure Area_Set_Collision_Layer_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Set_Collision_Layer
          (Extended, Area_Set_Collision_Layer_Callback);
      Area_Get_Collision_Layer_Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_32 := Area_Get_Collision_Layer;
      procedure Area_Get_Collision_Layer_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Get_Collision_Layer
          (Extended, Area_Get_Collision_Layer_Callback);
      Area_Set_Collision_Mask_Callback :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID;
           Mask : Interfaces.Unsigned_32) := Area_Set_Collision_Mask;
      procedure Area_Set_Collision_Mask_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Set_Collision_Mask
          (Extended, Area_Set_Collision_Mask_Callback);
      Area_Get_Collision_Mask_Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_32 := Area_Get_Collision_Mask;
      procedure Area_Get_Collision_Mask_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Get_Collision_Mask
          (Extended, Area_Get_Collision_Mask_Callback);
      Area_Set_Monitorable_Callback :
        access procedure
          (Self        : in out Extended;
           Area        : Godot.RID;
           Monitorable : Boolean) := Area_Set_Monitorable;
      procedure Area_Set_Monitorable_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Set_Monitorable
          (Extended, Area_Set_Monitorable_Callback);
      Area_Set_Pickable_Callback :
        access procedure
          (Self     : in out Extended;
           Area     : Godot.RID;
           Pickable : Boolean) := Area_Set_Pickable;
      procedure Area_Set_Pickable_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Set_Pickable
          (Extended, Area_Set_Pickable_Callback);
      Area_Set_Monitor_Callback_Callback :
        access procedure
          (Self           : in out Extended;
           Area           : Godot.RID;
           Callback_Value : Godot.Callable) := Area_Set_Monitor_Callback;
      procedure Area_Set_Monitor_Callback_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Set_Monitor_Callback
          (Extended, Area_Set_Monitor_Callback_Callback);
      Area_Set_Area_Monitor_Callback_Callback :
        access procedure
          (Self           : in out Extended;
           Area           : Godot.RID;
           Callback_Value : Godot.Callable) := Area_Set_Area_Monitor_Callback;
      procedure Area_Set_Area_Monitor_Callback_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Area_Set_Area_Monitor_Callback
          (Extended, Area_Set_Area_Monitor_Callback_Callback);
      Body_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Body_Create;
      procedure Body_Create_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Create
          (Extended, Body_Create_Callback);
      Body_Set_Space_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Space      : Godot.RID) := Body_Set_Space;
      procedure Body_Set_Space_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Space
          (Extended, Body_Set_Space_Callback);
      Body_Get_Space_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.RID := Body_Get_Space;
      procedure Body_Get_Space_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Space
          (Extended, Body_Get_Space_Callback);
      Body_Set_Mode_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mode       : Godot.PhysicsServer2D.BodyMode) := Body_Set_Mode;
      procedure Body_Set_Mode_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Mode
          (Extended, Body_Set_Mode_Callback);
      Body_Get_Mode_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsServer2D.BodyMode := Body_Get_Mode;
      procedure Body_Get_Mode_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Mode
          (Extended, Body_Get_Mode_Callback);
      Body_Add_Shape_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape      : Godot.RID;
           Transform  : Godot.Transform2D;
           Disabled   : Boolean) := Body_Add_Shape;
      procedure Body_Add_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Add_Shape
          (Extended, Body_Add_Shape_Callback);
      Body_Set_Shape_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Shape      : Godot.RID) := Body_Set_Shape;
      procedure Body_Set_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Shape
          (Extended, Body_Set_Shape_Callback);
      Body_Set_Shape_Transform_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Transform  : Godot.Transform2D) := Body_Set_Shape_Transform;
      procedure Body_Set_Shape_Transform_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Shape_Transform
          (Extended, Body_Set_Shape_Transform_Callback);
      Body_Get_Shape_Count_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Integer := Body_Get_Shape_Count;
      procedure Body_Get_Shape_Count_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Shape_Count
          (Extended, Body_Get_Shape_Count_Callback);
      Body_Get_Shape_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer)
          return Godot.RID := Body_Get_Shape;
      procedure Body_Get_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Shape
          (Extended, Body_Get_Shape_Callback);
      Body_Get_Shape_Transform_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer)
          return Godot.Transform2D := Body_Get_Shape_Transform;
      procedure Body_Get_Shape_Transform_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Shape_Transform
          (Extended, Body_Get_Shape_Transform_Callback);
      Body_Set_Shape_Disabled_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Disabled   : Boolean) := Body_Set_Shape_Disabled;
      procedure Body_Set_Shape_Disabled_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Shape_Disabled
          (Extended, Body_Set_Shape_Disabled_Callback);
      Body_Set_Shape_As_One_Way_Collision_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Enable     : Boolean;
           Margin     : Float;
           Direction  : Godot.Vector2) := Body_Set_Shape_As_One_Way_Collision;
      procedure Body_Set_Shape_As_One_Way_Collision_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Shape_As_One_Way_Collision
          (Extended, Body_Set_Shape_As_One_Way_Collision_Callback);
      Body_Remove_Shape_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer) := Body_Remove_Shape;
      procedure Body_Remove_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Remove_Shape
          (Extended, Body_Remove_Shape_Callback);
      Body_Clear_Shapes_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID) := Body_Clear_Shapes;
      procedure Body_Clear_Shapes_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Clear_Shapes
          (Extended, Body_Clear_Shapes_Callback);
      Body_Attach_Object_Instance_Id_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Id         : Interfaces.Unsigned_64) := Body_Attach_Object_Instance_Id;
      procedure Body_Attach_Object_Instance_Id_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Attach_Object_Instance_Id
          (Extended, Body_Attach_Object_Instance_Id_Callback);
      Body_Get_Object_Instance_Id_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_64 := Body_Get_Object_Instance_Id;
      procedure Body_Get_Object_Instance_Id_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Object_Instance_Id
          (Extended, Body_Get_Object_Instance_Id_Callback);
      Body_Attach_Canvas_Instance_Id_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Id         : Interfaces.Unsigned_64) := Body_Attach_Canvas_Instance_Id;
      procedure Body_Attach_Canvas_Instance_Id_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Attach_Canvas_Instance_Id
          (Extended, Body_Attach_Canvas_Instance_Id_Callback);
      Body_Get_Canvas_Instance_Id_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_64 := Body_Get_Canvas_Instance_Id;
      procedure Body_Get_Canvas_Instance_Id_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Canvas_Instance_Id
          (Extended, Body_Get_Canvas_Instance_Id_Callback);
      Body_Set_Continuous_Collision_Detection_Mode_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mode       : Godot.PhysicsServer2D.CCDMode) := Body_Set_Continuous_Collision_Detection_Mode;
      procedure Body_Set_Continuous_Collision_Detection_Mode_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Continuous_Collision_Detection_Mode
          (Extended, Body_Set_Continuous_Collision_Detection_Mode_Callback);
      Body_Get_Continuous_Collision_Detection_Mode_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsServer2D.CCDMode := Body_Get_Continuous_Collision_Detection_Mode;
      procedure Body_Get_Continuous_Collision_Detection_Mode_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Continuous_Collision_Detection_Mode
          (Extended, Body_Get_Continuous_Collision_Detection_Mode_Callback);
      Body_Set_Collision_Layer_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Layer      : Interfaces.Unsigned_32) := Body_Set_Collision_Layer;
      procedure Body_Set_Collision_Layer_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Collision_Layer
          (Extended, Body_Set_Collision_Layer_Callback);
      Body_Get_Collision_Layer_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32 := Body_Get_Collision_Layer;
      procedure Body_Get_Collision_Layer_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Collision_Layer
          (Extended, Body_Get_Collision_Layer_Callback);
      Body_Set_Collision_Mask_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mask       : Interfaces.Unsigned_32) := Body_Set_Collision_Mask;
      procedure Body_Set_Collision_Mask_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Collision_Mask
          (Extended, Body_Set_Collision_Mask_Callback);
      Body_Get_Collision_Mask_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32 := Body_Get_Collision_Mask;
      procedure Body_Get_Collision_Mask_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Collision_Mask
          (Extended, Body_Get_Collision_Mask_Callback);
      Body_Set_Collision_Priority_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Priority   : Float) := Body_Set_Collision_Priority;
      procedure Body_Set_Collision_Priority_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Collision_Priority
          (Extended, Body_Set_Collision_Priority_Callback);
      Body_Get_Collision_Priority_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := Body_Get_Collision_Priority;
      procedure Body_Get_Collision_Priority_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Collision_Priority
          (Extended, Body_Get_Collision_Priority_Callback);
      Body_Set_Param_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Param      : Godot.PhysicsServer2D.BodyParameter;
           Value      : Godot.Variant) := Body_Set_Param;
      procedure Body_Set_Param_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Param
          (Extended, Body_Set_Param_Callback);
      Body_Get_Param_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Param      : Godot.PhysicsServer2D.BodyParameter)
          return Godot.Variant := Body_Get_Param;
      procedure Body_Get_Param_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Param
          (Extended, Body_Get_Param_Callback);
      Body_Reset_Mass_Properties_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID) := Body_Reset_Mass_Properties;
      procedure Body_Reset_Mass_Properties_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Reset_Mass_Properties
          (Extended, Body_Reset_Mass_Properties_Callback);
      Body_Set_State_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer2D.BodyState;
           Value      : Godot.Variant) := Body_Set_State;
      procedure Body_Set_State_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_State
          (Extended, Body_Set_State_Callback);
      Body_Get_State_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer2D.BodyState)
          return Godot.Variant := Body_Get_State;
      procedure Body_Get_State_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_State
          (Extended, Body_Get_State_Callback);
      Body_Apply_Central_Impulse_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector2) := Body_Apply_Central_Impulse;
      procedure Body_Apply_Central_Impulse_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Apply_Central_Impulse
          (Extended, Body_Apply_Central_Impulse_Callback);
      Body_Apply_Torque_Impulse_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Float) := Body_Apply_Torque_Impulse;
      procedure Body_Apply_Torque_Impulse_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Apply_Torque_Impulse
          (Extended, Body_Apply_Torque_Impulse_Callback);
      Body_Apply_Impulse_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector2;
           Position   : Godot.Vector2) := Body_Apply_Impulse;
      procedure Body_Apply_Impulse_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Apply_Impulse
          (Extended, Body_Apply_Impulse_Callback);
      Body_Apply_Central_Force_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2) := Body_Apply_Central_Force;
      procedure Body_Apply_Central_Force_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Apply_Central_Force
          (Extended, Body_Apply_Central_Force_Callback);
      Body_Apply_Force_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2;
           Position   : Godot.Vector2) := Body_Apply_Force;
      procedure Body_Apply_Force_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Apply_Force
          (Extended, Body_Apply_Force_Callback);
      Body_Apply_Torque_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Float) := Body_Apply_Torque;
      procedure Body_Apply_Torque_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Apply_Torque
          (Extended, Body_Apply_Torque_Callback);
      Body_Add_Constant_Central_Force_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2) := Body_Add_Constant_Central_Force;
      procedure Body_Add_Constant_Central_Force_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Add_Constant_Central_Force
          (Extended, Body_Add_Constant_Central_Force_Callback);
      Body_Add_Constant_Force_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2;
           Position   : Godot.Vector2) := Body_Add_Constant_Force;
      procedure Body_Add_Constant_Force_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Add_Constant_Force
          (Extended, Body_Add_Constant_Force_Callback);
      Body_Add_Constant_Torque_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Float) := Body_Add_Constant_Torque;
      procedure Body_Add_Constant_Torque_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Add_Constant_Torque
          (Extended, Body_Add_Constant_Torque_Callback);
      Body_Set_Constant_Force_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2) := Body_Set_Constant_Force;
      procedure Body_Set_Constant_Force_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Constant_Force
          (Extended, Body_Set_Constant_Force_Callback);
      Body_Get_Constant_Force_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.Vector2 := Body_Get_Constant_Force;
      procedure Body_Get_Constant_Force_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Constant_Force
          (Extended, Body_Get_Constant_Force_Callback);
      Body_Set_Constant_Torque_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Float) := Body_Set_Constant_Torque;
      procedure Body_Set_Constant_Torque_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Constant_Torque
          (Extended, Body_Set_Constant_Torque_Callback);
      Body_Get_Constant_Torque_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := Body_Get_Constant_Torque;
      procedure Body_Get_Constant_Torque_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Constant_Torque
          (Extended, Body_Get_Constant_Torque_Callback);
      Body_Set_Axis_Velocity_Callback :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Axis_Velocity : Godot.Vector2) := Body_Set_Axis_Velocity;
      procedure Body_Set_Axis_Velocity_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Axis_Velocity
          (Extended, Body_Set_Axis_Velocity_Callback);
      Body_Add_Collision_Exception_Callback :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Excepted_Body : Godot.RID) := Body_Add_Collision_Exception;
      procedure Body_Add_Collision_Exception_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Add_Collision_Exception
          (Extended, Body_Add_Collision_Exception_Callback);
      Body_Remove_Collision_Exception_Callback :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Excepted_Body : Godot.RID) := Body_Remove_Collision_Exception;
      procedure Body_Remove_Collision_Exception_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Remove_Collision_Exception
          (Extended, Body_Remove_Collision_Exception_Callback);
      Body_Get_Collision_Exceptions_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.GArray := Body_Get_Collision_Exceptions;
      procedure Body_Get_Collision_Exceptions_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Collision_Exceptions
          (Extended, Body_Get_Collision_Exceptions_Callback);
      Body_Set_Max_Contacts_Reported_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Amount     : Integer) := Body_Set_Max_Contacts_Reported;
      procedure Body_Set_Max_Contacts_Reported_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Max_Contacts_Reported
          (Extended, Body_Set_Max_Contacts_Reported_Callback);
      Body_Get_Max_Contacts_Reported_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Integer := Body_Get_Max_Contacts_Reported;
      procedure Body_Get_Max_Contacts_Reported_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Max_Contacts_Reported
          (Extended, Body_Get_Max_Contacts_Reported_Callback);
      Body_Set_Contacts_Reported_Depth_Threshold_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Threshold  : Float) := Body_Set_Contacts_Reported_Depth_Threshold;
      procedure Body_Set_Contacts_Reported_Depth_Threshold_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Contacts_Reported_Depth_Threshold
          (Extended, Body_Set_Contacts_Reported_Depth_Threshold_Callback);
      Body_Get_Contacts_Reported_Depth_Threshold_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := Body_Get_Contacts_Reported_Depth_Threshold;
      procedure Body_Get_Contacts_Reported_Depth_Threshold_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Contacts_Reported_Depth_Threshold
          (Extended, Body_Get_Contacts_Reported_Depth_Threshold_Callback);
      Body_Set_Omit_Force_Integration_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Enable     : Boolean) := Body_Set_Omit_Force_Integration;
      procedure Body_Set_Omit_Force_Integration_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Omit_Force_Integration
          (Extended, Body_Set_Omit_Force_Integration_Callback);
      Body_Is_Omitting_Force_Integration_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Boolean := Body_Is_Omitting_Force_Integration;
      procedure Body_Is_Omitting_Force_Integration_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Is_Omitting_Force_Integration
          (Extended, Body_Is_Omitting_Force_Integration_Callback);
      Body_Set_State_Sync_Callback_Callback :
        access procedure
          (Self           : in out Extended;
           Body_Value     : Godot.RID;
           Callable_Value : Godot.Callable) := Body_Set_State_Sync_Callback;
      procedure Body_Set_State_Sync_Callback_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_State_Sync_Callback
          (Extended, Body_Set_State_Sync_Callback_Callback);
      Body_Set_Force_Integration_Callback_Callback :
        access procedure
          (Self           : in out Extended;
           Body_Value     : Godot.RID;
           Callable_Value : Godot.Callable;
           Userdata       : Godot.Variant) := Body_Set_Force_Integration_Callback;
      procedure Body_Set_Force_Integration_Callback_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Force_Integration_Callback
          (Extended, Body_Set_Force_Integration_Callback_Callback);
      Body_Collide_Shape_Callback :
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
          return Boolean := Body_Collide_Shape;
      procedure Body_Collide_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Collide_Shape
          (Extended, Body_Collide_Shape_Callback);
      Body_Set_Pickable_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Pickable   : Boolean) := Body_Set_Pickable;
      procedure Body_Set_Pickable_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Set_Pickable
          (Extended, Body_Set_Pickable_Callback);
      Body_Get_Direct_State_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D'Class := Body_Get_Direct_State;
      procedure Body_Get_Direct_State_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Get_Direct_State
          (Extended, Body_Get_Direct_State_Callback);
      Body_Test_Motion_Callback :
        access function
          (Self                   : in out Extended;
           Body_Value             : Godot.RID;
           From                   : Godot.Transform2D;
           Motion                 : Godot.Vector2;
           Margin                 : Float;
           Collide_Separation_Ray : Boolean;
           Recovery_As_Collision  : Boolean;
           R_Result               : System.Address)
          return Boolean := Body_Test_Motion;
      procedure Body_Test_Motion_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Body_Test_Motion
          (Extended, Body_Test_Motion_Callback);
      Joint_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Joint_Create;
      procedure Joint_Create_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Joint_Create
          (Extended, Joint_Create_Callback);
      Joint_Clear_Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID) := Joint_Clear;
      procedure Joint_Clear_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Joint_Clear
          (Extended, Joint_Clear_Callback);
      Joint_Set_Param_Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.JointParam;
           Value : Float) := Joint_Set_Param;
      procedure Joint_Set_Param_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Joint_Set_Param
          (Extended, Joint_Set_Param_Callback);
      Joint_Get_Param_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.JointParam)
          return Float := Joint_Get_Param;
      procedure Joint_Get_Param_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Joint_Get_Param
          (Extended, Joint_Get_Param_Callback);
      Joint_Disable_Collisions_Between_Bodies_Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Disable : Boolean) := Joint_Disable_Collisions_Between_Bodies;
      procedure Joint_Disable_Collisions_Between_Bodies_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Joint_Disable_Collisions_Between_Bodies
          (Extended, Joint_Disable_Collisions_Between_Bodies_Callback);
      Joint_Is_Disabled_Collisions_Between_Bodies_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Boolean := Joint_Is_Disabled_Collisions_Between_Bodies;
      procedure Joint_Is_Disabled_Collisions_Between_Bodies_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Joint_Is_Disabled_Collisions_Between_Bodies
          (Extended, Joint_Is_Disabled_Collisions_Between_Bodies_Callback);
      Joint_Make_Pin_Callback :
        access procedure
          (Self   : in out Extended;
           Joint  : Godot.RID;
           Anchor : Godot.Vector2;
           Body_A : Godot.RID;
           Body_B : Godot.RID) := Joint_Make_Pin;
      procedure Joint_Make_Pin_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Joint_Make_Pin
          (Extended, Joint_Make_Pin_Callback);
      Joint_Make_Groove_Callback :
        access procedure
          (Self       : in out Extended;
           Joint      : Godot.RID;
           A_Groove_1 : Godot.Vector2;
           A_Groove_2 : Godot.Vector2;
           B_Anchor   : Godot.Vector2;
           Body_A     : Godot.RID;
           Body_B     : Godot.RID) := Joint_Make_Groove;
      procedure Joint_Make_Groove_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Joint_Make_Groove
          (Extended, Joint_Make_Groove_Callback);
      Joint_Make_Damped_Spring_Callback :
        access procedure
          (Self     : in out Extended;
           Joint    : Godot.RID;
           Anchor_A : Godot.Vector2;
           Anchor_B : Godot.Vector2;
           Body_A   : Godot.RID;
           Body_B   : Godot.RID) := Joint_Make_Damped_Spring;
      procedure Joint_Make_Damped_Spring_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Joint_Make_Damped_Spring
          (Extended, Joint_Make_Damped_Spring_Callback);
      Pin_Joint_Set_Flag_Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Flag    : Godot.PhysicsServer2D.PinJointFlag;
           Enabled : Boolean) := Pin_Joint_Set_Flag;
      procedure Pin_Joint_Set_Flag_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Pin_Joint_Set_Flag
          (Extended, Pin_Joint_Set_Flag_Callback);
      Pin_Joint_Get_Flag_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Flag  : Godot.PhysicsServer2D.PinJointFlag)
          return Boolean := Pin_Joint_Get_Flag;
      procedure Pin_Joint_Get_Flag_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Pin_Joint_Get_Flag
          (Extended, Pin_Joint_Get_Flag_Callback);
      Pin_Joint_Set_Param_Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.PinJointParam;
           Value : Float) := Pin_Joint_Set_Param;
      procedure Pin_Joint_Set_Param_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Pin_Joint_Set_Param
          (Extended, Pin_Joint_Set_Param_Callback);
      Pin_Joint_Get_Param_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.PinJointParam)
          return Float := Pin_Joint_Get_Param;
      procedure Pin_Joint_Get_Param_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Pin_Joint_Get_Param
          (Extended, Pin_Joint_Get_Param_Callback);
      Damped_Spring_Joint_Set_Param_Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.DampedSpringParam;
           Value : Float) := Damped_Spring_Joint_Set_Param;
      procedure Damped_Spring_Joint_Set_Param_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Damped_Spring_Joint_Set_Param
          (Extended, Damped_Spring_Joint_Set_Param_Callback);
      Damped_Spring_Joint_Get_Param_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.DampedSpringParam)
          return Float := Damped_Spring_Joint_Get_Param;
      procedure Damped_Spring_Joint_Get_Param_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Damped_Spring_Joint_Get_Param
          (Extended, Damped_Spring_Joint_Get_Param_Callback);
      Joint_Get_Type_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Godot.PhysicsServer2D.JointType := Joint_Get_Type;
      procedure Joint_Get_Type_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Joint_Get_Type
          (Extended, Joint_Get_Type_Callback);
      Free_Rid_Callback :
        access procedure
          (Self      : in out Extended;
           Rid_Value : Godot.RID) := Free_Rid;
      procedure Free_Rid_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Free_Rid
          (Extended, Free_Rid_Callback);
      Set_Active_Callback :
        access procedure
          (Self   : in out Extended;
           Active : Boolean) := Set_Active;
      procedure Set_Active_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Set_Active
          (Extended, Set_Active_Callback);
      Init_Callback :
        access procedure
          (Self : in out Extended) := Init;
      procedure Init_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Init
          (Extended, Init_Callback);
      Step_Callback :
        access procedure
          (Self : in out Extended;
           Step : Float) := Step;
      procedure Step_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Step
          (Extended, Step_Callback);
      Sync_Callback :
        access procedure
          (Self : in out Extended) := Sync;
      procedure Sync_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Sync
          (Extended, Sync_Callback);
      Flush_Queries_Callback :
        access procedure
          (Self : in out Extended) := Flush_Queries;
      procedure Flush_Queries_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Flush_Queries
          (Extended, Flush_Queries_Callback);
      End_Sync_Callback :
        access procedure
          (Self : in out Extended) := End_Sync;
      procedure End_Sync_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.End_Sync
          (Extended, End_Sync_Callback);
      Finish_Callback :
        access procedure
          (Self : in out Extended) := Finish;
      procedure Finish_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Finish
          (Extended, Finish_Callback);
      Is_Flushing_Queries_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Flushing_Queries;
      procedure Is_Flushing_Queries_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Is_Flushing_Queries
          (Extended, Is_Flushing_Queries_Callback);
      Get_Process_Info_Callback :
        access function
          (Self         : in out Extended;
           Process_Info : Godot.PhysicsServer2D.ProcessInfo)
          return Integer := Get_Process_Info;
      procedure Get_Process_Info_Thunk
        is new Godot.Virtuals.PhysicsServer2DExtension.Get_Process_Info
          (Extended, Get_Process_Info_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "PhysicsServer2DExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if World_Boundary_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_world_boundary_shape_create",
              World_Boundary_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Separation_Ray_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_separation_ray_shape_create",
              Separation_Ray_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Segment_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_segment_shape_create", Segment_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Circle_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_circle_shape_create", Circle_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Rectangle_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_rectangle_shape_create", Rectangle_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Capsule_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_capsule_shape_create", Capsule_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Convex_Polygon_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_convex_polygon_shape_create",
              Convex_Polygon_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Concave_Polygon_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_concave_polygon_shape_create",
              Concave_Polygon_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Shape_Set_Data /= null then
            Registry.Add_Virtual (Class, "_shape_set_data", Shape_Set_Data_Thunk'Unrestricted_Access);
         end if;
         if Shape_Set_Custom_Solver_Bias /= null then
            Registry.Add_Virtual (Class, "_shape_set_custom_solver_bias",
              Shape_Set_Custom_Solver_Bias_Thunk'Unrestricted_Access);
         end if;
         if Shape_Get_Type /= null then
            Registry.Add_Virtual (Class, "_shape_get_type", Shape_Get_Type_Thunk'Unrestricted_Access);
         end if;
         if Shape_Get_Data /= null then
            Registry.Add_Virtual (Class, "_shape_get_data", Shape_Get_Data_Thunk'Unrestricted_Access);
         end if;
         if Shape_Get_Custom_Solver_Bias /= null then
            Registry.Add_Virtual (Class, "_shape_get_custom_solver_bias",
              Shape_Get_Custom_Solver_Bias_Thunk'Unrestricted_Access);
         end if;
         if Shape_Collide /= null then
            Registry.Add_Virtual (Class, "_shape_collide", Shape_Collide_Thunk'Unrestricted_Access);
         end if;
         if Space_Create /= null then
            Registry.Add_Virtual (Class, "_space_create", Space_Create_Thunk'Unrestricted_Access);
         end if;
         if Space_Set_Active /= null then
            Registry.Add_Virtual (Class, "_space_set_active", Space_Set_Active_Thunk'Unrestricted_Access);
         end if;
         if Space_Is_Active /= null then
            Registry.Add_Virtual (Class, "_space_is_active", Space_Is_Active_Thunk'Unrestricted_Access);
         end if;
         if Space_Set_Param /= null then
            Registry.Add_Virtual (Class, "_space_set_param", Space_Set_Param_Thunk'Unrestricted_Access);
         end if;
         if Space_Get_Param /= null then
            Registry.Add_Virtual (Class, "_space_get_param", Space_Get_Param_Thunk'Unrestricted_Access);
         end if;
         if Space_Get_Direct_State /= null then
            Registry.Add_Virtual (Class, "_space_get_direct_state", Space_Get_Direct_State_Thunk'Unrestricted_Access);
         end if;
         if Space_Set_Debug_Contacts /= null then
            Registry.Add_Virtual (Class, "_space_set_debug_contacts",
              Space_Set_Debug_Contacts_Thunk'Unrestricted_Access);
         end if;
         if Space_Get_Contacts /= null then
            Registry.Add_Virtual (Class, "_space_get_contacts", Space_Get_Contacts_Thunk'Unrestricted_Access);
         end if;
         if Space_Get_Contact_Count /= null then
            Registry.Add_Virtual (Class, "_space_get_contact_count", Space_Get_Contact_Count_Thunk'Unrestricted_Access);
         end if;
         if Area_Create /= null then
            Registry.Add_Virtual (Class, "_area_create", Area_Create_Thunk'Unrestricted_Access);
         end if;
         if Area_Set_Space /= null then
            Registry.Add_Virtual (Class, "_area_set_space", Area_Set_Space_Thunk'Unrestricted_Access);
         end if;
         if Area_Get_Space /= null then
            Registry.Add_Virtual (Class, "_area_get_space", Area_Get_Space_Thunk'Unrestricted_Access);
         end if;
         if Area_Add_Shape /= null then
            Registry.Add_Virtual (Class, "_area_add_shape", Area_Add_Shape_Thunk'Unrestricted_Access);
         end if;
         if Area_Set_Shape /= null then
            Registry.Add_Virtual (Class, "_area_set_shape", Area_Set_Shape_Thunk'Unrestricted_Access);
         end if;
         if Area_Set_Shape_Transform /= null then
            Registry.Add_Virtual (Class, "_area_set_shape_transform",
              Area_Set_Shape_Transform_Thunk'Unrestricted_Access);
         end if;
         if Area_Set_Shape_Disabled /= null then
            Registry.Add_Virtual (Class, "_area_set_shape_disabled", Area_Set_Shape_Disabled_Thunk'Unrestricted_Access);
         end if;
         if Area_Get_Shape_Count /= null then
            Registry.Add_Virtual (Class, "_area_get_shape_count", Area_Get_Shape_Count_Thunk'Unrestricted_Access);
         end if;
         if Area_Get_Shape /= null then
            Registry.Add_Virtual (Class, "_area_get_shape", Area_Get_Shape_Thunk'Unrestricted_Access);
         end if;
         if Area_Get_Shape_Transform /= null then
            Registry.Add_Virtual (Class, "_area_get_shape_transform",
              Area_Get_Shape_Transform_Thunk'Unrestricted_Access);
         end if;
         if Area_Remove_Shape /= null then
            Registry.Add_Virtual (Class, "_area_remove_shape", Area_Remove_Shape_Thunk'Unrestricted_Access);
         end if;
         if Area_Clear_Shapes /= null then
            Registry.Add_Virtual (Class, "_area_clear_shapes", Area_Clear_Shapes_Thunk'Unrestricted_Access);
         end if;
         if Area_Attach_Object_Instance_Id /= null then
            Registry.Add_Virtual (Class, "_area_attach_object_instance_id",
              Area_Attach_Object_Instance_Id_Thunk'Unrestricted_Access);
         end if;
         if Area_Get_Object_Instance_Id /= null then
            Registry.Add_Virtual (Class, "_area_get_object_instance_id",
              Area_Get_Object_Instance_Id_Thunk'Unrestricted_Access);
         end if;
         if Area_Attach_Canvas_Instance_Id /= null then
            Registry.Add_Virtual (Class, "_area_attach_canvas_instance_id",
              Area_Attach_Canvas_Instance_Id_Thunk'Unrestricted_Access);
         end if;
         if Area_Get_Canvas_Instance_Id /= null then
            Registry.Add_Virtual (Class, "_area_get_canvas_instance_id",
              Area_Get_Canvas_Instance_Id_Thunk'Unrestricted_Access);
         end if;
         if Area_Set_Param /= null then
            Registry.Add_Virtual (Class, "_area_set_param", Area_Set_Param_Thunk'Unrestricted_Access);
         end if;
         if Area_Set_Transform /= null then
            Registry.Add_Virtual (Class, "_area_set_transform", Area_Set_Transform_Thunk'Unrestricted_Access);
         end if;
         if Area_Get_Param /= null then
            Registry.Add_Virtual (Class, "_area_get_param", Area_Get_Param_Thunk'Unrestricted_Access);
         end if;
         if Area_Get_Transform /= null then
            Registry.Add_Virtual (Class, "_area_get_transform", Area_Get_Transform_Thunk'Unrestricted_Access);
         end if;
         if Area_Set_Collision_Layer /= null then
            Registry.Add_Virtual (Class, "_area_set_collision_layer",
              Area_Set_Collision_Layer_Thunk'Unrestricted_Access);
         end if;
         if Area_Get_Collision_Layer /= null then
            Registry.Add_Virtual (Class, "_area_get_collision_layer",
              Area_Get_Collision_Layer_Thunk'Unrestricted_Access);
         end if;
         if Area_Set_Collision_Mask /= null then
            Registry.Add_Virtual (Class, "_area_set_collision_mask", Area_Set_Collision_Mask_Thunk'Unrestricted_Access);
         end if;
         if Area_Get_Collision_Mask /= null then
            Registry.Add_Virtual (Class, "_area_get_collision_mask", Area_Get_Collision_Mask_Thunk'Unrestricted_Access);
         end if;
         if Area_Set_Monitorable /= null then
            Registry.Add_Virtual (Class, "_area_set_monitorable", Area_Set_Monitorable_Thunk'Unrestricted_Access);
         end if;
         if Area_Set_Pickable /= null then
            Registry.Add_Virtual (Class, "_area_set_pickable", Area_Set_Pickable_Thunk'Unrestricted_Access);
         end if;
         if Area_Set_Monitor_Callback /= null then
            Registry.Add_Virtual (Class, "_area_set_monitor_callback",
              Area_Set_Monitor_Callback_Thunk'Unrestricted_Access);
         end if;
         if Area_Set_Area_Monitor_Callback /= null then
            Registry.Add_Virtual (Class, "_area_set_area_monitor_callback",
              Area_Set_Area_Monitor_Callback_Thunk'Unrestricted_Access);
         end if;
         if Body_Create /= null then
            Registry.Add_Virtual (Class, "_body_create", Body_Create_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Space /= null then
            Registry.Add_Virtual (Class, "_body_set_space", Body_Set_Space_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Space /= null then
            Registry.Add_Virtual (Class, "_body_get_space", Body_Get_Space_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Mode /= null then
            Registry.Add_Virtual (Class, "_body_set_mode", Body_Set_Mode_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Mode /= null then
            Registry.Add_Virtual (Class, "_body_get_mode", Body_Get_Mode_Thunk'Unrestricted_Access);
         end if;
         if Body_Add_Shape /= null then
            Registry.Add_Virtual (Class, "_body_add_shape", Body_Add_Shape_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Shape /= null then
            Registry.Add_Virtual (Class, "_body_set_shape", Body_Set_Shape_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Shape_Transform /= null then
            Registry.Add_Virtual (Class, "_body_set_shape_transform",
              Body_Set_Shape_Transform_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Shape_Count /= null then
            Registry.Add_Virtual (Class, "_body_get_shape_count", Body_Get_Shape_Count_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Shape /= null then
            Registry.Add_Virtual (Class, "_body_get_shape", Body_Get_Shape_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Shape_Transform /= null then
            Registry.Add_Virtual (Class, "_body_get_shape_transform",
              Body_Get_Shape_Transform_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Shape_Disabled /= null then
            Registry.Add_Virtual (Class, "_body_set_shape_disabled", Body_Set_Shape_Disabled_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Shape_As_One_Way_Collision /= null then
            Registry.Add_Virtual (Class, "_body_set_shape_as_one_way_collision",
              Body_Set_Shape_As_One_Way_Collision_Thunk'Unrestricted_Access);
         end if;
         if Body_Remove_Shape /= null then
            Registry.Add_Virtual (Class, "_body_remove_shape", Body_Remove_Shape_Thunk'Unrestricted_Access);
         end if;
         if Body_Clear_Shapes /= null then
            Registry.Add_Virtual (Class, "_body_clear_shapes", Body_Clear_Shapes_Thunk'Unrestricted_Access);
         end if;
         if Body_Attach_Object_Instance_Id /= null then
            Registry.Add_Virtual (Class, "_body_attach_object_instance_id",
              Body_Attach_Object_Instance_Id_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Object_Instance_Id /= null then
            Registry.Add_Virtual (Class, "_body_get_object_instance_id",
              Body_Get_Object_Instance_Id_Thunk'Unrestricted_Access);
         end if;
         if Body_Attach_Canvas_Instance_Id /= null then
            Registry.Add_Virtual (Class, "_body_attach_canvas_instance_id",
              Body_Attach_Canvas_Instance_Id_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Canvas_Instance_Id /= null then
            Registry.Add_Virtual (Class, "_body_get_canvas_instance_id",
              Body_Get_Canvas_Instance_Id_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Continuous_Collision_Detection_Mode /= null then
            Registry.Add_Virtual (Class, "_body_set_continuous_collision_detection_mode",
              Body_Set_Continuous_Collision_Detection_Mode_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Continuous_Collision_Detection_Mode /= null then
            Registry.Add_Virtual (Class, "_body_get_continuous_collision_detection_mode",
              Body_Get_Continuous_Collision_Detection_Mode_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Collision_Layer /= null then
            Registry.Add_Virtual (Class, "_body_set_collision_layer",
              Body_Set_Collision_Layer_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Collision_Layer /= null then
            Registry.Add_Virtual (Class, "_body_get_collision_layer",
              Body_Get_Collision_Layer_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Collision_Mask /= null then
            Registry.Add_Virtual (Class, "_body_set_collision_mask", Body_Set_Collision_Mask_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Collision_Mask /= null then
            Registry.Add_Virtual (Class, "_body_get_collision_mask", Body_Get_Collision_Mask_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Collision_Priority /= null then
            Registry.Add_Virtual (Class, "_body_set_collision_priority",
              Body_Set_Collision_Priority_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Collision_Priority /= null then
            Registry.Add_Virtual (Class, "_body_get_collision_priority",
              Body_Get_Collision_Priority_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Param /= null then
            Registry.Add_Virtual (Class, "_body_set_param", Body_Set_Param_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Param /= null then
            Registry.Add_Virtual (Class, "_body_get_param", Body_Get_Param_Thunk'Unrestricted_Access);
         end if;
         if Body_Reset_Mass_Properties /= null then
            Registry.Add_Virtual (Class, "_body_reset_mass_properties",
              Body_Reset_Mass_Properties_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_State /= null then
            Registry.Add_Virtual (Class, "_body_set_state", Body_Set_State_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_State /= null then
            Registry.Add_Virtual (Class, "_body_get_state", Body_Get_State_Thunk'Unrestricted_Access);
         end if;
         if Body_Apply_Central_Impulse /= null then
            Registry.Add_Virtual (Class, "_body_apply_central_impulse",
              Body_Apply_Central_Impulse_Thunk'Unrestricted_Access);
         end if;
         if Body_Apply_Torque_Impulse /= null then
            Registry.Add_Virtual (Class, "_body_apply_torque_impulse",
              Body_Apply_Torque_Impulse_Thunk'Unrestricted_Access);
         end if;
         if Body_Apply_Impulse /= null then
            Registry.Add_Virtual (Class, "_body_apply_impulse", Body_Apply_Impulse_Thunk'Unrestricted_Access);
         end if;
         if Body_Apply_Central_Force /= null then
            Registry.Add_Virtual (Class, "_body_apply_central_force",
              Body_Apply_Central_Force_Thunk'Unrestricted_Access);
         end if;
         if Body_Apply_Force /= null then
            Registry.Add_Virtual (Class, "_body_apply_force", Body_Apply_Force_Thunk'Unrestricted_Access);
         end if;
         if Body_Apply_Torque /= null then
            Registry.Add_Virtual (Class, "_body_apply_torque", Body_Apply_Torque_Thunk'Unrestricted_Access);
         end if;
         if Body_Add_Constant_Central_Force /= null then
            Registry.Add_Virtual (Class, "_body_add_constant_central_force",
              Body_Add_Constant_Central_Force_Thunk'Unrestricted_Access);
         end if;
         if Body_Add_Constant_Force /= null then
            Registry.Add_Virtual (Class, "_body_add_constant_force", Body_Add_Constant_Force_Thunk'Unrestricted_Access);
         end if;
         if Body_Add_Constant_Torque /= null then
            Registry.Add_Virtual (Class, "_body_add_constant_torque",
              Body_Add_Constant_Torque_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Constant_Force /= null then
            Registry.Add_Virtual (Class, "_body_set_constant_force", Body_Set_Constant_Force_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Constant_Force /= null then
            Registry.Add_Virtual (Class, "_body_get_constant_force", Body_Get_Constant_Force_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Constant_Torque /= null then
            Registry.Add_Virtual (Class, "_body_set_constant_torque",
              Body_Set_Constant_Torque_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Constant_Torque /= null then
            Registry.Add_Virtual (Class, "_body_get_constant_torque",
              Body_Get_Constant_Torque_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Axis_Velocity /= null then
            Registry.Add_Virtual (Class, "_body_set_axis_velocity", Body_Set_Axis_Velocity_Thunk'Unrestricted_Access);
         end if;
         if Body_Add_Collision_Exception /= null then
            Registry.Add_Virtual (Class, "_body_add_collision_exception",
              Body_Add_Collision_Exception_Thunk'Unrestricted_Access);
         end if;
         if Body_Remove_Collision_Exception /= null then
            Registry.Add_Virtual (Class, "_body_remove_collision_exception",
              Body_Remove_Collision_Exception_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Collision_Exceptions /= null then
            Registry.Add_Virtual (Class, "_body_get_collision_exceptions",
              Body_Get_Collision_Exceptions_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Max_Contacts_Reported /= null then
            Registry.Add_Virtual (Class, "_body_set_max_contacts_reported",
              Body_Set_Max_Contacts_Reported_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Max_Contacts_Reported /= null then
            Registry.Add_Virtual (Class, "_body_get_max_contacts_reported",
              Body_Get_Max_Contacts_Reported_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Contacts_Reported_Depth_Threshold /= null then
            Registry.Add_Virtual (Class, "_body_set_contacts_reported_depth_threshold",
              Body_Set_Contacts_Reported_Depth_Threshold_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Contacts_Reported_Depth_Threshold /= null then
            Registry.Add_Virtual (Class, "_body_get_contacts_reported_depth_threshold",
              Body_Get_Contacts_Reported_Depth_Threshold_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Omit_Force_Integration /= null then
            Registry.Add_Virtual (Class, "_body_set_omit_force_integration",
              Body_Set_Omit_Force_Integration_Thunk'Unrestricted_Access);
         end if;
         if Body_Is_Omitting_Force_Integration /= null then
            Registry.Add_Virtual (Class, "_body_is_omitting_force_integration",
              Body_Is_Omitting_Force_Integration_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_State_Sync_Callback /= null then
            Registry.Add_Virtual (Class, "_body_set_state_sync_callback",
              Body_Set_State_Sync_Callback_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Force_Integration_Callback /= null then
            Registry.Add_Virtual (Class, "_body_set_force_integration_callback",
              Body_Set_Force_Integration_Callback_Thunk'Unrestricted_Access);
         end if;
         if Body_Collide_Shape /= null then
            Registry.Add_Virtual (Class, "_body_collide_shape", Body_Collide_Shape_Thunk'Unrestricted_Access);
         end if;
         if Body_Set_Pickable /= null then
            Registry.Add_Virtual (Class, "_body_set_pickable", Body_Set_Pickable_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Direct_State /= null then
            Registry.Add_Virtual (Class, "_body_get_direct_state", Body_Get_Direct_State_Thunk'Unrestricted_Access);
         end if;
         if Body_Test_Motion /= null then
            Registry.Add_Virtual (Class, "_body_test_motion", Body_Test_Motion_Thunk'Unrestricted_Access);
         end if;
         if Joint_Create /= null then
            Registry.Add_Virtual (Class, "_joint_create", Joint_Create_Thunk'Unrestricted_Access);
         end if;
         if Joint_Clear /= null then
            Registry.Add_Virtual (Class, "_joint_clear", Joint_Clear_Thunk'Unrestricted_Access);
         end if;
         if Joint_Set_Param /= null then
            Registry.Add_Virtual (Class, "_joint_set_param", Joint_Set_Param_Thunk'Unrestricted_Access);
         end if;
         if Joint_Get_Param /= null then
            Registry.Add_Virtual (Class, "_joint_get_param", Joint_Get_Param_Thunk'Unrestricted_Access);
         end if;
         if Joint_Disable_Collisions_Between_Bodies /= null then
            Registry.Add_Virtual (Class, "_joint_disable_collisions_between_bodies",
              Joint_Disable_Collisions_Between_Bodies_Thunk'Unrestricted_Access);
         end if;
         if Joint_Is_Disabled_Collisions_Between_Bodies /= null then
            Registry.Add_Virtual (Class, "_joint_is_disabled_collisions_between_bodies",
              Joint_Is_Disabled_Collisions_Between_Bodies_Thunk'Unrestricted_Access);
         end if;
         if Joint_Make_Pin /= null then
            Registry.Add_Virtual (Class, "_joint_make_pin", Joint_Make_Pin_Thunk'Unrestricted_Access);
         end if;
         if Joint_Make_Groove /= null then
            Registry.Add_Virtual (Class, "_joint_make_groove", Joint_Make_Groove_Thunk'Unrestricted_Access);
         end if;
         if Joint_Make_Damped_Spring /= null then
            Registry.Add_Virtual (Class, "_joint_make_damped_spring",
              Joint_Make_Damped_Spring_Thunk'Unrestricted_Access);
         end if;
         if Pin_Joint_Set_Flag /= null then
            Registry.Add_Virtual (Class, "_pin_joint_set_flag", Pin_Joint_Set_Flag_Thunk'Unrestricted_Access);
         end if;
         if Pin_Joint_Get_Flag /= null then
            Registry.Add_Virtual (Class, "_pin_joint_get_flag", Pin_Joint_Get_Flag_Thunk'Unrestricted_Access);
         end if;
         if Pin_Joint_Set_Param /= null then
            Registry.Add_Virtual (Class, "_pin_joint_set_param", Pin_Joint_Set_Param_Thunk'Unrestricted_Access);
         end if;
         if Pin_Joint_Get_Param /= null then
            Registry.Add_Virtual (Class, "_pin_joint_get_param", Pin_Joint_Get_Param_Thunk'Unrestricted_Access);
         end if;
         if Damped_Spring_Joint_Set_Param /= null then
            Registry.Add_Virtual (Class, "_damped_spring_joint_set_param",
              Damped_Spring_Joint_Set_Param_Thunk'Unrestricted_Access);
         end if;
         if Damped_Spring_Joint_Get_Param /= null then
            Registry.Add_Virtual (Class, "_damped_spring_joint_get_param",
              Damped_Spring_Joint_Get_Param_Thunk'Unrestricted_Access);
         end if;
         if Joint_Get_Type /= null then
            Registry.Add_Virtual (Class, "_joint_get_type", Joint_Get_Type_Thunk'Unrestricted_Access);
         end if;
         if Free_Rid /= null then
            Registry.Add_Virtual (Class, "_free_rid", Free_Rid_Thunk'Unrestricted_Access);
         end if;
         if Set_Active /= null then
            Registry.Add_Virtual (Class, "_set_active", Set_Active_Thunk'Unrestricted_Access);
         end if;
         if Init /= null then
            Registry.Add_Virtual (Class, "_init", Init_Thunk'Unrestricted_Access);
         end if;
         if Step /= null then
            Registry.Add_Virtual (Class, "_step", Step_Thunk'Unrestricted_Access);
         end if;
         if Sync /= null then
            Registry.Add_Virtual (Class, "_sync", Sync_Thunk'Unrestricted_Access);
         end if;
         if Flush_Queries /= null then
            Registry.Add_Virtual (Class, "_flush_queries", Flush_Queries_Thunk'Unrestricted_Access);
         end if;
         if End_Sync /= null then
            Registry.Add_Virtual (Class, "_end_sync", End_Sync_Thunk'Unrestricted_Access);
         end if;
         if Finish /= null then
            Registry.Add_Virtual (Class, "_finish", Finish_Thunk'Unrestricted_Access);
         end if;
         if Is_Flushing_Queries /= null then
            Registry.Add_Virtual (Class, "_is_flushing_queries", Is_Flushing_Queries_Thunk'Unrestricted_Access);
         end if;
         if Get_Process_Info /= null then
            Registry.Add_Virtual (Class, "_get_process_info", Get_Process_Info_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("PhysicsServer2DExtension", Godot.PhysicsServer2DExtension.PhysicsServer2DExtension'Tag,
        Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.PhysicsServer2DExtension;
