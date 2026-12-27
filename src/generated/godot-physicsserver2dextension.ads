--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PhysicsServer2D;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
with System;
limited with Godot.PhysicsDirectBodyState2D;
limited with Godot.PhysicsDirectSpaceState2D;

package Godot.PhysicsServer2DExtension is

   --  Provides virtual methods that can be overridden to create custom PhysicsServer2D implementations.
   --
   --  This class extends PhysicsServer2D by providing additional virtual methods that can be overridden. When
   --  these methods are overridden, they will be called instead of the internal methods of the physics server.
   --  Intended for use with GDExtension to create custom implementations of PhysicsServer2D.
   type PhysicsServer2DExtension is new Godot.PhysicsServer2D.PhysicsServer2D with null record;

   --  A new PhysicsServer2DExtension, like PhysicsServer2DExtension.new () in GDScript.
   function Create return PhysicsServer2DExtension'Class;

   --  Returns true if the body with the given RID is being excluded from Body_Test_Motion. See also
   --  Object.Get_Instance_Id.
   function Body_Test_Motion_Is_Excluding_Body
     (Self       : Godot.PhysicsServer2DExtension.PhysicsServer2DExtension;
      Body_Value : Godot.RID) return Boolean;

   --  Returns true if the object with the given instance ID is being excluded from Body_Test_Motion. See also
   --  Object.Get_Instance_Id.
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
      --  Overridable version of PhysicsServer2D.World_Boundary_Shape_Create.
      World_Boundary_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Overridable version of PhysicsServer2D.Separation_Ray_Shape_Create.
      Separation_Ray_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Overridable version of PhysicsServer2D.Segment_Shape_Create.
      Segment_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Overridable version of PhysicsServer2D.Circle_Shape_Create.
      Circle_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Overridable version of PhysicsServer2D.Rectangle_Shape_Create.
      Rectangle_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Overridable version of PhysicsServer2D.Capsule_Shape_Create.
      Capsule_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Overridable version of PhysicsServer2D.Convex_Polygon_Shape_Create.
      Convex_Polygon_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Overridable version of PhysicsServer2D.Concave_Polygon_Shape_Create.
      Concave_Polygon_Shape_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Overridable version of PhysicsServer2D.Shape_Set_Data.
      Shape_Set_Data :
        access procedure
          (Self  : in out Extended;
           Shape : Godot.RID;
           Data  : Godot.Variant) := null;
      --  Should set the custom solver bias for the given Shape. It defines how much bodies are forced to
      --  separate on contact.
      --  Overridable version of PhysicsServer2D's internal shape_get_custom_solver_bias method. Corresponds
      --  to Shape2D.custom_solver_bias.
      Shape_Set_Custom_Solver_Bias :
        access procedure
          (Self  : in out Extended;
           Shape : Godot.RID;
           Bias  : Float) := null;
      --  Overridable version of PhysicsServer2D.Shape_Get_Type.
      Shape_Get_Type :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Godot.PhysicsServer2D.ShapeType := null;
      --  Overridable version of PhysicsServer2D.Shape_Get_Data.
      Shape_Get_Data :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Godot.Variant := null;
      --  Should return the custom solver bias of the given Shape, which defines how much bodies are forced to
      --  separate on contact when this shape is involved.
      --  Overridable version of PhysicsServer2D's internal shape_get_custom_solver_bias method. Corresponds
      --  to Shape2D.custom_solver_bias.
      Shape_Get_Custom_Solver_Bias :
        access function
          (Self  : in out Extended;
           Shape : Godot.RID)
          return Float := null;
      --  Given two shapes and their parameters, should return true if a collision between the two would
      --  occur, with additional details passed in R_Results.
      --  Overridable version of PhysicsServer2D's internal shape_collide method. Corresponds to
      --  PhysicsDirectSpaceState2D.Collide_Shape.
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
      --  Overridable version of PhysicsServer2D.Space_Create.
      Space_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Overridable version of PhysicsServer2D.Space_Set_Active.
      Space_Set_Active :
        access procedure
          (Self   : in out Extended;
           Space  : Godot.RID;
           Active : Boolean) := null;
      --  Overridable version of PhysicsServer2D.Space_Is_Active.
      Space_Is_Active :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Boolean := null;
      --  Overridable version of PhysicsServer2D.Space_Set_Param.
      Space_Set_Param :
        access procedure
          (Self  : in out Extended;
           Space : Godot.RID;
           Param : Godot.PhysicsServer2D.SpaceParameter;
           Value : Float) := null;
      --  Overridable version of PhysicsServer2D.Space_Get_Param.
      Space_Get_Param :
        access function
          (Self  : in out Extended;
           Space : Godot.RID;
           Param : Godot.PhysicsServer2D.SpaceParameter)
          return Float := null;
      --  Overridable version of PhysicsServer2D.Space_Get_Direct_State.
      Space_Get_Direct_State :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Class := null;
      --  Used internally to allow the given Space to store contact points, up to Max_Contacts. This is
      --  automatically set for the main World2D's space when SceneTree.debug_collisions_hint is true, or by
      --  checking "Visible Collision Shapes" in the editor. Only works in debug builds.
      --  Overridable version of PhysicsServer2D's internal space_set_debug_contacts method.
      Space_Set_Debug_Contacts :
        access procedure
          (Self         : in out Extended;
           Space        : Godot.RID;
           Max_Contacts : Integer) := null;
      --  Should return the positions of all contacts that have occurred during the last physics step in the
      --  given Space. See also Space_Get_Contact_Count and Space_Set_Debug_Contacts.
      --  Overridable version of PhysicsServer2D's internal space_get_contacts method.
      Space_Get_Contacts :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Godot.PackedVector2Array := null;
      --  Should return how many contacts have occurred during the last physics step in the given Space. See
      --  also Space_Get_Contacts and Space_Set_Debug_Contacts.
      --  Overridable version of PhysicsServer2D's internal space_get_contact_count method.
      Space_Get_Contact_Count :
        access function
          (Self  : in out Extended;
           Space : Godot.RID)
          return Integer := null;
      --  Overridable version of PhysicsServer2D.Area_Create.
      Area_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Overridable version of PhysicsServer2D.Area_Set_Space.
      Area_Set_Space :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Space : Godot.RID) := null;
      --  Overridable version of PhysicsServer2D.Area_Get_Space.
      Area_Get_Space :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Godot.RID := null;
      --  Overridable version of PhysicsServer2D.Area_Add_Shape.
      Area_Add_Shape :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape     : Godot.RID;
           Transform : Godot.Transform2D;
           Disabled  : Boolean) := null;
      --  Overridable version of PhysicsServer2D.Area_Set_Shape.
      Area_Set_Shape :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Shape     : Godot.RID) := null;
      --  Overridable version of PhysicsServer2D.Area_Set_Shape_Transform.
      Area_Set_Shape_Transform :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Transform : Godot.Transform2D) := null;
      --  Overridable version of PhysicsServer2D.Area_Set_Shape_Disabled.
      Area_Set_Shape_Disabled :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer;
           Disabled  : Boolean) := null;
      --  Overridable version of PhysicsServer2D.Area_Get_Shape_Count.
      Area_Get_Shape_Count :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Integer := null;
      --  Overridable version of PhysicsServer2D.Area_Get_Shape.
      Area_Get_Shape :
        access function
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer)
          return Godot.RID := null;
      --  Overridable version of PhysicsServer2D.Area_Get_Shape_Transform.
      Area_Get_Shape_Transform :
        access function
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer)
          return Godot.Transform2D := null;
      --  Overridable version of PhysicsServer2D.Area_Remove_Shape.
      Area_Remove_Shape :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Shape_Idx : Integer) := null;
      --  Overridable version of PhysicsServer2D.Area_Clear_Shapes.
      Area_Clear_Shapes :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID) := null;
      --  Overridable version of PhysicsServer2D.Area_Attach_Object_Instance_Id.
      Area_Attach_Object_Instance_Id :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID;
           Id   : Interfaces.Unsigned_64) := null;
      --  Overridable version of PhysicsServer2D.Area_Get_Object_Instance_Id.
      Area_Get_Object_Instance_Id :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_64 := null;
      --  Overridable version of PhysicsServer2D.Area_Attach_Canvas_Instance_Id.
      Area_Attach_Canvas_Instance_Id :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID;
           Id   : Interfaces.Unsigned_64) := null;
      --  Overridable version of PhysicsServer2D.Area_Get_Canvas_Instance_Id.
      Area_Get_Canvas_Instance_Id :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_64 := null;
      --  Overridable version of PhysicsServer2D.Area_Set_Param.
      Area_Set_Param :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Param : Godot.PhysicsServer2D.AreaParameter;
           Value : Godot.Variant) := null;
      --  Overridable version of PhysicsServer2D.Area_Set_Transform.
      Area_Set_Transform :
        access procedure
          (Self      : in out Extended;
           Area      : Godot.RID;
           Transform : Godot.Transform2D) := null;
      --  Overridable version of PhysicsServer2D.Area_Get_Param.
      Area_Get_Param :
        access function
          (Self  : in out Extended;
           Area  : Godot.RID;
           Param : Godot.PhysicsServer2D.AreaParameter)
          return Godot.Variant := null;
      --  Overridable version of PhysicsServer2D.Area_Get_Transform.
      Area_Get_Transform :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Godot.Transform2D := null;
      --  Overridable version of PhysicsServer2D.Area_Set_Collision_Layer.
      Area_Set_Collision_Layer :
        access procedure
          (Self  : in out Extended;
           Area  : Godot.RID;
           Layer : Interfaces.Unsigned_32) := null;
      --  Overridable version of PhysicsServer2D.Area_Get_Collision_Layer.
      Area_Get_Collision_Layer :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_32 := null;
      --  Overridable version of PhysicsServer2D.Area_Set_Collision_Mask.
      Area_Set_Collision_Mask :
        access procedure
          (Self : in out Extended;
           Area : Godot.RID;
           Mask : Interfaces.Unsigned_32) := null;
      --  Overridable version of PhysicsServer2D.Area_Get_Collision_Mask.
      Area_Get_Collision_Mask :
        access function
          (Self : in out Extended;
           Area : Godot.RID)
          return Interfaces.Unsigned_32 := null;
      --  Overridable version of PhysicsServer2D.Area_Set_Monitorable.
      Area_Set_Monitorable :
        access procedure
          (Self        : in out Extended;
           Area        : Godot.RID;
           Monitorable : Boolean) := null;
      --  If set to true, allows the area with the given RID to detect mouse inputs when the mouse cursor is
      --  hovering on it.
      --  Overridable version of PhysicsServer2D's internal area_set_pickable method. Corresponds to
      --  CollisionObject2D.input_pickable.
      Area_Set_Pickable :
        access procedure
          (Self     : in out Extended;
           Area     : Godot.RID;
           Pickable : Boolean) := null;
      --  Overridable version of PhysicsServer2D.Area_Set_Monitor_Callback.
      Area_Set_Monitor_Callback :
        access procedure
          (Self           : in out Extended;
           Area           : Godot.RID;
           Callback_Value : Godot.Callable) := null;
      --  Overridable version of PhysicsServer2D.Area_Set_Area_Monitor_Callback.
      Area_Set_Area_Monitor_Callback :
        access procedure
          (Self           : in out Extended;
           Area           : Godot.RID;
           Callback_Value : Godot.Callable) := null;
      --  Overridable version of PhysicsServer2D.Body_Create.
      Body_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Space.
      Body_Set_Space :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Space      : Godot.RID) := null;
      --  Overridable version of PhysicsServer2D.Body_Get_Space.
      Body_Get_Space :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.RID := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Mode.
      Body_Set_Mode :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mode       : Godot.PhysicsServer2D.BodyMode) := null;
      --  Overridable version of PhysicsServer2D.Body_Get_Mode.
      Body_Get_Mode :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsServer2D.BodyMode := null;
      --  Overridable version of PhysicsServer2D.Body_Add_Shape.
      Body_Add_Shape :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape      : Godot.RID;
           Transform  : Godot.Transform2D;
           Disabled   : Boolean) := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Shape.
      Body_Set_Shape :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Shape      : Godot.RID) := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Shape_Transform.
      Body_Set_Shape_Transform :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Transform  : Godot.Transform2D) := null;
      --  Overridable version of PhysicsServer2D.Body_Get_Shape_Count.
      Body_Get_Shape_Count :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Integer := null;
      --  Overridable version of PhysicsServer2D.Body_Get_Shape.
      Body_Get_Shape :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer)
          return Godot.RID := null;
      --  Overridable version of PhysicsServer2D.Body_Get_Shape_Transform.
      Body_Get_Shape_Transform :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer)
          return Godot.Transform2D := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Shape_Disabled.
      Body_Set_Shape_Disabled :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Disabled   : Boolean) := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Shape_As_One_Way_Collision.
      Body_Set_Shape_As_One_Way_Collision :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer;
           Enable     : Boolean;
           Margin     : Float;
           Direction  : Godot.Vector2) := null;
      --  Overridable version of PhysicsServer2D.Body_Remove_Shape.
      Body_Remove_Shape :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Shape_Idx  : Integer) := null;
      --  Overridable version of PhysicsServer2D.Body_Clear_Shapes.
      Body_Clear_Shapes :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID) := null;
      --  Overridable version of PhysicsServer2D.Body_Attach_Object_Instance_Id.
      Body_Attach_Object_Instance_Id :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Id         : Interfaces.Unsigned_64) := null;
      --  Overridable version of PhysicsServer2D.Body_Get_Object_Instance_Id.
      Body_Get_Object_Instance_Id :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_64 := null;
      --  Overridable version of PhysicsServer2D.Body_Attach_Canvas_Instance_Id.
      Body_Attach_Canvas_Instance_Id :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Id         : Interfaces.Unsigned_64) := null;
      --  Overridable version of PhysicsServer2D.Body_Get_Canvas_Instance_Id.
      Body_Get_Canvas_Instance_Id :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_64 := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Continuous_Collision_Detection_Mode.
      Body_Set_Continuous_Collision_Detection_Mode :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mode       : Godot.PhysicsServer2D.CCDMode) := null;
      --  Overridable version of PhysicsServer2D.Body_Get_Continuous_Collision_Detection_Mode.
      Body_Get_Continuous_Collision_Detection_Mode :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsServer2D.CCDMode := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Collision_Layer.
      Body_Set_Collision_Layer :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Layer      : Interfaces.Unsigned_32) := null;
      --  Overridable version of PhysicsServer2D.Body_Get_Collision_Layer.
      Body_Get_Collision_Layer :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32 := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Collision_Mask.
      Body_Set_Collision_Mask :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Mask       : Interfaces.Unsigned_32) := null;
      --  Overridable version of PhysicsServer2D.Body_Get_Collision_Mask.
      Body_Get_Collision_Mask :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Interfaces.Unsigned_32 := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Collision_Priority.
      Body_Set_Collision_Priority :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Priority   : Float) := null;
      --  Overridable version of PhysicsServer2D.Body_Get_Collision_Priority.
      Body_Get_Collision_Priority :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Param.
      Body_Set_Param :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Param      : Godot.PhysicsServer2D.BodyParameter;
           Value      : Godot.Variant) := null;
      --  Overridable version of PhysicsServer2D.Body_Get_Param.
      Body_Get_Param :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Param      : Godot.PhysicsServer2D.BodyParameter)
          return Godot.Variant := null;
      --  Overridable version of PhysicsServer2D.Body_Reset_Mass_Properties.
      Body_Reset_Mass_Properties :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID) := null;
      --  Overridable version of PhysicsServer2D.Body_Set_State.
      Body_Set_State :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer2D.BodyState;
           Value      : Godot.Variant) := null;
      --  Overridable version of PhysicsServer2D.Body_Get_State.
      Body_Get_State :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           State      : Godot.PhysicsServer2D.BodyState)
          return Godot.Variant := null;
      --  Overridable version of PhysicsServer2D.Body_Apply_Central_Impulse.
      Body_Apply_Central_Impulse :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector2) := null;
      --  Overridable version of PhysicsServer2D.Body_Apply_Torque_Impulse.
      Body_Apply_Torque_Impulse :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Float) := null;
      --  Overridable version of PhysicsServer2D.Body_Apply_Impulse.
      Body_Apply_Impulse :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Impulse    : Godot.Vector2;
           Position   : Godot.Vector2) := null;
      --  Overridable version of PhysicsServer2D.Body_Apply_Central_Force.
      Body_Apply_Central_Force :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2) := null;
      --  Overridable version of PhysicsServer2D.Body_Apply_Force.
      Body_Apply_Force :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2;
           Position   : Godot.Vector2) := null;
      --  Overridable version of PhysicsServer2D.Body_Apply_Torque.
      Body_Apply_Torque :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Float) := null;
      --  Overridable version of PhysicsServer2D.Body_Add_Constant_Central_Force.
      Body_Add_Constant_Central_Force :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2) := null;
      --  Overridable version of PhysicsServer2D.Body_Add_Constant_Force.
      Body_Add_Constant_Force :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2;
           Position   : Godot.Vector2) := null;
      --  Overridable version of PhysicsServer2D.Body_Add_Constant_Torque.
      Body_Add_Constant_Torque :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Float) := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Constant_Force.
      Body_Set_Constant_Force :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Force      : Godot.Vector2) := null;
      --  Overridable version of PhysicsServer2D.Body_Get_Constant_Force.
      Body_Get_Constant_Force :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.Vector2 := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Constant_Torque.
      Body_Set_Constant_Torque :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Torque     : Float) := null;
      --  Overridable version of PhysicsServer2D.Body_Get_Constant_Torque.
      Body_Get_Constant_Torque :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Axis_Velocity.
      Body_Set_Axis_Velocity :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Axis_Velocity : Godot.Vector2) := null;
      --  Overridable version of PhysicsServer2D.Body_Add_Collision_Exception.
      Body_Add_Collision_Exception :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Excepted_Body : Godot.RID) := null;
      --  Overridable version of PhysicsServer2D.Body_Remove_Collision_Exception.
      Body_Remove_Collision_Exception :
        access procedure
          (Self          : in out Extended;
           Body_Value    : Godot.RID;
           Excepted_Body : Godot.RID) := null;
      --  Returns the RIDs of all bodies added as collision exceptions for the given Body_Value. See also
      --  Body_Add_Collision_Exception and Body_Remove_Collision_Exception.
      --  Overridable version of PhysicsServer2D's internal body_get_collision_exceptions method. Corresponds
      --  to PhysicsBody2D.Get_Collision_Exceptions.
      Body_Get_Collision_Exceptions :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.GArray := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Max_Contacts_Reported.
      Body_Set_Max_Contacts_Reported :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Amount     : Integer) := null;
      --  Overridable version of PhysicsServer2D.Body_Get_Max_Contacts_Reported.
      Body_Get_Max_Contacts_Reported :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Integer := null;
      --  Overridable version of PhysicsServer2D's internal body_set_contacts_reported_depth_threshold method.
      --  Note: This method is currently unused by Godot's default physics implementation.
      Body_Set_Contacts_Reported_Depth_Threshold :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Threshold  : Float) := null;
      --  Overridable version of PhysicsServer2D's internal body_get_contacts_reported_depth_threshold method.
      --  Note: This method is currently unused by Godot's default physics implementation.
      Body_Get_Contacts_Reported_Depth_Threshold :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Float := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Omit_Force_Integration.
      Body_Set_Omit_Force_Integration :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Enable     : Boolean) := null;
      --  Overridable version of PhysicsServer2D.Body_Is_Omitting_Force_Integration.
      Body_Is_Omitting_Force_Integration :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Boolean := null;
      --  Assigns the Body_Value to call the given Callable during the synchronization phase of the loop,
      --  before Step is called. See also Sync.
      --  Overridable version of PhysicsServer2D.Body_Set_State_Sync_Callback.
      Body_Set_State_Sync_Callback :
        access procedure
          (Self           : in out Extended;
           Body_Value     : Godot.RID;
           Callable_Value : Godot.Callable) := null;
      --  Overridable version of PhysicsServer2D.Body_Set_Force_Integration_Callback.
      Body_Set_Force_Integration_Callback :
        access procedure
          (Self           : in out Extended;
           Body_Value     : Godot.RID;
           Callable_Value : Godot.Callable;
           Userdata       : Godot.Variant) := null;
      --  Given a Body_Value, a Shape, and their respective parameters, this method should return true if a
      --  collision between the two would occur, with additional details passed in R_Results.
      --  Overridable version of PhysicsServer2D's internal shape_collide method. Corresponds to
      --  PhysicsDirectSpaceState2D.Collide_Shape.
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
      --  If set to true, allows the body with the given RID to detect mouse inputs when the mouse cursor is
      --  hovering on it.
      --  Overridable version of PhysicsServer2D's internal body_set_pickable method. Corresponds to
      --  CollisionObject2D.input_pickable.
      Body_Set_Pickable :
        access procedure
          (Self       : in out Extended;
           Body_Value : Godot.RID;
           Pickable   : Boolean) := null;
      --  Overridable version of PhysicsServer2D.Body_Get_Direct_State.
      Body_Get_Direct_State :
        access function
          (Self       : in out Extended;
           Body_Value : Godot.RID)
          return Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D'Class := null;
      --  Overridable version of PhysicsServer2D.Body_Test_Motion. Unlike the exposed implementation, this
      --  method does not receive all of the arguments inside a PhysicsTestMotionParameters2D.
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
      --  Overridable version of PhysicsServer2D.Joint_Create.
      Joint_Create :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Overridable version of PhysicsServer2D.Joint_Clear.
      Joint_Clear :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID) := null;
      --  Overridable version of PhysicsServer2D.Joint_Set_Param.
      Joint_Set_Param :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.JointParam;
           Value : Float) := null;
      --  Overridable version of PhysicsServer2D.Joint_Get_Param.
      Joint_Get_Param :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.JointParam)
          return Float := null;
      --  Overridable version of PhysicsServer2D.Joint_Disable_Collisions_Between_Bodies.
      Joint_Disable_Collisions_Between_Bodies :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Disable : Boolean) := null;
      --  Overridable version of PhysicsServer2D.Joint_Is_Disabled_Collisions_Between_Bodies.
      Joint_Is_Disabled_Collisions_Between_Bodies :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Boolean := null;
      --  Overridable version of PhysicsServer2D.Joint_Make_Pin.
      Joint_Make_Pin :
        access procedure
          (Self   : in out Extended;
           Joint  : Godot.RID;
           Anchor : Godot.Vector2;
           Body_A : Godot.RID;
           Body_B : Godot.RID) := null;
      --  Overridable version of PhysicsServer2D.Joint_Make_Groove.
      Joint_Make_Groove :
        access procedure
          (Self       : in out Extended;
           Joint      : Godot.RID;
           A_Groove_1 : Godot.Vector2;
           A_Groove_2 : Godot.Vector2;
           B_Anchor   : Godot.Vector2;
           Body_A     : Godot.RID;
           Body_B     : Godot.RID) := null;
      --  Overridable version of PhysicsServer2D.Joint_Make_Damped_Spring.
      Joint_Make_Damped_Spring :
        access procedure
          (Self     : in out Extended;
           Joint    : Godot.RID;
           Anchor_A : Godot.Vector2;
           Anchor_B : Godot.Vector2;
           Body_A   : Godot.RID;
           Body_B   : Godot.RID) := null;
      --  Overridable version of PhysicsServer2D.Pin_Joint_Set_Flag.
      Pin_Joint_Set_Flag :
        access procedure
          (Self    : in out Extended;
           Joint   : Godot.RID;
           Flag    : Godot.PhysicsServer2D.PinJointFlag;
           Enabled : Boolean) := null;
      --  Overridable version of PhysicsServer2D.Pin_Joint_Get_Flag.
      Pin_Joint_Get_Flag :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Flag  : Godot.PhysicsServer2D.PinJointFlag)
          return Boolean := null;
      --  Overridable version of PhysicsServer2D.Pin_Joint_Set_Param.
      Pin_Joint_Set_Param :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.PinJointParam;
           Value : Float) := null;
      --  Overridable version of PhysicsServer2D.Pin_Joint_Get_Param.
      Pin_Joint_Get_Param :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.PinJointParam)
          return Float := null;
      --  Overridable version of PhysicsServer2D.Damped_Spring_Joint_Set_Param.
      Damped_Spring_Joint_Set_Param :
        access procedure
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.DampedSpringParam;
           Value : Float) := null;
      --  Overridable version of PhysicsServer2D.Damped_Spring_Joint_Get_Param.
      Damped_Spring_Joint_Get_Param :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID;
           Param : Godot.PhysicsServer2D.DampedSpringParam)
          return Float := null;
      --  Overridable version of PhysicsServer2D.Joint_Get_Type.
      Joint_Get_Type :
        access function
          (Self  : in out Extended;
           Joint : Godot.RID)
          return Godot.PhysicsServer2D.JointType := null;
      --  Overridable version of PhysicsServer2D.Free_Rid.
      Free_Rid :
        access procedure
          (Self      : in out Extended;
           Rid_Value : Godot.RID) := null;
      --  Overridable version of PhysicsServer2D.Set_Active.
      Set_Active :
        access procedure
          (Self   : in out Extended;
           Active : Boolean) := null;
      --  Called when the main loop is initialized and creates a new instance of this physics server. See also
      --  MainLoop.Initialize and Finish.
      --  Overridable version of PhysicsServer2D's internal init method.
      Init :
        access procedure
          (Self : in out Extended) := null;
      --  Called every physics step to process the physics simulation. Step is the time elapsed since the last
      --  physics step, in seconds. It is usually the same as the value returned by
      --  Node.Get_Physics_Process_Delta_Time.
      --  Overridable version of PhysicsServer2D's internal [code skip-lint]step[/code] method.
      Step :
        access procedure
          (Self : in out Extended;
           Step : Float) := null;
      --  Called to indicate that the physics server is synchronizing and cannot access physics states if
      --  running on a separate thread. See also End_Sync.
      --  Overridable version of PhysicsServer2D's internal sync method.
      Sync :
        access procedure
          (Self : in out Extended) := null;
      --  Called every physics step before Step to process all remaining queries.
      --  Overridable version of PhysicsServer2D's internal flush_queries method.
      Flush_Queries :
        access procedure
          (Self : in out Extended) := null;
      --  Called to indicate that the physics server has stopped synchronizing. It is in the loop's
      --  iteration/physics phase, and can access physics objects even if running on a separate thread. See
      --  also Sync.
      --  Overridable version of PhysicsServer2D's internal end_sync method.
      End_Sync :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the main loop finalizes to shut down the physics server. See also MainLoop.Finalize and
      --  Init.
      --  Overridable version of PhysicsServer2D's internal finish method.
      Finish :
        access procedure
          (Self : in out Extended) := null;
      --  Overridable method that should return true when the physics server is processing queries. See also
      --  Flush_Queries.
      --  Overridable version of PhysicsServer2D's internal is_flushing_queries method.
      Is_Flushing_Queries :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Overridable version of PhysicsServer2D.Get_Process_Info.
      Get_Process_Info :
        access function
          (Self         : in out Extended;
           Process_Info : Godot.PhysicsServer2D.ProcessInfo)
          return Integer := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "PhysicsServer2DExtension", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.PhysicsServer2DExtension;
