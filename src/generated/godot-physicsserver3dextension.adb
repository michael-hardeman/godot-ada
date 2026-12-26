--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsDirectBodyState3D;
with Godot.PhysicsDirectSpaceState3D;
with Godot.PhysicsServer3DRenderingServerHandler;
with Godot.Runtime;
with Godot.Virtuals;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.PhysicsServer3DExtension;

package body Godot.PhysicsServer3DExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsServer3DExtension.PhysicsServer3DExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicsServer3DExtension'Class is
   begin
      return PhysicsServer3DExtension'Class (Runtime.Construct_Object ("PhysicsServer3DExtension",
        PhysicsServer3DExtension'Tag));
   end Create;

   Body_Test_Motion_Is_Excluding_Body_Bind : Runtime.Method_Cache;

   function Body_Test_Motion_Is_Excluding_Body
     (Self       : Godot.PhysicsServer3DExtension.PhysicsServer3DExtension;
      Body_Value : Godot.RID) return Boolean is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Body_Test_Motion_Is_Excluding_Body_Bind, "PhysicsServer3DExtension",
         "body_test_motion_is_excluding_body", 4155700596, Runtime.Not_Null (Godot.Handle (Self)),
         [Body_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Body_Test_Motion_Is_Excluding_Body;

   Body_Test_Motion_Is_Excluding_Object_Bind : Runtime.Method_Cache;

   function Body_Test_Motion_Is_Excluding_Object
     (Self   : Godot.PhysicsServer3DExtension.PhysicsServer3DExtension;
      Object : Interfaces.Unsigned_64) return Boolean is
      Object_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Object);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Body_Test_Motion_Is_Excluding_Object_Bind, "PhysicsServer3DExtension",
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
        is new Godot.Virtuals.PhysicsServer3DExtension.World_Boundary_Shape_Create
          (Extended, World_Boundary_Shape_Create_Callback);
      Separation_Ray_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Separation_Ray_Shape_Create;
      procedure Separation_Ray_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Separation_Ray_Shape_Create
          (Extended, Separation_Ray_Shape_Create_Callback);
      Sphere_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Sphere_Shape_Create;
      procedure Sphere_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Sphere_Shape_Create
          (Extended, Sphere_Shape_Create_Callback);
      Box_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Box_Shape_Create;
      procedure Box_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Box_Shape_Create
          (Extended, Box_Shape_Create_Callback);
      Capsule_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Capsule_Shape_Create;
      procedure Capsule_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Capsule_Shape_Create
          (Extended, Capsule_Shape_Create_Callback);
      Cylinder_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Cylinder_Shape_Create;
      procedure Cylinder_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Cylinder_Shape_Create
          (Extended, Cylinder_Shape_Create_Callback);
      Convex_Polygon_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Convex_Polygon_Shape_Create;
      procedure Convex_Polygon_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Convex_Polygon_Shape_Create
          (Extended, Convex_Polygon_Shape_Create_Callback);
      Concave_Polygon_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Concave_Polygon_Shape_Create;
      procedure Concave_Polygon_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Concave_Polygon_Shape_Create
          (Extended, Concave_Polygon_Shape_Create_Callback);
      Heightmap_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Heightmap_Shape_Create;
      procedure Heightmap_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Heightmap_Shape_Create
          (Extended, Heightmap_Shape_Create_Callback);
      Custom_Shape_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Custom_Shape_Create;
      procedure Custom_Shape_Create_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Custom_Shape_Create
          (Extended, Custom_Shape_Create_Callback);
      Shape_Set_Data_Callback :
        access procedure
          (Self  : in out Extended;
           Shape : Godot.RID;
           Data  : Godot.Variant) := Shape_Set_Data;
      procedure Shape_Set_Data_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Shape_Set_Data
          (Extended, Shape_Set_Data_Callback);
      Shape_Set_Custom_Solver_Bias_Callback :
        access procedure
          (Self  : in out Extended;
           Shape : Godot.RID;
           Bias  : Float) := Shape_Set_Custom_Solver_Bias;
      procedure Shape_Set_Custom_Solver_Bias_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Shape_Set_Custom_Solver_Bias
          (Extended, Shape_Set_Custom_Solver_Bias_Callback);
      Shape_Set_Margin_Callback :
        access procedure
          (Self   : in out Extended;
           Shape  : Godot.RID;
           Margin : Float) := Shape_Set_Margin;
      procedure Shape_Set_Margin_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Shape_Set_Margin
          (Extended, Shape_Set_Margin_Callback);
      Shape_Get_Margin_Callback :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Float := Shape_Get_Margin;
      procedure Shape_Get_Margin_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Shape_Get_Margin
          (Extended, Shape_Get_Margin_Callback);
      Shape_Get_Type_Callback :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Godot.PhysicsServer3D.ShapeType := Shape_Get_Type;
      procedure Shape_Get_Type_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Shape_Get_Type
          (Extended, Shape_Get_Type_Callback);
      Shape_Get_Data_Callback :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Godot.Variant := Shape_Get_Data;
      procedure Shape_Get_Data_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Shape_Get_Data
          (Extended, Shape_Get_Data_Callback);
      Shape_Get_Custom_Solver_Bias_Callback :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Float := Shape_Get_Custom_Solver_Bias;
      procedure Shape_Get_Custom_Solver_Bias_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Shape_Get_Custom_Solver_Bias
          (Extended, Shape_Get_Custom_Solver_Bias_Callback);
      Space_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Space_Create;
      procedure Space_Create_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Space_Create
          (Extended, Space_Create_Callback);
      Space_Set_Active_Callback :
        access procedure
          (Self   : in out Extended;
           Space  : Godot.RID;
           Active : Boolean) := Space_Set_Active;
      procedure Space_Set_Active_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Space_Set_Active
          (Extended, Space_Set_Active_Callback);
      Space_Is_Active_Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Boolean := Space_Is_Active;
      procedure Space_Is_Active_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Space_Is_Active
          (Extended, Space_Is_Active_Callback);
      Space_Set_Param_Callback :
        access procedure
          (Self  : in out Extended;
           Space : Godot.RID;
           Param : Godot.PhysicsServer3D.SpaceParameter;
           Value : Float) := Space_Set_Param;
      procedure Space_Set_Param_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Space_Set_Param
          (Extended, Space_Set_Param_Callback);
      Space_Get_Param_Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID;
           Param : Godot.PhysicsServer3D.SpaceParameter)
          return Float := Space_Get_Param;
      procedure Space_Get_Param_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Space_Get_Param
          (Extended, Space_Get_Param_Callback);
      Space_Get_Direct_State_Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class := Space_Get_Direct_State;
      procedure Space_Get_Direct_State_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Space_Get_Direct_State
          (Extended, Space_Get_Direct_State_Callback);
      Space_Set_Debug_Contacts_Callback :
        access procedure
          (Self         : in out Extended;
           Space        : Godot.RID;
           Max_Contacts : Integer) := Space_Set_Debug_Contacts;
      procedure Space_Set_Debug_Contacts_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Space_Set_Debug_Contacts
          (Extended, Space_Set_Debug_Contacts_Callback);
      Space_Get_Contacts_Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Godot.PackedVector3Array := Space_Get_Contacts;
      procedure Space_Get_Contacts_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Space_Get_Contacts
          (Extended, Space_Get_Contacts_Callback);
      Space_Get_Contact_Count_Callback :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Integer := Space_Get_Contact_Count;
      procedure Space_Get_Contact_Count_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Space_Get_Contact_Count
          (Extended, Space_Get_Contact_Count_Callback);
      Area_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Area_Create;
      procedure Area_Create_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Create
          (Extended, Area_Create_Callback);
      Area_Set_Space_Callback :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Space : Godot.RID) := Area_Set_Space;
      procedure Area_Set_Space_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Set_Space
          (Extended, Area_Set_Space_Callback);
      Area_Get_Space_Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Godot.RID := Area_Get_Space;
      procedure Area_Get_Space_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Get_Space
          (Extended, Area_Get_Space_Callback);
      Area_Add_Shape_Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape     : Godot.RID;
           Transform : Godot.Transform3D;
           Disabled  : Boolean) := Area_Add_Shape;
      procedure Area_Add_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Add_Shape
          (Extended, Area_Add_Shape_Callback);
      Area_Set_Shape_Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Shape     : Godot.RID) := Area_Set_Shape;
      procedure Area_Set_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Set_Shape
          (Extended, Area_Set_Shape_Callback);
      Area_Set_Shape_Transform_Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Transform : Godot.Transform3D) := Area_Set_Shape_Transform;
      procedure Area_Set_Shape_Transform_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Set_Shape_Transform
          (Extended, Area_Set_Shape_Transform_Callback);
      Area_Set_Shape_Disabled_Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Disabled  : Boolean) := Area_Set_Shape_Disabled;
      procedure Area_Set_Shape_Disabled_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Set_Shape_Disabled
          (Extended, Area_Set_Shape_Disabled_Callback);
      Area_Get_Shape_Count_Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Integer := Area_Get_Shape_Count;
      procedure Area_Get_Shape_Count_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Get_Shape_Count
          (Extended, Area_Get_Shape_Count_Callback);
      Area_Get_Shape_Callback :
        access function
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer)
          return Godot.RID := Area_Get_Shape;
      procedure Area_Get_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Get_Shape
          (Extended, Area_Get_Shape_Callback);
      Area_Get_Shape_Transform_Callback :
        access function
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer)
          return Godot.Transform3D := Area_Get_Shape_Transform;
      procedure Area_Get_Shape_Transform_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Get_Shape_Transform
          (Extended, Area_Get_Shape_Transform_Callback);
      Area_Remove_Shape_Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer) := Area_Remove_Shape;
      procedure Area_Remove_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Remove_Shape
          (Extended, Area_Remove_Shape_Callback);
      Area_Clear_Shapes_Callback :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID) := Area_Clear_Shapes;
      procedure Area_Clear_Shapes_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Clear_Shapes
          (Extended, Area_Clear_Shapes_Callback);
      Area_Attach_Object_Instance_Id_Callback :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID;
           Id   : Interfaces.Unsigned_64) := Area_Attach_Object_Instance_Id;
      procedure Area_Attach_Object_Instance_Id_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Attach_Object_Instance_Id
          (Extended, Area_Attach_Object_Instance_Id_Callback);
      Area_Get_Object_Instance_Id_Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_64 := Area_Get_Object_Instance_Id;
      procedure Area_Get_Object_Instance_Id_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Get_Object_Instance_Id
          (Extended, Area_Get_Object_Instance_Id_Callback);
      Area_Set_Param_Callback :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Param : Godot.PhysicsServer3D.AreaParameter;
           Value : Godot.Variant) := Area_Set_Param;
      procedure Area_Set_Param_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Set_Param
          (Extended, Area_Set_Param_Callback);
      Area_Set_Transform_Callback :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Transform : Godot.Transform3D) := Area_Set_Transform;
      procedure Area_Set_Transform_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Set_Transform
          (Extended, Area_Set_Transform_Callback);
      Area_Get_Param_Callback :
        access function
          (Self  : in out Extended;
           Area  : Godot.RID;
           Param : Godot.PhysicsServer3D.AreaParameter)
          return Godot.Variant := Area_Get_Param;
      procedure Area_Get_Param_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Get_Param
          (Extended, Area_Get_Param_Callback);
      Area_Get_Transform_Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Godot.Transform3D := Area_Get_Transform;
      procedure Area_Get_Transform_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Get_Transform
          (Extended, Area_Get_Transform_Callback);
      Area_Set_Collision_Layer_Callback :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Layer : Interfaces.Unsigned_32) := Area_Set_Collision_Layer;
      procedure Area_Set_Collision_Layer_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Set_Collision_Layer
          (Extended, Area_Set_Collision_Layer_Callback);
      Area_Get_Collision_Layer_Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_32 := Area_Get_Collision_Layer;
      procedure Area_Get_Collision_Layer_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Get_Collision_Layer
          (Extended, Area_Get_Collision_Layer_Callback);
      Area_Set_Collision_Mask_Callback :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID;
           Mask : Interfaces.Unsigned_32) := Area_Set_Collision_Mask;
      procedure Area_Set_Collision_Mask_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Set_Collision_Mask
          (Extended, Area_Set_Collision_Mask_Callback);
      Area_Get_Collision_Mask_Callback :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_32 := Area_Get_Collision_Mask;
      procedure Area_Get_Collision_Mask_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Get_Collision_Mask
          (Extended, Area_Get_Collision_Mask_Callback);
      Area_Set_Monitorable_Callback :
        access procedure
          (Self        : in out Extended;
           Area        : Godot.RID;
           Monitorable : Boolean) := Area_Set_Monitorable;
      procedure Area_Set_Monitorable_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Set_Monitorable
          (Extended, Area_Set_Monitorable_Callback);
      Area_Set_Ray_Pickable_Callback :
        access procedure
          (Self   : in out Extended;
           Area   : Godot.RID;
           Enable : Boolean) := Area_Set_Ray_Pickable;
      procedure Area_Set_Ray_Pickable_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Set_Ray_Pickable
          (Extended, Area_Set_Ray_Pickable_Callback);
      Area_Set_Monitor_Callback_Callback :
        access procedure
          (Self           : in out Extended;
           Area           : Godot.RID;
           Callback_Value : Godot.Callable) := Area_Set_Monitor_Callback;
      procedure Area_Set_Monitor_Callback_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Set_Monitor_Callback
          (Extended, Area_Set_Monitor_Callback_Callback);
      Area_Set_Area_Monitor_Callback_Callback :
        access procedure
          (Self           : in out Extended;
           Area           : Godot.RID;
           Callback_Value : Godot.Callable) := Area_Set_Area_Monitor_Callback;
      procedure Area_Set_Area_Monitor_Callback_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Area_Set_Area_Monitor_Callback
          (Extended, Area_Set_Area_Monitor_Callback_Callback);
      Body_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Body_Create;
      procedure Body_Create_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Create
          (Extended, Body_Create_Callback);
      Body_Set_Space_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Space      : Godot.RID) := Body_Set_Space;
      procedure Body_Set_Space_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Space
          (Extended, Body_Set_Space_Callback);
      Body_Get_Space_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.RID := Body_Get_Space;
      procedure Body_Get_Space_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_Space
          (Extended, Body_Get_Space_Callback);
      Body_Set_Mode_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mode       : Godot.PhysicsServer3D.BodyMode) := Body_Set_Mode;
      procedure Body_Set_Mode_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Mode
          (Extended, Body_Set_Mode_Callback);
      Body_Get_Mode_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsServer3D.BodyMode := Body_Get_Mode;
      procedure Body_Get_Mode_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_Mode
          (Extended, Body_Get_Mode_Callback);
      Body_Add_Shape_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape      : Godot.RID;
           Transform  : Godot.Transform3D;
           Disabled   : Boolean) := Body_Add_Shape;
      procedure Body_Add_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Add_Shape
          (Extended, Body_Add_Shape_Callback);
      Body_Set_Shape_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Shape      : Godot.RID) := Body_Set_Shape;
      procedure Body_Set_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Shape
          (Extended, Body_Set_Shape_Callback);
      Body_Set_Shape_Transform_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Transform  : Godot.Transform3D) := Body_Set_Shape_Transform;
      procedure Body_Set_Shape_Transform_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Shape_Transform
          (Extended, Body_Set_Shape_Transform_Callback);
      Body_Set_Shape_Disabled_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Disabled   : Boolean) := Body_Set_Shape_Disabled;
      procedure Body_Set_Shape_Disabled_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Shape_Disabled
          (Extended, Body_Set_Shape_Disabled_Callback);
      Body_Get_Shape_Count_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Integer := Body_Get_Shape_Count;
      procedure Body_Get_Shape_Count_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_Shape_Count
          (Extended, Body_Get_Shape_Count_Callback);
      Body_Get_Shape_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer)
          return Godot.RID := Body_Get_Shape;
      procedure Body_Get_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_Shape
          (Extended, Body_Get_Shape_Callback);
      Body_Get_Shape_Transform_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer)
          return Godot.Transform3D := Body_Get_Shape_Transform;
      procedure Body_Get_Shape_Transform_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_Shape_Transform
          (Extended, Body_Get_Shape_Transform_Callback);
      Body_Remove_Shape_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer) := Body_Remove_Shape;
      procedure Body_Remove_Shape_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Remove_Shape
          (Extended, Body_Remove_Shape_Callback);
      Body_Clear_Shapes_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID) := Body_Clear_Shapes;
      procedure Body_Clear_Shapes_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Clear_Shapes
          (Extended, Body_Clear_Shapes_Callback);
      Body_Attach_Object_Instance_Id_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Id         : Interfaces.Unsigned_64) := Body_Attach_Object_Instance_Id;
      procedure Body_Attach_Object_Instance_Id_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Attach_Object_Instance_Id
          (Extended, Body_Attach_Object_Instance_Id_Callback);
      Body_Get_Object_Instance_Id_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_64 := Body_Get_Object_Instance_Id;
      procedure Body_Get_Object_Instance_Id_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_Object_Instance_Id
          (Extended, Body_Get_Object_Instance_Id_Callback);
      Body_Set_Enable_Continuous_Collision_Detection_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Enable     : Boolean) := Body_Set_Enable_Continuous_Collision_Detection;
      procedure Body_Set_Enable_Continuous_Collision_Detection_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Enable_Continuous_Collision_Detection
          (Extended, Body_Set_Enable_Continuous_Collision_Detection_Callback);
      Body_Is_Continuous_Collision_Detection_Enabled_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Boolean := Body_Is_Continuous_Collision_Detection_Enabled;
      procedure Body_Is_Continuous_Collision_Detection_Enabled_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Is_Continuous_Collision_Detection_Enabled
          (Extended, Body_Is_Continuous_Collision_Detection_Enabled_Callback);
      Body_Set_Collision_Layer_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Layer      : Interfaces.Unsigned_32) := Body_Set_Collision_Layer;
      procedure Body_Set_Collision_Layer_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Collision_Layer
          (Extended, Body_Set_Collision_Layer_Callback);
      Body_Get_Collision_Layer_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32 := Body_Get_Collision_Layer;
      procedure Body_Get_Collision_Layer_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_Collision_Layer
          (Extended, Body_Get_Collision_Layer_Callback);
      Body_Set_Collision_Mask_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mask       : Interfaces.Unsigned_32) := Body_Set_Collision_Mask;
      procedure Body_Set_Collision_Mask_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Collision_Mask
          (Extended, Body_Set_Collision_Mask_Callback);
      Body_Get_Collision_Mask_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32 := Body_Get_Collision_Mask;
      procedure Body_Get_Collision_Mask_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_Collision_Mask
          (Extended, Body_Get_Collision_Mask_Callback);
      Body_Set_Collision_Priority_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Priority   : Float) := Body_Set_Collision_Priority;
      procedure Body_Set_Collision_Priority_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Collision_Priority
          (Extended, Body_Set_Collision_Priority_Callback);
      Body_Get_Collision_Priority_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := Body_Get_Collision_Priority;
      procedure Body_Get_Collision_Priority_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_Collision_Priority
          (Extended, Body_Get_Collision_Priority_Callback);
      Body_Set_User_Flags_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Flags      : Interfaces.Unsigned_32) := Body_Set_User_Flags;
      procedure Body_Set_User_Flags_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_User_Flags
          (Extended, Body_Set_User_Flags_Callback);
      Body_Get_User_Flags_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32 := Body_Get_User_Flags;
      procedure Body_Get_User_Flags_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_User_Flags
          (Extended, Body_Get_User_Flags_Callback);
      Body_Set_Param_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Param      : Godot.PhysicsServer3D.BodyParameter;
           Value      : Godot.Variant) := Body_Set_Param;
      procedure Body_Set_Param_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Param
          (Extended, Body_Set_Param_Callback);
      Body_Get_Param_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Param      : Godot.PhysicsServer3D.BodyParameter)
          return Godot.Variant := Body_Get_Param;
      procedure Body_Get_Param_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_Param
          (Extended, Body_Get_Param_Callback);
      Body_Reset_Mass_Properties_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID) := Body_Reset_Mass_Properties;
      procedure Body_Reset_Mass_Properties_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Reset_Mass_Properties
          (Extended, Body_Reset_Mass_Properties_Callback);
      Body_Set_State_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer3D.BodyState;
           Value      : Godot.Variant) := Body_Set_State;
      procedure Body_Set_State_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_State
          (Extended, Body_Set_State_Callback);
      Body_Get_State_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer3D.BodyState)
          return Godot.Variant := Body_Get_State;
      procedure Body_Get_State_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_State
          (Extended, Body_Get_State_Callback);
      Body_Apply_Central_Impulse_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector3) := Body_Apply_Central_Impulse;
      procedure Body_Apply_Central_Impulse_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Apply_Central_Impulse
          (Extended, Body_Apply_Central_Impulse_Callback);
      Body_Apply_Impulse_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector3;
           Position   : Godot.Vector3) := Body_Apply_Impulse;
      procedure Body_Apply_Impulse_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Apply_Impulse
          (Extended, Body_Apply_Impulse_Callback);
      Body_Apply_Torque_Impulse_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector3) := Body_Apply_Torque_Impulse;
      procedure Body_Apply_Torque_Impulse_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Apply_Torque_Impulse
          (Extended, Body_Apply_Torque_Impulse_Callback);
      Body_Apply_Central_Force_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3) := Body_Apply_Central_Force;
      procedure Body_Apply_Central_Force_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Apply_Central_Force
          (Extended, Body_Apply_Central_Force_Callback);
      Body_Apply_Force_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3;
           Position   : Godot.Vector3) := Body_Apply_Force;
      procedure Body_Apply_Force_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Apply_Force
          (Extended, Body_Apply_Force_Callback);
      Body_Apply_Torque_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Godot.Vector3) := Body_Apply_Torque;
      procedure Body_Apply_Torque_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Apply_Torque
          (Extended, Body_Apply_Torque_Callback);
      Body_Add_Constant_Central_Force_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3) := Body_Add_Constant_Central_Force;
      procedure Body_Add_Constant_Central_Force_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Add_Constant_Central_Force
          (Extended, Body_Add_Constant_Central_Force_Callback);
      Body_Add_Constant_Force_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3;
           Position   : Godot.Vector3) := Body_Add_Constant_Force;
      procedure Body_Add_Constant_Force_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Add_Constant_Force
          (Extended, Body_Add_Constant_Force_Callback);
      Body_Add_Constant_Torque_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Godot.Vector3) := Body_Add_Constant_Torque;
      procedure Body_Add_Constant_Torque_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Add_Constant_Torque
          (Extended, Body_Add_Constant_Torque_Callback);
      Body_Set_Constant_Force_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3) := Body_Set_Constant_Force;
      procedure Body_Set_Constant_Force_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Constant_Force
          (Extended, Body_Set_Constant_Force_Callback);
      Body_Get_Constant_Force_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.Vector3 := Body_Get_Constant_Force;
      procedure Body_Get_Constant_Force_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_Constant_Force
          (Extended, Body_Get_Constant_Force_Callback);
      Body_Set_Constant_Torque_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Godot.Vector3) := Body_Set_Constant_Torque;
      procedure Body_Set_Constant_Torque_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Constant_Torque
          (Extended, Body_Set_Constant_Torque_Callback);
      Body_Get_Constant_Torque_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.Vector3 := Body_Get_Constant_Torque;
      procedure Body_Get_Constant_Torque_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_Constant_Torque
          (Extended, Body_Get_Constant_Torque_Callback);
      Body_Set_Axis_Velocity_Callback :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Axis_Velocity : Godot.Vector3) := Body_Set_Axis_Velocity;
      procedure Body_Set_Axis_Velocity_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Axis_Velocity
          (Extended, Body_Set_Axis_Velocity_Callback);
      Body_Set_Axis_Lock_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Axis       : Godot.PhysicsServer3D.BodyAxis;
           Lock       : Boolean) := Body_Set_Axis_Lock;
      procedure Body_Set_Axis_Lock_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Axis_Lock
          (Extended, Body_Set_Axis_Lock_Callback);
      Body_Is_Axis_Locked_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Axis       : Godot.PhysicsServer3D.BodyAxis)
          return Boolean := Body_Is_Axis_Locked;
      procedure Body_Is_Axis_Locked_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Is_Axis_Locked
          (Extended, Body_Is_Axis_Locked_Callback);
      Body_Add_Collision_Exception_Callback :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Excepted_Body : Godot.RID) := Body_Add_Collision_Exception;
      procedure Body_Add_Collision_Exception_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Add_Collision_Exception
          (Extended, Body_Add_Collision_Exception_Callback);
      Body_Remove_Collision_Exception_Callback :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Excepted_Body : Godot.RID) := Body_Remove_Collision_Exception;
      procedure Body_Remove_Collision_Exception_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Remove_Collision_Exception
          (Extended, Body_Remove_Collision_Exception_Callback);
      Body_Get_Collision_Exceptions_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.GArray := Body_Get_Collision_Exceptions;
      procedure Body_Get_Collision_Exceptions_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_Collision_Exceptions
          (Extended, Body_Get_Collision_Exceptions_Callback);
      Body_Set_Max_Contacts_Reported_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Amount     : Integer) := Body_Set_Max_Contacts_Reported;
      procedure Body_Set_Max_Contacts_Reported_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Max_Contacts_Reported
          (Extended, Body_Set_Max_Contacts_Reported_Callback);
      Body_Get_Max_Contacts_Reported_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Integer := Body_Get_Max_Contacts_Reported;
      procedure Body_Get_Max_Contacts_Reported_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_Max_Contacts_Reported
          (Extended, Body_Get_Max_Contacts_Reported_Callback);
      Body_Set_Contacts_Reported_Depth_Threshold_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Threshold  : Float) := Body_Set_Contacts_Reported_Depth_Threshold;
      procedure Body_Set_Contacts_Reported_Depth_Threshold_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Contacts_Reported_Depth_Threshold
          (Extended, Body_Set_Contacts_Reported_Depth_Threshold_Callback);
      Body_Get_Contacts_Reported_Depth_Threshold_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := Body_Get_Contacts_Reported_Depth_Threshold;
      procedure Body_Get_Contacts_Reported_Depth_Threshold_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_Contacts_Reported_Depth_Threshold
          (Extended, Body_Get_Contacts_Reported_Depth_Threshold_Callback);
      Body_Set_Omit_Force_Integration_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Enable     : Boolean) := Body_Set_Omit_Force_Integration;
      procedure Body_Set_Omit_Force_Integration_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Omit_Force_Integration
          (Extended, Body_Set_Omit_Force_Integration_Callback);
      Body_Is_Omitting_Force_Integration_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Boolean := Body_Is_Omitting_Force_Integration;
      procedure Body_Is_Omitting_Force_Integration_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Is_Omitting_Force_Integration
          (Extended, Body_Is_Omitting_Force_Integration_Callback);
      Body_Set_State_Sync_Callback_Callback :
        access procedure
          (Self           : in out Extended;
           Body_Value     : Godot.RID;
           Callable_Value : Godot.Callable) := Body_Set_State_Sync_Callback;
      procedure Body_Set_State_Sync_Callback_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_State_Sync_Callback
          (Extended, Body_Set_State_Sync_Callback_Callback);
      Body_Set_Force_Integration_Callback_Callback :
        access procedure
          (Self           : in out Extended;
           Body_Value     : Godot.RID;
           Callable_Value : Godot.Callable;
           Userdata       : Godot.Variant) := Body_Set_Force_Integration_Callback;
      procedure Body_Set_Force_Integration_Callback_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Force_Integration_Callback
          (Extended, Body_Set_Force_Integration_Callback_Callback);
      Body_Set_Ray_Pickable_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Enable     : Boolean) := Body_Set_Ray_Pickable;
      procedure Body_Set_Ray_Pickable_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Set_Ray_Pickable
          (Extended, Body_Set_Ray_Pickable_Callback);
      Body_Test_Motion_Callback :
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
          return Boolean := Body_Test_Motion;
      procedure Body_Test_Motion_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Test_Motion
          (Extended, Body_Test_Motion_Callback);
      Body_Get_Direct_State_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Class := Body_Get_Direct_State;
      procedure Body_Get_Direct_State_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Body_Get_Direct_State
          (Extended, Body_Get_Direct_State_Callback);
      Soft_Body_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Soft_Body_Create;
      procedure Soft_Body_Create_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Create
          (Extended, Soft_Body_Create_Callback);
      Soft_Body_Update_Rendering_Server_Callback :
        access procedure
          (Self                     : in out Extended;
           Body_Value               : Godot.RID;
           Rendering_Server_Handler :
               Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler'Class) :=
             Soft_Body_Update_Rendering_Server;
      procedure Soft_Body_Update_Rendering_Server_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Update_Rendering_Server
          (Extended, Soft_Body_Update_Rendering_Server_Callback);
      Soft_Body_Set_Space_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Space      : Godot.RID) := Soft_Body_Set_Space;
      procedure Soft_Body_Set_Space_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Set_Space
          (Extended, Soft_Body_Set_Space_Callback);
      Soft_Body_Get_Space_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.RID := Soft_Body_Get_Space;
      procedure Soft_Body_Get_Space_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Get_Space
          (Extended, Soft_Body_Get_Space_Callback);
      Soft_Body_Set_Ray_Pickable_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Enable     : Boolean) := Soft_Body_Set_Ray_Pickable;
      procedure Soft_Body_Set_Ray_Pickable_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Set_Ray_Pickable
          (Extended, Soft_Body_Set_Ray_Pickable_Callback);
      Soft_Body_Set_Collision_Layer_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Layer      : Interfaces.Unsigned_32) := Soft_Body_Set_Collision_Layer;
      procedure Soft_Body_Set_Collision_Layer_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Set_Collision_Layer
          (Extended, Soft_Body_Set_Collision_Layer_Callback);
      Soft_Body_Get_Collision_Layer_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32 := Soft_Body_Get_Collision_Layer;
      procedure Soft_Body_Get_Collision_Layer_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Get_Collision_Layer
          (Extended, Soft_Body_Get_Collision_Layer_Callback);
      Soft_Body_Set_Collision_Mask_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mask       : Interfaces.Unsigned_32) := Soft_Body_Set_Collision_Mask;
      procedure Soft_Body_Set_Collision_Mask_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Set_Collision_Mask
          (Extended, Soft_Body_Set_Collision_Mask_Callback);
      Soft_Body_Get_Collision_Mask_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32 := Soft_Body_Get_Collision_Mask;
      procedure Soft_Body_Get_Collision_Mask_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Get_Collision_Mask
          (Extended, Soft_Body_Get_Collision_Mask_Callback);
      Soft_Body_Add_Collision_Exception_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Body_B     : Godot.RID) := Soft_Body_Add_Collision_Exception;
      procedure Soft_Body_Add_Collision_Exception_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Add_Collision_Exception
          (Extended, Soft_Body_Add_Collision_Exception_Callback);
      Soft_Body_Remove_Collision_Exception_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Body_B     : Godot.RID) := Soft_Body_Remove_Collision_Exception;
      procedure Soft_Body_Remove_Collision_Exception_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Remove_Collision_Exception
          (Extended, Soft_Body_Remove_Collision_Exception_Callback);
      Soft_Body_Get_Collision_Exceptions_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.GArray := Soft_Body_Get_Collision_Exceptions;
      procedure Soft_Body_Get_Collision_Exceptions_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Get_Collision_Exceptions
          (Extended, Soft_Body_Get_Collision_Exceptions_Callback);
      Soft_Body_Set_State_Callback :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           State         : Godot.PhysicsServer3D.BodyState;
           Variant_Value : Godot.Variant) := Soft_Body_Set_State;
      procedure Soft_Body_Set_State_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Set_State
          (Extended, Soft_Body_Set_State_Callback);
      Soft_Body_Get_State_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer3D.BodyState)
          return Godot.Variant := Soft_Body_Get_State;
      procedure Soft_Body_Get_State_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Get_State
          (Extended, Soft_Body_Get_State_Callback);
      Soft_Body_Set_Transform_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Transform  : Godot.Transform3D) := Soft_Body_Set_Transform;
      procedure Soft_Body_Set_Transform_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Set_Transform
          (Extended, Soft_Body_Set_Transform_Callback);
      Soft_Body_Set_Simulation_Precision_Callback :
        access procedure
          (Self                 : in out Extended;
           Body_Value           : Godot.RID;
           Simulation_Precision : Integer) := Soft_Body_Set_Simulation_Precision;
      procedure Soft_Body_Set_Simulation_Precision_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Set_Simulation_Precision
          (Extended, Soft_Body_Set_Simulation_Precision_Callback);
      Soft_Body_Get_Simulation_Precision_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Integer := Soft_Body_Get_Simulation_Precision;
      procedure Soft_Body_Get_Simulation_Precision_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Get_Simulation_Precision
          (Extended, Soft_Body_Get_Simulation_Precision_Callback);
      Soft_Body_Set_Total_Mass_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Total_Mass : Float) := Soft_Body_Set_Total_Mass;
      procedure Soft_Body_Set_Total_Mass_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Set_Total_Mass
          (Extended, Soft_Body_Set_Total_Mass_Callback);
      Soft_Body_Get_Total_Mass_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := Soft_Body_Get_Total_Mass;
      procedure Soft_Body_Get_Total_Mass_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Get_Total_Mass
          (Extended, Soft_Body_Get_Total_Mass_Callback);
      Soft_Body_Set_Linear_Stiffness_Callback :
        access procedure
          (Self             : in out Extended;
           Body_Value       : Godot.RID;
           Linear_Stiffness : Float) := Soft_Body_Set_Linear_Stiffness;
      procedure Soft_Body_Set_Linear_Stiffness_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Set_Linear_Stiffness
          (Extended, Soft_Body_Set_Linear_Stiffness_Callback);
      Soft_Body_Get_Linear_Stiffness_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := Soft_Body_Get_Linear_Stiffness;
      procedure Soft_Body_Get_Linear_Stiffness_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Get_Linear_Stiffness
          (Extended, Soft_Body_Get_Linear_Stiffness_Callback);
      Soft_Body_Set_Shrinking_Factor_Callback :
        access procedure
          (Self             : in out Extended;
           Body_Value       : Godot.RID;
           Shrinking_Factor : Float) := Soft_Body_Set_Shrinking_Factor;
      procedure Soft_Body_Set_Shrinking_Factor_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Set_Shrinking_Factor
          (Extended, Soft_Body_Set_Shrinking_Factor_Callback);
      Soft_Body_Get_Shrinking_Factor_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := Soft_Body_Get_Shrinking_Factor;
      procedure Soft_Body_Get_Shrinking_Factor_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Get_Shrinking_Factor
          (Extended, Soft_Body_Get_Shrinking_Factor_Callback);
      Soft_Body_Set_Pressure_Coefficient_Callback :
        access procedure
          (Self                 : in out Extended;
           Body_Value           : Godot.RID;
           Pressure_Coefficient : Float) := Soft_Body_Set_Pressure_Coefficient;
      procedure Soft_Body_Set_Pressure_Coefficient_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Set_Pressure_Coefficient
          (Extended, Soft_Body_Set_Pressure_Coefficient_Callback);
      Soft_Body_Get_Pressure_Coefficient_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := Soft_Body_Get_Pressure_Coefficient;
      procedure Soft_Body_Get_Pressure_Coefficient_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Get_Pressure_Coefficient
          (Extended, Soft_Body_Get_Pressure_Coefficient_Callback);
      Soft_Body_Set_Damping_Coefficient_Callback :
        access procedure
          (Self                : in out Extended;
           Body_Value          : Godot.RID;
           Damping_Coefficient : Float) := Soft_Body_Set_Damping_Coefficient;
      procedure Soft_Body_Set_Damping_Coefficient_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Set_Damping_Coefficient
          (Extended, Soft_Body_Set_Damping_Coefficient_Callback);
      Soft_Body_Get_Damping_Coefficient_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := Soft_Body_Get_Damping_Coefficient;
      procedure Soft_Body_Get_Damping_Coefficient_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Get_Damping_Coefficient
          (Extended, Soft_Body_Get_Damping_Coefficient_Callback);
      Soft_Body_Set_Drag_Coefficient_Callback :
        access procedure
          (Self             : in out Extended;
           Body_Value       : Godot.RID;
           Drag_Coefficient : Float) := Soft_Body_Set_Drag_Coefficient;
      procedure Soft_Body_Set_Drag_Coefficient_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Set_Drag_Coefficient
          (Extended, Soft_Body_Set_Drag_Coefficient_Callback);
      Soft_Body_Get_Drag_Coefficient_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := Soft_Body_Get_Drag_Coefficient;
      procedure Soft_Body_Get_Drag_Coefficient_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Get_Drag_Coefficient
          (Extended, Soft_Body_Get_Drag_Coefficient_Callback);
      Soft_Body_Set_Mesh_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mesh       : Godot.RID) := Soft_Body_Set_Mesh;
      procedure Soft_Body_Set_Mesh_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Set_Mesh
          (Extended, Soft_Body_Set_Mesh_Callback);
      Soft_Body_Get_Bounds_Callback :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.AABB := Soft_Body_Get_Bounds;
      procedure Soft_Body_Get_Bounds_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Get_Bounds
          (Extended, Soft_Body_Get_Bounds_Callback);
      Soft_Body_Move_Point_Callback :
        access procedure
          (Self            : in out Extended;
           Body_Value      : Godot.RID;
           Point_Index     : Integer;
           Global_Position : Godot.Vector3) := Soft_Body_Move_Point;
      procedure Soft_Body_Move_Point_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Move_Point
          (Extended, Soft_Body_Move_Point_Callback);
      Soft_Body_Get_Point_Global_Position_Callback :
        access function
          (Self        : in out Extended;
           Body_Value  : Godot.RID;
           Point_Index : Integer)
          return Godot.Vector3 := Soft_Body_Get_Point_Global_Position;
      procedure Soft_Body_Get_Point_Global_Position_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Get_Point_Global_Position
          (Extended, Soft_Body_Get_Point_Global_Position_Callback);
      Soft_Body_Remove_All_Pinned_Points_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID) := Soft_Body_Remove_All_Pinned_Points;
      procedure Soft_Body_Remove_All_Pinned_Points_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Remove_All_Pinned_Points
          (Extended, Soft_Body_Remove_All_Pinned_Points_Callback);
      Soft_Body_Pin_Point_Callback :
        access procedure
          (Self        : in out Extended;
           Body_Value  : Godot.RID;
           Point_Index : Integer;
           Pin         : Boolean) := Soft_Body_Pin_Point;
      procedure Soft_Body_Pin_Point_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Pin_Point
          (Extended, Soft_Body_Pin_Point_Callback);
      Soft_Body_Is_Point_Pinned_Callback :
        access function
          (Self        : in out Extended;
           Body_Value  : Godot.RID;
           Point_Index : Integer)
          return Boolean := Soft_Body_Is_Point_Pinned;
      procedure Soft_Body_Is_Point_Pinned_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Is_Point_Pinned
          (Extended, Soft_Body_Is_Point_Pinned_Callback);
      Soft_Body_Apply_Point_Impulse_Callback :
        access procedure
          (Self        : in out Extended;
           Body_Value  : Godot.RID;
           Point_Index : Integer;
           Impulse     : Godot.Vector3) := Soft_Body_Apply_Point_Impulse;
      procedure Soft_Body_Apply_Point_Impulse_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Apply_Point_Impulse
          (Extended, Soft_Body_Apply_Point_Impulse_Callback);
      Soft_Body_Apply_Point_Force_Callback :
        access procedure
          (Self        : in out Extended;
           Body_Value  : Godot.RID;
           Point_Index : Integer;
           Force       : Godot.Vector3) := Soft_Body_Apply_Point_Force;
      procedure Soft_Body_Apply_Point_Force_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Apply_Point_Force
          (Extended, Soft_Body_Apply_Point_Force_Callback);
      Soft_Body_Apply_Central_Impulse_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector3) := Soft_Body_Apply_Central_Impulse;
      procedure Soft_Body_Apply_Central_Impulse_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Apply_Central_Impulse
          (Extended, Soft_Body_Apply_Central_Impulse_Callback);
      Soft_Body_Apply_Central_Force_Callback :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector3) := Soft_Body_Apply_Central_Force;
      procedure Soft_Body_Apply_Central_Force_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Soft_Body_Apply_Central_Force
          (Extended, Soft_Body_Apply_Central_Force_Callback);
      Joint_Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Joint_Create;
      procedure Joint_Create_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Joint_Create
          (Extended, Joint_Create_Callback);
      Joint_Clear_Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID) := Joint_Clear;
      procedure Joint_Clear_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Joint_Clear
          (Extended, Joint_Clear_Callback);
      Joint_Make_Pin_Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Body_A  : Godot.RID;
           Local_A : Godot.Vector3;
           Body_B  : Godot.RID;
           Local_B : Godot.Vector3) := Joint_Make_Pin;
      procedure Joint_Make_Pin_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Joint_Make_Pin
          (Extended, Joint_Make_Pin_Callback);
      Pin_Joint_Set_Param_Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.PinJointParam;
           Value : Float) := Pin_Joint_Set_Param;
      procedure Pin_Joint_Set_Param_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Pin_Joint_Set_Param
          (Extended, Pin_Joint_Set_Param_Callback);
      Pin_Joint_Get_Param_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.PinJointParam)
          return Float := Pin_Joint_Get_Param;
      procedure Pin_Joint_Get_Param_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Pin_Joint_Get_Param
          (Extended, Pin_Joint_Get_Param_Callback);
      Pin_Joint_Set_Local_A_Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Local_A : Godot.Vector3) := Pin_Joint_Set_Local_A;
      procedure Pin_Joint_Set_Local_A_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Pin_Joint_Set_Local_A
          (Extended, Pin_Joint_Set_Local_A_Callback);
      Pin_Joint_Get_Local_A_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Godot.Vector3 := Pin_Joint_Get_Local_A;
      procedure Pin_Joint_Get_Local_A_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Pin_Joint_Get_Local_A
          (Extended, Pin_Joint_Get_Local_A_Callback);
      Pin_Joint_Set_Local_B_Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Local_B : Godot.Vector3) := Pin_Joint_Set_Local_B;
      procedure Pin_Joint_Set_Local_B_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Pin_Joint_Set_Local_B
          (Extended, Pin_Joint_Set_Local_B_Callback);
      Pin_Joint_Get_Local_B_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Godot.Vector3 := Pin_Joint_Get_Local_B;
      procedure Pin_Joint_Get_Local_B_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Pin_Joint_Get_Local_B
          (Extended, Pin_Joint_Get_Local_B_Callback);
      Joint_Make_Hinge_Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Body_A  : Godot.RID;
           Hinge_A : Godot.Transform3D;
           Body_B  : Godot.RID;
           Hinge_B : Godot.Transform3D) := Joint_Make_Hinge;
      procedure Joint_Make_Hinge_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Joint_Make_Hinge
          (Extended, Joint_Make_Hinge_Callback);
      Joint_Make_Hinge_Simple_Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Body_A  : Godot.RID;
           Pivot_A : Godot.Vector3;
           Axis_A  : Godot.Vector3;
           Body_B  : Godot.RID;
           Pivot_B : Godot.Vector3;
           Axis_B  : Godot.Vector3) := Joint_Make_Hinge_Simple;
      procedure Joint_Make_Hinge_Simple_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Joint_Make_Hinge_Simple
          (Extended, Joint_Make_Hinge_Simple_Callback);
      Hinge_Joint_Set_Param_Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.HingeJointParam;
           Value : Float) := Hinge_Joint_Set_Param;
      procedure Hinge_Joint_Set_Param_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Hinge_Joint_Set_Param
          (Extended, Hinge_Joint_Set_Param_Callback);
      Hinge_Joint_Get_Param_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.HingeJointParam)
          return Float := Hinge_Joint_Get_Param;
      procedure Hinge_Joint_Get_Param_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Hinge_Joint_Get_Param
          (Extended, Hinge_Joint_Get_Param_Callback);
      Hinge_Joint_Set_Flag_Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Flag    : Godot.PhysicsServer3D.HingeJointFlag;
           Enabled : Boolean) := Hinge_Joint_Set_Flag;
      procedure Hinge_Joint_Set_Flag_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Hinge_Joint_Set_Flag
          (Extended, Hinge_Joint_Set_Flag_Callback);
      Hinge_Joint_Get_Flag_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Flag  : Godot.PhysicsServer3D.HingeJointFlag)
          return Boolean := Hinge_Joint_Get_Flag;
      procedure Hinge_Joint_Get_Flag_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Hinge_Joint_Get_Flag
          (Extended, Hinge_Joint_Get_Flag_Callback);
      Joint_Make_Slider_Callback :
        access procedure
          (Self        : in out Extended;
           Joint       : Godot.RID;
           Body_A      : Godot.RID;
           Local_Ref_A : Godot.Transform3D;
           Body_B      : Godot.RID;
           Local_Ref_B : Godot.Transform3D) := Joint_Make_Slider;
      procedure Joint_Make_Slider_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Joint_Make_Slider
          (Extended, Joint_Make_Slider_Callback);
      Slider_Joint_Set_Param_Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.SliderJointParam;
           Value : Float) := Slider_Joint_Set_Param;
      procedure Slider_Joint_Set_Param_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Slider_Joint_Set_Param
          (Extended, Slider_Joint_Set_Param_Callback);
      Slider_Joint_Get_Param_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.SliderJointParam)
          return Float := Slider_Joint_Get_Param;
      procedure Slider_Joint_Get_Param_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Slider_Joint_Get_Param
          (Extended, Slider_Joint_Get_Param_Callback);
      Joint_Make_Cone_Twist_Callback :
        access procedure
          (Self        : in out Extended;
           Joint       : Godot.RID;
           Body_A      : Godot.RID;
           Local_Ref_A : Godot.Transform3D;
           Body_B      : Godot.RID;
           Local_Ref_B : Godot.Transform3D) := Joint_Make_Cone_Twist;
      procedure Joint_Make_Cone_Twist_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Joint_Make_Cone_Twist
          (Extended, Joint_Make_Cone_Twist_Callback);
      Cone_Twist_Joint_Set_Param_Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.ConeTwistJointParam;
           Value : Float) := Cone_Twist_Joint_Set_Param;
      procedure Cone_Twist_Joint_Set_Param_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Cone_Twist_Joint_Set_Param
          (Extended, Cone_Twist_Joint_Set_Param_Callback);
      Cone_Twist_Joint_Get_Param_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer3D.ConeTwistJointParam)
          return Float := Cone_Twist_Joint_Get_Param;
      procedure Cone_Twist_Joint_Get_Param_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Cone_Twist_Joint_Get_Param
          (Extended, Cone_Twist_Joint_Get_Param_Callback);
      Joint_Make_Generic_6dof_Callback :
        access procedure
          (Self        : in out Extended;
           Joint       : Godot.RID;
           Body_A      : Godot.RID;
           Local_Ref_A : Godot.Transform3D;
           Body_B      : Godot.RID;
           Local_Ref_B : Godot.Transform3D) := Joint_Make_Generic_6dof;
      procedure Joint_Make_Generic_6dof_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Joint_Make_Generic_6dof
          (Extended, Joint_Make_Generic_6dof_Callback);
      Generic_6dof_Joint_Set_Param_Callback :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Axis  : Godot.Vector3_Axis;
           Param : Godot.PhysicsServer3D.G6DOFJointAxisParam;
           Value : Float) := Generic_6dof_Joint_Set_Param;
      procedure Generic_6dof_Joint_Set_Param_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Generic_6dof_Joint_Set_Param
          (Extended, Generic_6dof_Joint_Set_Param_Callback);
      Generic_6dof_Joint_Get_Param_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Axis  : Godot.Vector3_Axis;
           Param : Godot.PhysicsServer3D.G6DOFJointAxisParam)
          return Float := Generic_6dof_Joint_Get_Param;
      procedure Generic_6dof_Joint_Get_Param_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Generic_6dof_Joint_Get_Param
          (Extended, Generic_6dof_Joint_Get_Param_Callback);
      Generic_6dof_Joint_Set_Flag_Callback :
        access procedure
          (Self   : in out Extended;
           Joint  : Godot.RID;
           Axis   : Godot.Vector3_Axis;
           Flag   : Godot.PhysicsServer3D.G6DOFJointAxisFlag;
           Enable : Boolean) := Generic_6dof_Joint_Set_Flag;
      procedure Generic_6dof_Joint_Set_Flag_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Generic_6dof_Joint_Set_Flag
          (Extended, Generic_6dof_Joint_Set_Flag_Callback);
      Generic_6dof_Joint_Get_Flag_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Axis  : Godot.Vector3_Axis;
           Flag  : Godot.PhysicsServer3D.G6DOFJointAxisFlag)
          return Boolean := Generic_6dof_Joint_Get_Flag;
      procedure Generic_6dof_Joint_Get_Flag_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Generic_6dof_Joint_Get_Flag
          (Extended, Generic_6dof_Joint_Get_Flag_Callback);
      Generic_6dof_Joint_Set_Angular_Target_Rotation_Callback :
        access procedure
          (Self            : in out Extended;
           Joint           : Godot.RID;
           Target_Rotation : Godot.Quaternion) := Generic_6dof_Joint_Set_Angular_Target_Rotation;
      procedure Generic_6dof_Joint_Set_Angular_Target_Rotation_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Generic_6dof_Joint_Set_Angular_Target_Rotation
          (Extended, Generic_6dof_Joint_Set_Angular_Target_Rotation_Callback);
      Generic_6dof_Joint_Get_Angular_Target_Rotation_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Godot.Quaternion := Generic_6dof_Joint_Get_Angular_Target_Rotation;
      procedure Generic_6dof_Joint_Get_Angular_Target_Rotation_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Generic_6dof_Joint_Get_Angular_Target_Rotation
          (Extended, Generic_6dof_Joint_Get_Angular_Target_Rotation_Callback);
      Joint_Get_Type_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Godot.PhysicsServer3D.JointType := Joint_Get_Type;
      procedure Joint_Get_Type_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Joint_Get_Type
          (Extended, Joint_Get_Type_Callback);
      Joint_Set_Solver_Priority_Callback :
        access procedure
          (Self     : in out Extended;
           Joint    : Godot.RID;
           Priority : Integer) := Joint_Set_Solver_Priority;
      procedure Joint_Set_Solver_Priority_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Joint_Set_Solver_Priority
          (Extended, Joint_Set_Solver_Priority_Callback);
      Joint_Get_Solver_Priority_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Integer := Joint_Get_Solver_Priority;
      procedure Joint_Get_Solver_Priority_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Joint_Get_Solver_Priority
          (Extended, Joint_Get_Solver_Priority_Callback);
      Joint_Disable_Collisions_Between_Bodies_Callback :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Disable : Boolean) := Joint_Disable_Collisions_Between_Bodies;
      procedure Joint_Disable_Collisions_Between_Bodies_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Joint_Disable_Collisions_Between_Bodies
          (Extended, Joint_Disable_Collisions_Between_Bodies_Callback);
      Joint_Is_Disabled_Collisions_Between_Bodies_Callback :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Boolean := Joint_Is_Disabled_Collisions_Between_Bodies;
      procedure Joint_Is_Disabled_Collisions_Between_Bodies_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Joint_Is_Disabled_Collisions_Between_Bodies
          (Extended, Joint_Is_Disabled_Collisions_Between_Bodies_Callback);
      Free_Rid_Callback :
        access procedure
          (Self      : in out Extended;
           Rid_Value : Godot.RID) := Free_Rid;
      procedure Free_Rid_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Free_Rid
          (Extended, Free_Rid_Callback);
      Set_Active_Callback :
        access procedure
          (Self   : in out Extended;
           Active : Boolean) := Set_Active;
      procedure Set_Active_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Set_Active
          (Extended, Set_Active_Callback);
      Init_Callback :
        access procedure
          (Self : in out Extended) := Init;
      procedure Init_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Init
          (Extended, Init_Callback);
      Step_Callback :
        access procedure
          (Self : in out Extended;
           Step : Float) := Step;
      procedure Step_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Step
          (Extended, Step_Callback);
      Sync_Callback :
        access procedure
          (Self : in out Extended) := Sync;
      procedure Sync_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Sync
          (Extended, Sync_Callback);
      Flush_Queries_Callback :
        access procedure
          (Self : in out Extended) := Flush_Queries;
      procedure Flush_Queries_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Flush_Queries
          (Extended, Flush_Queries_Callback);
      End_Sync_Callback :
        access procedure
          (Self : in out Extended) := End_Sync;
      procedure End_Sync_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.End_Sync
          (Extended, End_Sync_Callback);
      Finish_Callback :
        access procedure
          (Self : in out Extended) := Finish;
      procedure Finish_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Finish
          (Extended, Finish_Callback);
      Is_Flushing_Queries_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Flushing_Queries;
      procedure Is_Flushing_Queries_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Is_Flushing_Queries
          (Extended, Is_Flushing_Queries_Callback);
      Get_Process_Info_Callback :
        access function
          (Self         : in out Extended;
           Process_Info : Godot.PhysicsServer3D.ProcessInfo)
          return Integer := Get_Process_Info;
      procedure Get_Process_Info_Thunk
        is new Godot.Virtuals.PhysicsServer3DExtension.Get_Process_Info
          (Extended, Get_Process_Info_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "PhysicsServer3DExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if World_Boundary_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_world_boundary_shape_create",
              World_Boundary_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Separation_Ray_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_separation_ray_shape_create",
              Separation_Ray_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Sphere_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_sphere_shape_create", Sphere_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Box_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_box_shape_create", Box_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Capsule_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_capsule_shape_create", Capsule_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Cylinder_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_cylinder_shape_create", Cylinder_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Convex_Polygon_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_convex_polygon_shape_create",
              Convex_Polygon_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Concave_Polygon_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_concave_polygon_shape_create",
              Concave_Polygon_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Heightmap_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_heightmap_shape_create", Heightmap_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Custom_Shape_Create /= null then
            Registry.Add_Virtual (Class, "_custom_shape_create", Custom_Shape_Create_Thunk'Unrestricted_Access);
         end if;
         if Shape_Set_Data /= null then
            Registry.Add_Virtual (Class, "_shape_set_data", Shape_Set_Data_Thunk'Unrestricted_Access);
         end if;
         if Shape_Set_Custom_Solver_Bias /= null then
            Registry.Add_Virtual (Class, "_shape_set_custom_solver_bias",
              Shape_Set_Custom_Solver_Bias_Thunk'Unrestricted_Access);
         end if;
         if Shape_Set_Margin /= null then
            Registry.Add_Virtual (Class, "_shape_set_margin", Shape_Set_Margin_Thunk'Unrestricted_Access);
         end if;
         if Shape_Get_Margin /= null then
            Registry.Add_Virtual (Class, "_shape_get_margin", Shape_Get_Margin_Thunk'Unrestricted_Access);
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
         if Area_Set_Ray_Pickable /= null then
            Registry.Add_Virtual (Class, "_area_set_ray_pickable", Area_Set_Ray_Pickable_Thunk'Unrestricted_Access);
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
         if Body_Set_Shape_Disabled /= null then
            Registry.Add_Virtual (Class, "_body_set_shape_disabled", Body_Set_Shape_Disabled_Thunk'Unrestricted_Access);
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
         if Body_Set_Enable_Continuous_Collision_Detection /= null then
            Registry.Add_Virtual (Class, "_body_set_enable_continuous_collision_detection",
              Body_Set_Enable_Continuous_Collision_Detection_Thunk'Unrestricted_Access);
         end if;
         if Body_Is_Continuous_Collision_Detection_Enabled /= null then
            Registry.Add_Virtual (Class, "_body_is_continuous_collision_detection_enabled",
              Body_Is_Continuous_Collision_Detection_Enabled_Thunk'Unrestricted_Access);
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
         if Body_Set_User_Flags /= null then
            Registry.Add_Virtual (Class, "_body_set_user_flags", Body_Set_User_Flags_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_User_Flags /= null then
            Registry.Add_Virtual (Class, "_body_get_user_flags", Body_Get_User_Flags_Thunk'Unrestricted_Access);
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
         if Body_Apply_Impulse /= null then
            Registry.Add_Virtual (Class, "_body_apply_impulse", Body_Apply_Impulse_Thunk'Unrestricted_Access);
         end if;
         if Body_Apply_Torque_Impulse /= null then
            Registry.Add_Virtual (Class, "_body_apply_torque_impulse",
              Body_Apply_Torque_Impulse_Thunk'Unrestricted_Access);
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
         if Body_Set_Axis_Lock /= null then
            Registry.Add_Virtual (Class, "_body_set_axis_lock", Body_Set_Axis_Lock_Thunk'Unrestricted_Access);
         end if;
         if Body_Is_Axis_Locked /= null then
            Registry.Add_Virtual (Class, "_body_is_axis_locked", Body_Is_Axis_Locked_Thunk'Unrestricted_Access);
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
         if Body_Set_Ray_Pickable /= null then
            Registry.Add_Virtual (Class, "_body_set_ray_pickable", Body_Set_Ray_Pickable_Thunk'Unrestricted_Access);
         end if;
         if Body_Test_Motion /= null then
            Registry.Add_Virtual (Class, "_body_test_motion", Body_Test_Motion_Thunk'Unrestricted_Access);
         end if;
         if Body_Get_Direct_State /= null then
            Registry.Add_Virtual (Class, "_body_get_direct_state", Body_Get_Direct_State_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Create /= null then
            Registry.Add_Virtual (Class, "_soft_body_create", Soft_Body_Create_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Update_Rendering_Server /= null then
            Registry.Add_Virtual (Class, "_soft_body_update_rendering_server",
              Soft_Body_Update_Rendering_Server_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Set_Space /= null then
            Registry.Add_Virtual (Class, "_soft_body_set_space", Soft_Body_Set_Space_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Get_Space /= null then
            Registry.Add_Virtual (Class, "_soft_body_get_space", Soft_Body_Get_Space_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Set_Ray_Pickable /= null then
            Registry.Add_Virtual (Class, "_soft_body_set_ray_pickable",
              Soft_Body_Set_Ray_Pickable_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Set_Collision_Layer /= null then
            Registry.Add_Virtual (Class, "_soft_body_set_collision_layer",
              Soft_Body_Set_Collision_Layer_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Get_Collision_Layer /= null then
            Registry.Add_Virtual (Class, "_soft_body_get_collision_layer",
              Soft_Body_Get_Collision_Layer_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Set_Collision_Mask /= null then
            Registry.Add_Virtual (Class, "_soft_body_set_collision_mask",
              Soft_Body_Set_Collision_Mask_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Get_Collision_Mask /= null then
            Registry.Add_Virtual (Class, "_soft_body_get_collision_mask",
              Soft_Body_Get_Collision_Mask_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Add_Collision_Exception /= null then
            Registry.Add_Virtual (Class, "_soft_body_add_collision_exception",
              Soft_Body_Add_Collision_Exception_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Remove_Collision_Exception /= null then
            Registry.Add_Virtual (Class, "_soft_body_remove_collision_exception",
              Soft_Body_Remove_Collision_Exception_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Get_Collision_Exceptions /= null then
            Registry.Add_Virtual (Class, "_soft_body_get_collision_exceptions",
              Soft_Body_Get_Collision_Exceptions_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Set_State /= null then
            Registry.Add_Virtual (Class, "_soft_body_set_state", Soft_Body_Set_State_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Get_State /= null then
            Registry.Add_Virtual (Class, "_soft_body_get_state", Soft_Body_Get_State_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Set_Transform /= null then
            Registry.Add_Virtual (Class, "_soft_body_set_transform", Soft_Body_Set_Transform_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Set_Simulation_Precision /= null then
            Registry.Add_Virtual (Class, "_soft_body_set_simulation_precision",
              Soft_Body_Set_Simulation_Precision_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Get_Simulation_Precision /= null then
            Registry.Add_Virtual (Class, "_soft_body_get_simulation_precision",
              Soft_Body_Get_Simulation_Precision_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Set_Total_Mass /= null then
            Registry.Add_Virtual (Class, "_soft_body_set_total_mass",
              Soft_Body_Set_Total_Mass_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Get_Total_Mass /= null then
            Registry.Add_Virtual (Class, "_soft_body_get_total_mass",
              Soft_Body_Get_Total_Mass_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Set_Linear_Stiffness /= null then
            Registry.Add_Virtual (Class, "_soft_body_set_linear_stiffness",
              Soft_Body_Set_Linear_Stiffness_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Get_Linear_Stiffness /= null then
            Registry.Add_Virtual (Class, "_soft_body_get_linear_stiffness",
              Soft_Body_Get_Linear_Stiffness_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Set_Shrinking_Factor /= null then
            Registry.Add_Virtual (Class, "_soft_body_set_shrinking_factor",
              Soft_Body_Set_Shrinking_Factor_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Get_Shrinking_Factor /= null then
            Registry.Add_Virtual (Class, "_soft_body_get_shrinking_factor",
              Soft_Body_Get_Shrinking_Factor_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Set_Pressure_Coefficient /= null then
            Registry.Add_Virtual (Class, "_soft_body_set_pressure_coefficient",
              Soft_Body_Set_Pressure_Coefficient_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Get_Pressure_Coefficient /= null then
            Registry.Add_Virtual (Class, "_soft_body_get_pressure_coefficient",
              Soft_Body_Get_Pressure_Coefficient_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Set_Damping_Coefficient /= null then
            Registry.Add_Virtual (Class, "_soft_body_set_damping_coefficient",
              Soft_Body_Set_Damping_Coefficient_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Get_Damping_Coefficient /= null then
            Registry.Add_Virtual (Class, "_soft_body_get_damping_coefficient",
              Soft_Body_Get_Damping_Coefficient_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Set_Drag_Coefficient /= null then
            Registry.Add_Virtual (Class, "_soft_body_set_drag_coefficient",
              Soft_Body_Set_Drag_Coefficient_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Get_Drag_Coefficient /= null then
            Registry.Add_Virtual (Class, "_soft_body_get_drag_coefficient",
              Soft_Body_Get_Drag_Coefficient_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Set_Mesh /= null then
            Registry.Add_Virtual (Class, "_soft_body_set_mesh", Soft_Body_Set_Mesh_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Get_Bounds /= null then
            Registry.Add_Virtual (Class, "_soft_body_get_bounds", Soft_Body_Get_Bounds_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Move_Point /= null then
            Registry.Add_Virtual (Class, "_soft_body_move_point", Soft_Body_Move_Point_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Get_Point_Global_Position /= null then
            Registry.Add_Virtual (Class, "_soft_body_get_point_global_position",
              Soft_Body_Get_Point_Global_Position_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Remove_All_Pinned_Points /= null then
            Registry.Add_Virtual (Class, "_soft_body_remove_all_pinned_points",
              Soft_Body_Remove_All_Pinned_Points_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Pin_Point /= null then
            Registry.Add_Virtual (Class, "_soft_body_pin_point", Soft_Body_Pin_Point_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Is_Point_Pinned /= null then
            Registry.Add_Virtual (Class, "_soft_body_is_point_pinned",
              Soft_Body_Is_Point_Pinned_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Apply_Point_Impulse /= null then
            Registry.Add_Virtual (Class, "_soft_body_apply_point_impulse",
              Soft_Body_Apply_Point_Impulse_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Apply_Point_Force /= null then
            Registry.Add_Virtual (Class, "_soft_body_apply_point_force",
              Soft_Body_Apply_Point_Force_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Apply_Central_Impulse /= null then
            Registry.Add_Virtual (Class, "_soft_body_apply_central_impulse",
              Soft_Body_Apply_Central_Impulse_Thunk'Unrestricted_Access);
         end if;
         if Soft_Body_Apply_Central_Force /= null then
            Registry.Add_Virtual (Class, "_soft_body_apply_central_force",
              Soft_Body_Apply_Central_Force_Thunk'Unrestricted_Access);
         end if;
         if Joint_Create /= null then
            Registry.Add_Virtual (Class, "_joint_create", Joint_Create_Thunk'Unrestricted_Access);
         end if;
         if Joint_Clear /= null then
            Registry.Add_Virtual (Class, "_joint_clear", Joint_Clear_Thunk'Unrestricted_Access);
         end if;
         if Joint_Make_Pin /= null then
            Registry.Add_Virtual (Class, "_joint_make_pin", Joint_Make_Pin_Thunk'Unrestricted_Access);
         end if;
         if Pin_Joint_Set_Param /= null then
            Registry.Add_Virtual (Class, "_pin_joint_set_param", Pin_Joint_Set_Param_Thunk'Unrestricted_Access);
         end if;
         if Pin_Joint_Get_Param /= null then
            Registry.Add_Virtual (Class, "_pin_joint_get_param", Pin_Joint_Get_Param_Thunk'Unrestricted_Access);
         end if;
         if Pin_Joint_Set_Local_A /= null then
            Registry.Add_Virtual (Class, "_pin_joint_set_local_a", Pin_Joint_Set_Local_A_Thunk'Unrestricted_Access);
         end if;
         if Pin_Joint_Get_Local_A /= null then
            Registry.Add_Virtual (Class, "_pin_joint_get_local_a", Pin_Joint_Get_Local_A_Thunk'Unrestricted_Access);
         end if;
         if Pin_Joint_Set_Local_B /= null then
            Registry.Add_Virtual (Class, "_pin_joint_set_local_b", Pin_Joint_Set_Local_B_Thunk'Unrestricted_Access);
         end if;
         if Pin_Joint_Get_Local_B /= null then
            Registry.Add_Virtual (Class, "_pin_joint_get_local_b", Pin_Joint_Get_Local_B_Thunk'Unrestricted_Access);
         end if;
         if Joint_Make_Hinge /= null then
            Registry.Add_Virtual (Class, "_joint_make_hinge", Joint_Make_Hinge_Thunk'Unrestricted_Access);
         end if;
         if Joint_Make_Hinge_Simple /= null then
            Registry.Add_Virtual (Class, "_joint_make_hinge_simple", Joint_Make_Hinge_Simple_Thunk'Unrestricted_Access);
         end if;
         if Hinge_Joint_Set_Param /= null then
            Registry.Add_Virtual (Class, "_hinge_joint_set_param", Hinge_Joint_Set_Param_Thunk'Unrestricted_Access);
         end if;
         if Hinge_Joint_Get_Param /= null then
            Registry.Add_Virtual (Class, "_hinge_joint_get_param", Hinge_Joint_Get_Param_Thunk'Unrestricted_Access);
         end if;
         if Hinge_Joint_Set_Flag /= null then
            Registry.Add_Virtual (Class, "_hinge_joint_set_flag", Hinge_Joint_Set_Flag_Thunk'Unrestricted_Access);
         end if;
         if Hinge_Joint_Get_Flag /= null then
            Registry.Add_Virtual (Class, "_hinge_joint_get_flag", Hinge_Joint_Get_Flag_Thunk'Unrestricted_Access);
         end if;
         if Joint_Make_Slider /= null then
            Registry.Add_Virtual (Class, "_joint_make_slider", Joint_Make_Slider_Thunk'Unrestricted_Access);
         end if;
         if Slider_Joint_Set_Param /= null then
            Registry.Add_Virtual (Class, "_slider_joint_set_param", Slider_Joint_Set_Param_Thunk'Unrestricted_Access);
         end if;
         if Slider_Joint_Get_Param /= null then
            Registry.Add_Virtual (Class, "_slider_joint_get_param", Slider_Joint_Get_Param_Thunk'Unrestricted_Access);
         end if;
         if Joint_Make_Cone_Twist /= null then
            Registry.Add_Virtual (Class, "_joint_make_cone_twist", Joint_Make_Cone_Twist_Thunk'Unrestricted_Access);
         end if;
         if Cone_Twist_Joint_Set_Param /= null then
            Registry.Add_Virtual (Class, "_cone_twist_joint_set_param",
              Cone_Twist_Joint_Set_Param_Thunk'Unrestricted_Access);
         end if;
         if Cone_Twist_Joint_Get_Param /= null then
            Registry.Add_Virtual (Class, "_cone_twist_joint_get_param",
              Cone_Twist_Joint_Get_Param_Thunk'Unrestricted_Access);
         end if;
         if Joint_Make_Generic_6dof /= null then
            Registry.Add_Virtual (Class, "_joint_make_generic_6dof", Joint_Make_Generic_6dof_Thunk'Unrestricted_Access);
         end if;
         if Generic_6dof_Joint_Set_Param /= null then
            Registry.Add_Virtual (Class, "_generic_6dof_joint_set_param",
              Generic_6dof_Joint_Set_Param_Thunk'Unrestricted_Access);
         end if;
         if Generic_6dof_Joint_Get_Param /= null then
            Registry.Add_Virtual (Class, "_generic_6dof_joint_get_param",
              Generic_6dof_Joint_Get_Param_Thunk'Unrestricted_Access);
         end if;
         if Generic_6dof_Joint_Set_Flag /= null then
            Registry.Add_Virtual (Class, "_generic_6dof_joint_set_flag",
              Generic_6dof_Joint_Set_Flag_Thunk'Unrestricted_Access);
         end if;
         if Generic_6dof_Joint_Get_Flag /= null then
            Registry.Add_Virtual (Class, "_generic_6dof_joint_get_flag",
              Generic_6dof_Joint_Get_Flag_Thunk'Unrestricted_Access);
         end if;
         if Generic_6dof_Joint_Set_Angular_Target_Rotation /= null then
            Registry.Add_Virtual (Class, "_generic_6dof_joint_set_angular_target_rotation",
              Generic_6dof_Joint_Set_Angular_Target_Rotation_Thunk'Unrestricted_Access);
         end if;
         if Generic_6dof_Joint_Get_Angular_Target_Rotation /= null then
            Registry.Add_Virtual (Class, "_generic_6dof_joint_get_angular_target_rotation",
              Generic_6dof_Joint_Get_Angular_Target_Rotation_Thunk'Unrestricted_Access);
         end if;
         if Joint_Get_Type /= null then
            Registry.Add_Virtual (Class, "_joint_get_type", Joint_Get_Type_Thunk'Unrestricted_Access);
         end if;
         if Joint_Set_Solver_Priority /= null then
            Registry.Add_Virtual (Class, "_joint_set_solver_priority",
              Joint_Set_Solver_Priority_Thunk'Unrestricted_Access);
         end if;
         if Joint_Get_Solver_Priority /= null then
            Registry.Add_Virtual (Class, "_joint_get_solver_priority",
              Joint_Get_Solver_Priority_Thunk'Unrestricted_Access);
         end if;
         if Joint_Disable_Collisions_Between_Bodies /= null then
            Registry.Add_Virtual (Class, "_joint_disable_collisions_between_bodies",
              Joint_Disable_Collisions_Between_Bodies_Thunk'Unrestricted_Access);
         end if;
         if Joint_Is_Disabled_Collisions_Between_Bodies /= null then
            Registry.Add_Virtual (Class, "_joint_is_disabled_collisions_between_bodies",
              Joint_Is_Disabled_Collisions_Between_Bodies_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("PhysicsServer3DExtension", Godot.PhysicsServer3DExtension.PhysicsServer3DExtension'Tag,
        Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.PhysicsServer3DExtension;
