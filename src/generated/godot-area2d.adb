--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.Viewport;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.CollisionObject2D;
with Godot.Virtuals.Node;

package body Godot.Area2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Area2D.Area2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Area2D'Class is
   begin
      return Area2D'Class (Runtime.Construct_Object ("Area2D", Area2D'Tag));
   end Create;

   Set_Gravity_Space_Override_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Gravity_Space_Override_Mode
     (Self                : Godot.Area2D.Area2D;
      Space_Override_Mode : Godot.Area2D.SpaceOverride) is
      Space_Override_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Area2D.SpaceOverride'Enum_Rep (Space_Override_Mode);
   begin
      Runtime.Call (Set_Gravity_Space_Override_Mode_Bind, "Area2D", "set_gravity_space_override_mode", 2879900038,
         Runtime.Not_Null (Godot.Handle (Self)), [Space_Override_Mode_Argument'Address], System.Null_Address);
   end Set_Gravity_Space_Override_Mode;

   Get_Gravity_Space_Override_Mode_Bind : Runtime.Method_Cache;

   function Get_Gravity_Space_Override_Mode (Self : Godot.Area2D.Area2D) return Godot.Area2D.SpaceOverride is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Gravity_Space_Override_Mode_Bind, "Area2D", "get_gravity_space_override_mode", 3990256304,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Area2D.SpaceOverride'Enum_Val (Result);
   end Get_Gravity_Space_Override_Mode;

   Set_Gravity_Is_Point_Bind : Runtime.Method_Cache;

   procedure Set_Gravity_Is_Point (Self : Godot.Area2D.Area2D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Gravity_Is_Point_Bind, "Area2D", "set_gravity_is_point", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Gravity_Is_Point;

   Is_Gravity_A_Point_Bind : Runtime.Method_Cache;

   function Is_Gravity_A_Point (Self : Godot.Area2D.Area2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Gravity_A_Point_Bind, "Area2D", "is_gravity_a_point", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Gravity_A_Point;

   Set_Gravity_Point_Unit_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Gravity_Point_Unit_Distance (Self : Godot.Area2D.Area2D; Distance_Scale : Float) is
      Distance_Scale_Argument : aliased constant Long_Float := Long_Float (Distance_Scale);
   begin
      Runtime.Call (Set_Gravity_Point_Unit_Distance_Bind, "Area2D", "set_gravity_point_unit_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Distance_Scale_Argument'Address], System.Null_Address);
   end Set_Gravity_Point_Unit_Distance;

   Get_Gravity_Point_Unit_Distance_Bind : Runtime.Method_Cache;

   function Get_Gravity_Point_Unit_Distance (Self : Godot.Area2D.Area2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Gravity_Point_Unit_Distance_Bind, "Area2D", "get_gravity_point_unit_distance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Gravity_Point_Unit_Distance;

   Set_Gravity_Point_Center_Bind : Runtime.Method_Cache;

   procedure Set_Gravity_Point_Center (Self : Godot.Area2D.Area2D; Center : Godot.Vector2) is
      Center_Argument : aliased constant Godot.Vector2 := Center;
   begin
      Runtime.Call (Set_Gravity_Point_Center_Bind, "Area2D", "set_gravity_point_center", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Center_Argument'Address], System.Null_Address);
   end Set_Gravity_Point_Center;

   Get_Gravity_Point_Center_Bind : Runtime.Method_Cache;

   function Get_Gravity_Point_Center (Self : Godot.Area2D.Area2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Gravity_Point_Center_Bind, "Area2D", "get_gravity_point_center", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Gravity_Point_Center;

   Set_Gravity_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Gravity_Direction (Self : Godot.Area2D.Area2D; Direction : Godot.Vector2) is
      Direction_Argument : aliased constant Godot.Vector2 := Direction;
   begin
      Runtime.Call (Set_Gravity_Direction_Bind, "Area2D", "set_gravity_direction", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Direction_Argument'Address], System.Null_Address);
   end Set_Gravity_Direction;

   Get_Gravity_Direction_Bind : Runtime.Method_Cache;

   function Get_Gravity_Direction (Self : Godot.Area2D.Area2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Gravity_Direction_Bind, "Area2D", "get_gravity_direction", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Gravity_Direction;

   Set_Gravity_Bind : Runtime.Method_Cache;

   procedure Set_Gravity (Self : Godot.Area2D.Area2D; Gravity : Float) is
      Gravity_Argument : aliased constant Long_Float := Long_Float (Gravity);
   begin
      Runtime.Call (Set_Gravity_Bind, "Area2D", "set_gravity", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Gravity_Argument'Address], System.Null_Address);
   end Set_Gravity;

   Get_Gravity_Bind : Runtime.Method_Cache;

   function Get_Gravity (Self : Godot.Area2D.Area2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Gravity_Bind, "Area2D", "get_gravity", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Gravity;

   Set_Linear_Damp_Space_Override_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Linear_Damp_Space_Override_Mode
     (Self                : Godot.Area2D.Area2D;
      Space_Override_Mode : Godot.Area2D.SpaceOverride) is
      Space_Override_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Area2D.SpaceOverride'Enum_Rep (Space_Override_Mode);
   begin
      Runtime.Call (Set_Linear_Damp_Space_Override_Mode_Bind, "Area2D", "set_linear_damp_space_override_mode",
         2879900038, Runtime.Not_Null (Godot.Handle (Self)), [Space_Override_Mode_Argument'Address],
         System.Null_Address);
   end Set_Linear_Damp_Space_Override_Mode;

   Get_Linear_Damp_Space_Override_Mode_Bind : Runtime.Method_Cache;

   function Get_Linear_Damp_Space_Override_Mode (Self : Godot.Area2D.Area2D) return Godot.Area2D.SpaceOverride is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Linear_Damp_Space_Override_Mode_Bind, "Area2D", "get_linear_damp_space_override_mode",
         3990256304, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Area2D.SpaceOverride'Enum_Val (Result);
   end Get_Linear_Damp_Space_Override_Mode;

   Set_Angular_Damp_Space_Override_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Angular_Damp_Space_Override_Mode
     (Self                : Godot.Area2D.Area2D;
      Space_Override_Mode : Godot.Area2D.SpaceOverride) is
      Space_Override_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Area2D.SpaceOverride'Enum_Rep (Space_Override_Mode);
   begin
      Runtime.Call (Set_Angular_Damp_Space_Override_Mode_Bind, "Area2D", "set_angular_damp_space_override_mode",
         2879900038, Runtime.Not_Null (Godot.Handle (Self)), [Space_Override_Mode_Argument'Address],
         System.Null_Address);
   end Set_Angular_Damp_Space_Override_Mode;

   Get_Angular_Damp_Space_Override_Mode_Bind : Runtime.Method_Cache;

   function Get_Angular_Damp_Space_Override_Mode (Self : Godot.Area2D.Area2D) return Godot.Area2D.SpaceOverride is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Angular_Damp_Space_Override_Mode_Bind, "Area2D", "get_angular_damp_space_override_mode",
         3990256304, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Area2D.SpaceOverride'Enum_Val (Result);
   end Get_Angular_Damp_Space_Override_Mode;

   Set_Linear_Damp_Bind : Runtime.Method_Cache;

   procedure Set_Linear_Damp (Self : Godot.Area2D.Area2D; Linear_Damp : Float) is
      Linear_Damp_Argument : aliased constant Long_Float := Long_Float (Linear_Damp);
   begin
      Runtime.Call (Set_Linear_Damp_Bind, "Area2D", "set_linear_damp", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Linear_Damp_Argument'Address], System.Null_Address);
   end Set_Linear_Damp;

   Get_Linear_Damp_Bind : Runtime.Method_Cache;

   function Get_Linear_Damp (Self : Godot.Area2D.Area2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Linear_Damp_Bind, "Area2D", "get_linear_damp", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Linear_Damp;

   Set_Angular_Damp_Bind : Runtime.Method_Cache;

   procedure Set_Angular_Damp (Self : Godot.Area2D.Area2D; Angular_Damp : Float) is
      Angular_Damp_Argument : aliased constant Long_Float := Long_Float (Angular_Damp);
   begin
      Runtime.Call (Set_Angular_Damp_Bind, "Area2D", "set_angular_damp", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Angular_Damp_Argument'Address], System.Null_Address);
   end Set_Angular_Damp;

   Get_Angular_Damp_Bind : Runtime.Method_Cache;

   function Get_Angular_Damp (Self : Godot.Area2D.Area2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Angular_Damp_Bind, "Area2D", "get_angular_damp", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Angular_Damp;

   Set_Priority_Bind : Runtime.Method_Cache;

   procedure Set_Priority (Self : Godot.Area2D.Area2D; Priority : Integer) is
      Priority_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Priority);
   begin
      Runtime.Call (Set_Priority_Bind, "Area2D", "set_priority", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Priority_Argument'Address], System.Null_Address);
   end Set_Priority;

   Get_Priority_Bind : Runtime.Method_Cache;

   function Get_Priority (Self : Godot.Area2D.Area2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Priority_Bind, "Area2D", "get_priority", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Priority;

   Set_Monitoring_Bind : Runtime.Method_Cache;

   procedure Set_Monitoring (Self : Godot.Area2D.Area2D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Monitoring_Bind, "Area2D", "set_monitoring", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Monitoring;

   Is_Monitoring_Bind : Runtime.Method_Cache;

   function Is_Monitoring (Self : Godot.Area2D.Area2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Monitoring_Bind, "Area2D", "is_monitoring", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Monitoring;

   Set_Monitorable_Bind : Runtime.Method_Cache;

   procedure Set_Monitorable (Self : Godot.Area2D.Area2D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Monitorable_Bind, "Area2D", "set_monitorable", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Monitorable;

   Is_Monitorable_Bind : Runtime.Method_Cache;

   function Is_Monitorable (Self : Godot.Area2D.Area2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Monitorable_Bind, "Area2D", "is_monitorable", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Monitorable;

   Get_Overlapping_Bodies_Bind : Runtime.Method_Cache;

   function Get_Overlapping_Bodies (Self : Godot.Area2D.Area2D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Overlapping_Bodies_Bind, "Area2D", "get_overlapping_bodies", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Overlapping_Bodies;

   Get_Overlapping_Areas_Bind : Runtime.Method_Cache;

   function Get_Overlapping_Areas (Self : Godot.Area2D.Area2D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Overlapping_Areas_Bind, "Area2D", "get_overlapping_areas", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Overlapping_Areas;

   Has_Overlapping_Bodies_Bind : Runtime.Method_Cache;

   function Has_Overlapping_Bodies (Self : Godot.Area2D.Area2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Overlapping_Bodies_Bind, "Area2D", "has_overlapping_bodies", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Overlapping_Bodies;

   Has_Overlapping_Areas_Bind : Runtime.Method_Cache;

   function Has_Overlapping_Areas (Self : Godot.Area2D.Area2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Overlapping_Areas_Bind, "Area2D", "has_overlapping_areas", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Overlapping_Areas;

   Overlaps_Body_Bind : Runtime.Method_Cache;

   function Overlaps_Body (Self : Godot.Area2D.Area2D; Body_Value : Godot.Node.Node'Class) return Boolean is
      Body_Value_Argument : aliased constant System.Address := Godot.Handle (Body_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Overlaps_Body_Bind, "Area2D", "overlaps_body", 3093956946, Runtime.Not_Null (Godot.Handle (Self)),
         [Body_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Overlaps_Body;

   Overlaps_Area_Bind : Runtime.Method_Cache;

   function Overlaps_Area (Self : Godot.Area2D.Area2D; Area : Godot.Node.Node'Class) return Boolean is
      Area_Argument : aliased constant System.Address := Godot.Handle (Area);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Overlaps_Area_Bind, "Area2D", "overlaps_area", 3093956946, Runtime.Not_Null (Godot.Handle (Self)),
         [Area_Argument'Address], Result'Address);
      return Result /= 0;
   end Overlaps_Area;

   Set_Audio_Bus_Name_Bind : Runtime.Method_Cache;

   procedure Set_Audio_Bus_Name (Self : Godot.Area2D.Area2D; Name : Godot.StringName) is
   begin
      Runtime.Call (Set_Audio_Bus_Name_Bind, "Area2D", "set_audio_bus_name", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Set_Audio_Bus_Name;

   Get_Audio_Bus_Name_Bind : Runtime.Method_Cache;

   function Get_Audio_Bus_Name (Self : Godot.Area2D.Area2D) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Audio_Bus_Name_Bind, "Area2D", "get_audio_bus_name", 2002593661,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Audio_Bus_Name;

   Set_Audio_Bus_Override_Bind : Runtime.Method_Cache;

   procedure Set_Audio_Bus_Override (Self : Godot.Area2D.Area2D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Audio_Bus_Override_Bind, "Area2D", "set_audio_bus_override", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Audio_Bus_Override;

   Is_Overriding_Audio_Bus_Bind : Runtime.Method_Cache;

   function Is_Overriding_Audio_Bus (Self : Godot.Area2D.Area2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Overriding_Audio_Bus_Bind, "Area2D", "is_overriding_audio_bus", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Overriding_Audio_Bus;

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
      Input_Event_Callback :
        access procedure
          (Self           : in out Extended;
           Viewport_Value : Godot.Viewport.Viewport'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Shape_Idx      : Integer) := Input_Event;
      procedure Input_Event_Thunk
        is new Godot.Virtuals.CollisionObject2D.Input_Event
          (Extended, Input_Event_Callback);
      Mouse_Enter_Callback :
        access procedure
          (Self : in out Extended) := Mouse_Enter;
      procedure Mouse_Enter_Thunk
        is new Godot.Virtuals.CollisionObject2D.Mouse_Enter
          (Extended, Mouse_Enter_Callback);
      Mouse_Exit_Callback :
        access procedure
          (Self : in out Extended) := Mouse_Exit;
      procedure Mouse_Exit_Thunk
        is new Godot.Virtuals.CollisionObject2D.Mouse_Exit
          (Extended, Mouse_Exit_Callback);
      Mouse_Shape_Enter_Callback :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := Mouse_Shape_Enter;
      procedure Mouse_Shape_Enter_Thunk
        is new Godot.Virtuals.CollisionObject2D.Mouse_Shape_Enter
          (Extended, Mouse_Shape_Enter_Callback);
      Mouse_Shape_Exit_Callback :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := Mouse_Shape_Exit;
      procedure Mouse_Shape_Exit_Thunk
        is new Godot.Virtuals.CollisionObject2D.Mouse_Shape_Exit
          (Extended, Mouse_Shape_Exit_Callback);
      Draw_Callback :
        access procedure
          (Self : in out Extended) := Draw;
      procedure Draw_Thunk
        is new Godot.Virtuals.CanvasItem.Draw
          (Extended, Draw_Callback);
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "Area2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Input_Event /= null then
            Registry.Add_Virtual (Class, "_input_event", Input_Event_Thunk'Unrestricted_Access);
         end if;
         if Mouse_Enter /= null then
            Registry.Add_Virtual (Class, "_mouse_enter", Mouse_Enter_Thunk'Unrestricted_Access);
         end if;
         if Mouse_Exit /= null then
            Registry.Add_Virtual (Class, "_mouse_exit", Mouse_Exit_Thunk'Unrestricted_Access);
         end if;
         if Mouse_Shape_Enter /= null then
            Registry.Add_Virtual (Class, "_mouse_shape_enter", Mouse_Shape_Enter_Thunk'Unrestricted_Access);
         end if;
         if Mouse_Shape_Exit /= null then
            Registry.Add_Virtual (Class, "_mouse_shape_exit", Mouse_Shape_Exit_Thunk'Unrestricted_Access);
         end if;
         if Draw /= null then
            Registry.Add_Virtual (Class, "_draw", Draw_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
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

      package body Typed_Property is

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
         begin
            Add_Property
              (Property, Kind, Get_Thunk'Unrestricted_Access, Set_Thunk'Unrestricted_Access, Hint, Hint_String,
               Usage);
         end Add;

      end Typed_Property;

      package body Function_0 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Call (Self));
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS, Result => Result_Kind);
         end Add;

      end Function_0;

      package body Function_1 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)], Result => Result_Kind);
         end Add;

      end Function_1;

      package body Function_2 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)],
              Result => Result_Kind);
         end Add;

      end Function_2;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add;

      end Procedure_0;

      package body Procedure_1 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)]);
         end Add;

      end Procedure_1;

      package body Procedure_2 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)]);
         end Add;

      end Procedure_2;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Area2D", Godot.Area2D.Area2D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Area2D;
