--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Camera3D;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CollisionObject3D;
with Godot.Virtuals.Node;

package body Godot.Area3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Area3D.Area3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Area3D'Class is
   begin
      return Area3D'Class (Runtime.Construct_Object ("Area3D", Area3D'Tag));
   end Create;

   Set_Gravity_Space_Override_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Gravity_Space_Override_Mode
     (Self                : Godot.Area3D.Area3D;
      Space_Override_Mode : Godot.Area3D.SpaceOverride) is
      Space_Override_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Area3D.SpaceOverride'Enum_Rep (Space_Override_Mode);
   begin
      Runtime.Call (Set_Gravity_Space_Override_Mode_Bind, "Area3D", "set_gravity_space_override_mode", 2311433571,
         Runtime.Not_Null (Godot.Handle (Self)), [Space_Override_Mode_Argument'Address], System.Null_Address);
   end Set_Gravity_Space_Override_Mode;

   Get_Gravity_Space_Override_Mode_Bind : Runtime.Method_Cache;

   function Get_Gravity_Space_Override_Mode (Self : Godot.Area3D.Area3D) return Godot.Area3D.SpaceOverride is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Gravity_Space_Override_Mode_Bind, "Area3D", "get_gravity_space_override_mode", 958191869,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Area3D.SpaceOverride'Enum_Val (Result);
   end Get_Gravity_Space_Override_Mode;

   Set_Gravity_Is_Point_Bind : Runtime.Method_Cache;

   procedure Set_Gravity_Is_Point (Self : Godot.Area3D.Area3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Gravity_Is_Point_Bind, "Area3D", "set_gravity_is_point", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Gravity_Is_Point;

   Is_Gravity_A_Point_Bind : Runtime.Method_Cache;

   function Is_Gravity_A_Point (Self : Godot.Area3D.Area3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Gravity_A_Point_Bind, "Area3D", "is_gravity_a_point", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Gravity_A_Point;

   Set_Gravity_Point_Unit_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Gravity_Point_Unit_Distance (Self : Godot.Area3D.Area3D; Distance_Scale : Float) is
      Distance_Scale_Argument : aliased constant Long_Float := Long_Float (Distance_Scale);
   begin
      Runtime.Call (Set_Gravity_Point_Unit_Distance_Bind, "Area3D", "set_gravity_point_unit_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Distance_Scale_Argument'Address], System.Null_Address);
   end Set_Gravity_Point_Unit_Distance;

   Get_Gravity_Point_Unit_Distance_Bind : Runtime.Method_Cache;

   function Get_Gravity_Point_Unit_Distance (Self : Godot.Area3D.Area3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Gravity_Point_Unit_Distance_Bind, "Area3D", "get_gravity_point_unit_distance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Gravity_Point_Unit_Distance;

   Set_Gravity_Point_Center_Bind : Runtime.Method_Cache;

   procedure Set_Gravity_Point_Center (Self : Godot.Area3D.Area3D; Center : Godot.Vector3) is
      Center_Argument : aliased constant Godot.Vector3 := Center;
   begin
      Runtime.Call (Set_Gravity_Point_Center_Bind, "Area3D", "set_gravity_point_center", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Center_Argument'Address], System.Null_Address);
   end Set_Gravity_Point_Center;

   Get_Gravity_Point_Center_Bind : Runtime.Method_Cache;

   function Get_Gravity_Point_Center (Self : Godot.Area3D.Area3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Gravity_Point_Center_Bind, "Area3D", "get_gravity_point_center", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Gravity_Point_Center;

   Set_Gravity_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Gravity_Direction (Self : Godot.Area3D.Area3D; Direction : Godot.Vector3) is
      Direction_Argument : aliased constant Godot.Vector3 := Direction;
   begin
      Runtime.Call (Set_Gravity_Direction_Bind, "Area3D", "set_gravity_direction", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Direction_Argument'Address], System.Null_Address);
   end Set_Gravity_Direction;

   Get_Gravity_Direction_Bind : Runtime.Method_Cache;

   function Get_Gravity_Direction (Self : Godot.Area3D.Area3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Gravity_Direction_Bind, "Area3D", "get_gravity_direction", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Gravity_Direction;

   Set_Gravity_Bind : Runtime.Method_Cache;

   procedure Set_Gravity (Self : Godot.Area3D.Area3D; Gravity : Float) is
      Gravity_Argument : aliased constant Long_Float := Long_Float (Gravity);
   begin
      Runtime.Call (Set_Gravity_Bind, "Area3D", "set_gravity", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Gravity_Argument'Address], System.Null_Address);
   end Set_Gravity;

   Get_Gravity_Bind : Runtime.Method_Cache;

   function Get_Gravity (Self : Godot.Area3D.Area3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Gravity_Bind, "Area3D", "get_gravity", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Gravity;

   Set_Linear_Damp_Space_Override_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Linear_Damp_Space_Override_Mode
     (Self                : Godot.Area3D.Area3D;
      Space_Override_Mode : Godot.Area3D.SpaceOverride) is
      Space_Override_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Area3D.SpaceOverride'Enum_Rep (Space_Override_Mode);
   begin
      Runtime.Call (Set_Linear_Damp_Space_Override_Mode_Bind, "Area3D", "set_linear_damp_space_override_mode",
         2311433571, Runtime.Not_Null (Godot.Handle (Self)), [Space_Override_Mode_Argument'Address],
         System.Null_Address);
   end Set_Linear_Damp_Space_Override_Mode;

   Get_Linear_Damp_Space_Override_Mode_Bind : Runtime.Method_Cache;

   function Get_Linear_Damp_Space_Override_Mode (Self : Godot.Area3D.Area3D) return Godot.Area3D.SpaceOverride is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Linear_Damp_Space_Override_Mode_Bind, "Area3D", "get_linear_damp_space_override_mode",
         958191869, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Area3D.SpaceOverride'Enum_Val (Result);
   end Get_Linear_Damp_Space_Override_Mode;

   Set_Angular_Damp_Space_Override_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Angular_Damp_Space_Override_Mode
     (Self                : Godot.Area3D.Area3D;
      Space_Override_Mode : Godot.Area3D.SpaceOverride) is
      Space_Override_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Area3D.SpaceOverride'Enum_Rep (Space_Override_Mode);
   begin
      Runtime.Call (Set_Angular_Damp_Space_Override_Mode_Bind, "Area3D", "set_angular_damp_space_override_mode",
         2311433571, Runtime.Not_Null (Godot.Handle (Self)), [Space_Override_Mode_Argument'Address],
         System.Null_Address);
   end Set_Angular_Damp_Space_Override_Mode;

   Get_Angular_Damp_Space_Override_Mode_Bind : Runtime.Method_Cache;

   function Get_Angular_Damp_Space_Override_Mode (Self : Godot.Area3D.Area3D) return Godot.Area3D.SpaceOverride is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Angular_Damp_Space_Override_Mode_Bind, "Area3D", "get_angular_damp_space_override_mode",
         958191869, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Area3D.SpaceOverride'Enum_Val (Result);
   end Get_Angular_Damp_Space_Override_Mode;

   Set_Angular_Damp_Bind : Runtime.Method_Cache;

   procedure Set_Angular_Damp (Self : Godot.Area3D.Area3D; Angular_Damp : Float) is
      Angular_Damp_Argument : aliased constant Long_Float := Long_Float (Angular_Damp);
   begin
      Runtime.Call (Set_Angular_Damp_Bind, "Area3D", "set_angular_damp", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Angular_Damp_Argument'Address], System.Null_Address);
   end Set_Angular_Damp;

   Get_Angular_Damp_Bind : Runtime.Method_Cache;

   function Get_Angular_Damp (Self : Godot.Area3D.Area3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Angular_Damp_Bind, "Area3D", "get_angular_damp", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Angular_Damp;

   Set_Linear_Damp_Bind : Runtime.Method_Cache;

   procedure Set_Linear_Damp (Self : Godot.Area3D.Area3D; Linear_Damp : Float) is
      Linear_Damp_Argument : aliased constant Long_Float := Long_Float (Linear_Damp);
   begin
      Runtime.Call (Set_Linear_Damp_Bind, "Area3D", "set_linear_damp", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Linear_Damp_Argument'Address], System.Null_Address);
   end Set_Linear_Damp;

   Get_Linear_Damp_Bind : Runtime.Method_Cache;

   function Get_Linear_Damp (Self : Godot.Area3D.Area3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Linear_Damp_Bind, "Area3D", "get_linear_damp", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Linear_Damp;

   Set_Priority_Bind : Runtime.Method_Cache;

   procedure Set_Priority (Self : Godot.Area3D.Area3D; Priority : Integer) is
      Priority_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Priority);
   begin
      Runtime.Call (Set_Priority_Bind, "Area3D", "set_priority", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Priority_Argument'Address], System.Null_Address);
   end Set_Priority;

   Get_Priority_Bind : Runtime.Method_Cache;

   function Get_Priority (Self : Godot.Area3D.Area3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Priority_Bind, "Area3D", "get_priority", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Priority;

   Set_Wind_Force_Magnitude_Bind : Runtime.Method_Cache;

   procedure Set_Wind_Force_Magnitude (Self : Godot.Area3D.Area3D; Wind_Force_Magnitude : Float) is
      Wind_Force_Magnitude_Argument : aliased constant Long_Float := Long_Float (Wind_Force_Magnitude);
   begin
      Runtime.Call (Set_Wind_Force_Magnitude_Bind, "Area3D", "set_wind_force_magnitude", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Wind_Force_Magnitude_Argument'Address], System.Null_Address);
   end Set_Wind_Force_Magnitude;

   Get_Wind_Force_Magnitude_Bind : Runtime.Method_Cache;

   function Get_Wind_Force_Magnitude (Self : Godot.Area3D.Area3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Wind_Force_Magnitude_Bind, "Area3D", "get_wind_force_magnitude", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Wind_Force_Magnitude;

   Set_Wind_Attenuation_Factor_Bind : Runtime.Method_Cache;

   procedure Set_Wind_Attenuation_Factor (Self : Godot.Area3D.Area3D; Wind_Attenuation_Factor : Float) is
      Wind_Attenuation_Factor_Argument : aliased constant Long_Float := Long_Float (Wind_Attenuation_Factor);
   begin
      Runtime.Call (Set_Wind_Attenuation_Factor_Bind, "Area3D", "set_wind_attenuation_factor", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Wind_Attenuation_Factor_Argument'Address], System.Null_Address);
   end Set_Wind_Attenuation_Factor;

   Get_Wind_Attenuation_Factor_Bind : Runtime.Method_Cache;

   function Get_Wind_Attenuation_Factor (Self : Godot.Area3D.Area3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Wind_Attenuation_Factor_Bind, "Area3D", "get_wind_attenuation_factor", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Wind_Attenuation_Factor;

   Set_Wind_Source_Path_Bind : Runtime.Method_Cache;

   procedure Set_Wind_Source_Path (Self : Godot.Area3D.Area3D; Wind_Source_Path : Godot.NodePath) is
   begin
      Runtime.Call (Set_Wind_Source_Path_Bind, "Area3D", "set_wind_source_path", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Wind_Source_Path.Value.Native'Address], System.Null_Address);
   end Set_Wind_Source_Path;

   Get_Wind_Source_Path_Bind : Runtime.Method_Cache;

   function Get_Wind_Source_Path (Self : Godot.Area3D.Area3D) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Wind_Source_Path_Bind, "Area3D", "get_wind_source_path", 4075236667,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Wind_Source_Path;

   Set_Monitorable_Bind : Runtime.Method_Cache;

   procedure Set_Monitorable (Self : Godot.Area3D.Area3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Monitorable_Bind, "Area3D", "set_monitorable", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Monitorable;

   Is_Monitorable_Bind : Runtime.Method_Cache;

   function Is_Monitorable (Self : Godot.Area3D.Area3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Monitorable_Bind, "Area3D", "is_monitorable", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Monitorable;

   Set_Monitoring_Bind : Runtime.Method_Cache;

   procedure Set_Monitoring (Self : Godot.Area3D.Area3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Monitoring_Bind, "Area3D", "set_monitoring", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Monitoring;

   Is_Monitoring_Bind : Runtime.Method_Cache;

   function Is_Monitoring (Self : Godot.Area3D.Area3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Monitoring_Bind, "Area3D", "is_monitoring", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Monitoring;

   Get_Overlapping_Bodies_Bind : Runtime.Method_Cache;

   function Get_Overlapping_Bodies (Self : Godot.Area3D.Area3D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Overlapping_Bodies_Bind, "Area3D", "get_overlapping_bodies", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Overlapping_Bodies;

   Get_Overlapping_Areas_Bind : Runtime.Method_Cache;

   function Get_Overlapping_Areas (Self : Godot.Area3D.Area3D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Overlapping_Areas_Bind, "Area3D", "get_overlapping_areas", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Overlapping_Areas;

   Has_Overlapping_Bodies_Bind : Runtime.Method_Cache;

   function Has_Overlapping_Bodies (Self : Godot.Area3D.Area3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Overlapping_Bodies_Bind, "Area3D", "has_overlapping_bodies", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Overlapping_Bodies;

   Has_Overlapping_Areas_Bind : Runtime.Method_Cache;

   function Has_Overlapping_Areas (Self : Godot.Area3D.Area3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Overlapping_Areas_Bind, "Area3D", "has_overlapping_areas", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Overlapping_Areas;

   Overlaps_Body_Bind : Runtime.Method_Cache;

   function Overlaps_Body (Self : Godot.Area3D.Area3D; Body_Value : Godot.Node.Node'Class) return Boolean is
      Body_Value_Argument : aliased constant System.Address := Godot.Handle (Body_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Overlaps_Body_Bind, "Area3D", "overlaps_body", 3093956946, Runtime.Not_Null (Godot.Handle (Self)),
         [Body_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Overlaps_Body;

   Overlaps_Area_Bind : Runtime.Method_Cache;

   function Overlaps_Area (Self : Godot.Area3D.Area3D; Area : Godot.Node.Node'Class) return Boolean is
      Area_Argument : aliased constant System.Address := Godot.Handle (Area);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Overlaps_Area_Bind, "Area3D", "overlaps_area", 3093956946, Runtime.Not_Null (Godot.Handle (Self)),
         [Area_Argument'Address], Result'Address);
      return Result /= 0;
   end Overlaps_Area;

   Set_Audio_Bus_Override_Bind : Runtime.Method_Cache;

   procedure Set_Audio_Bus_Override (Self : Godot.Area3D.Area3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Audio_Bus_Override_Bind, "Area3D", "set_audio_bus_override", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Audio_Bus_Override;

   Is_Overriding_Audio_Bus_Bind : Runtime.Method_Cache;

   function Is_Overriding_Audio_Bus (Self : Godot.Area3D.Area3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Overriding_Audio_Bus_Bind, "Area3D", "is_overriding_audio_bus", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Overriding_Audio_Bus;

   Set_Audio_Bus_Name_Bind : Runtime.Method_Cache;

   procedure Set_Audio_Bus_Name (Self : Godot.Area3D.Area3D; Name : Godot.StringName) is
   begin
      Runtime.Call (Set_Audio_Bus_Name_Bind, "Area3D", "set_audio_bus_name", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Set_Audio_Bus_Name;

   Get_Audio_Bus_Name_Bind : Runtime.Method_Cache;

   function Get_Audio_Bus_Name (Self : Godot.Area3D.Area3D) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Audio_Bus_Name_Bind, "Area3D", "get_audio_bus_name", 2002593661,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Audio_Bus_Name;

   Set_Use_Reverb_Bus_Bind : Runtime.Method_Cache;

   procedure Set_Use_Reverb_Bus (Self : Godot.Area3D.Area3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Reverb_Bus_Bind, "Area3D", "set_use_reverb_bus", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Reverb_Bus;

   Is_Using_Reverb_Bus_Bind : Runtime.Method_Cache;

   function Is_Using_Reverb_Bus (Self : Godot.Area3D.Area3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Reverb_Bus_Bind, "Area3D", "is_using_reverb_bus", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Reverb_Bus;

   Set_Reverb_Bus_Name_Bind : Runtime.Method_Cache;

   procedure Set_Reverb_Bus_Name (Self : Godot.Area3D.Area3D; Name : Godot.StringName) is
   begin
      Runtime.Call (Set_Reverb_Bus_Name_Bind, "Area3D", "set_reverb_bus_name", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Set_Reverb_Bus_Name;

   Get_Reverb_Bus_Name_Bind : Runtime.Method_Cache;

   function Get_Reverb_Bus_Name (Self : Godot.Area3D.Area3D) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Reverb_Bus_Name_Bind, "Area3D", "get_reverb_bus_name", 2002593661,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Reverb_Bus_Name;

   Set_Reverb_Amount_Bind : Runtime.Method_Cache;

   procedure Set_Reverb_Amount (Self : Godot.Area3D.Area3D; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Reverb_Amount_Bind, "Area3D", "set_reverb_amount", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Reverb_Amount;

   Get_Reverb_Amount_Bind : Runtime.Method_Cache;

   function Get_Reverb_Amount (Self : Godot.Area3D.Area3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Reverb_Amount_Bind, "Area3D", "get_reverb_amount", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Reverb_Amount;

   Set_Reverb_Uniformity_Bind : Runtime.Method_Cache;

   procedure Set_Reverb_Uniformity (Self : Godot.Area3D.Area3D; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Reverb_Uniformity_Bind, "Area3D", "set_reverb_uniformity", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Reverb_Uniformity;

   Get_Reverb_Uniformity_Bind : Runtime.Method_Cache;

   function Get_Reverb_Uniformity (Self : Godot.Area3D.Area3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Reverb_Uniformity_Bind, "Area3D", "get_reverb_uniformity", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Reverb_Uniformity;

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
      Input_Event_Callback :
        access procedure
          (Self           : in out Extended;
           Camera         : Godot.Camera3D.Camera3D'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Event_Position : Godot.Vector3;
           Normal         : Godot.Vector3;
           Shape_Idx      : Integer) := Input_Event;
      procedure Input_Event_Thunk
        is new Godot.Virtuals.CollisionObject3D.Input_Event
          (Extended, Input_Event_Callback);
      Mouse_Enter_Callback :
        access procedure
          (Self : in out Extended) := Mouse_Enter;
      procedure Mouse_Enter_Thunk
        is new Godot.Virtuals.CollisionObject3D.Mouse_Enter
          (Extended, Mouse_Enter_Callback);
      Mouse_Exit_Callback :
        access procedure
          (Self : in out Extended) := Mouse_Exit;
      procedure Mouse_Exit_Thunk
        is new Godot.Virtuals.CollisionObject3D.Mouse_Exit
          (Extended, Mouse_Exit_Callback);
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
         Class := Registry.New_Class (Name, "Area3D", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("Area3D", Godot.Area3D.Area3D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Area3D;
