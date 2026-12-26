--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.Curve is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Curve.Curve do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Curve'Class is
   begin
      return Curve'Class (Runtime.Construct_Object ("Curve", Curve'Tag));
   end Create;

   Get_Point_Count_Bind : Runtime.Method_Cache;

   function Get_Point_Count (Self : Godot.Curve.Curve) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Point_Count_Bind, "Curve", "get_point_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Point_Count;

   Set_Point_Count_Bind : Runtime.Method_Cache;

   procedure Set_Point_Count (Self : Godot.Curve.Curve; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Point_Count_Bind, "Curve", "set_point_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Count_Argument'Address], System.Null_Address);
   end Set_Point_Count;

   Add_Point_Bind : Runtime.Method_Cache;

   function Add_Point
     (Self          : Godot.Curve.Curve;
      Position      : Godot.Vector2;
      Left_Tangent  : Float := 0.0;
      Right_Tangent : Float := 0.0;
      Left_Mode     : Godot.Curve.TangentMode := Godot.Curve.TANGENT_FREE;
      Right_Mode    : Godot.Curve.TangentMode := Godot.Curve.TANGENT_FREE) return Integer is
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Left_Tangent_Argument : aliased constant Long_Float := Long_Float (Left_Tangent);
      Right_Tangent_Argument : aliased constant Long_Float := Long_Float (Right_Tangent);
      Left_Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Curve.TangentMode'Enum_Rep (Left_Mode);
      Right_Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Curve.TangentMode'Enum_Rep (Right_Mode);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Point_Bind, "Curve", "add_point", 434072736, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address, Left_Tangent_Argument'Address, Right_Tangent_Argument'Address,
         Left_Mode_Argument'Address, Right_Mode_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Point;

   Remove_Point_Bind : Runtime.Method_Cache;

   procedure Remove_Point (Self : Godot.Curve.Curve; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Remove_Point_Bind, "Curve", "remove_point", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address], System.Null_Address);
   end Remove_Point;

   Clear_Points_Bind : Runtime.Method_Cache;

   procedure Clear_Points (Self : Godot.Curve.Curve) is
   begin
      Runtime.Call (Clear_Points_Bind, "Curve", "clear_points", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Points;

   Get_Point_Position_Bind : Runtime.Method_Cache;

   function Get_Point_Position (Self : Godot.Curve.Curve; Index : Integer) return Godot.Vector2 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Point_Position_Bind, "Curve", "get_point_position", 2299179447,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result;
   end Get_Point_Position;

   Set_Point_Value_Bind : Runtime.Method_Cache;

   procedure Set_Point_Value
     (Self  : Godot.Curve.Curve;
      Index : Integer;
      Y     : Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Y_Argument : aliased constant Long_Float := Long_Float (Y);
   begin
      Runtime.Call (Set_Point_Value_Bind, "Curve", "set_point_value", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Y_Argument'Address], System.Null_Address);
   end Set_Point_Value;

   Set_Point_Offset_Bind : Runtime.Method_Cache;

   function Set_Point_Offset
     (Self   : Godot.Curve.Curve;
      Index  : Integer;
      Offset : Float) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Point_Offset_Bind, "Curve", "set_point_offset", 3780573764,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Offset_Argument'Address], Result'Address);
      return Integer (Result);
   end Set_Point_Offset;

   Sample_Bind : Runtime.Method_Cache;

   function Sample (Self : Godot.Curve.Curve; Offset : Float) return Float is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Sample_Bind, "Curve", "sample", 3919130443, Runtime.Not_Null (Godot.Handle (Self)),
         [Offset_Argument'Address], Result'Address);
      return Float (Result);
   end Sample;

   Sample_Baked_Bind : Runtime.Method_Cache;

   function Sample_Baked (Self : Godot.Curve.Curve; Offset : Float) return Float is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Sample_Baked_Bind, "Curve", "sample_baked", 3919130443, Runtime.Not_Null (Godot.Handle (Self)),
         [Offset_Argument'Address], Result'Address);
      return Float (Result);
   end Sample_Baked;

   Get_Point_Left_Tangent_Bind : Runtime.Method_Cache;

   function Get_Point_Left_Tangent (Self : Godot.Curve.Curve; Index : Integer) return Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Point_Left_Tangent_Bind, "Curve", "get_point_left_tangent", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Point_Left_Tangent;

   Get_Point_Right_Tangent_Bind : Runtime.Method_Cache;

   function Get_Point_Right_Tangent (Self : Godot.Curve.Curve; Index : Integer) return Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Point_Right_Tangent_Bind, "Curve", "get_point_right_tangent", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Point_Right_Tangent;

   Get_Point_Left_Mode_Bind : Runtime.Method_Cache;

   function Get_Point_Left_Mode (Self : Godot.Curve.Curve; Index : Integer) return Godot.Curve.TangentMode is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Point_Left_Mode_Bind, "Curve", "get_point_left_mode", 426950354,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.Curve.TangentMode'Enum_Val (Result);
   end Get_Point_Left_Mode;

   Get_Point_Right_Mode_Bind : Runtime.Method_Cache;

   function Get_Point_Right_Mode (Self : Godot.Curve.Curve; Index : Integer) return Godot.Curve.TangentMode is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Point_Right_Mode_Bind, "Curve", "get_point_right_mode", 426950354,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.Curve.TangentMode'Enum_Val (Result);
   end Get_Point_Right_Mode;

   Set_Point_Left_Tangent_Bind : Runtime.Method_Cache;

   procedure Set_Point_Left_Tangent
     (Self    : Godot.Curve.Curve;
      Index   : Integer;
      Tangent : Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Tangent_Argument : aliased constant Long_Float := Long_Float (Tangent);
   begin
      Runtime.Call (Set_Point_Left_Tangent_Bind, "Curve", "set_point_left_tangent", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Tangent_Argument'Address],
         System.Null_Address);
   end Set_Point_Left_Tangent;

   Set_Point_Right_Tangent_Bind : Runtime.Method_Cache;

   procedure Set_Point_Right_Tangent
     (Self    : Godot.Curve.Curve;
      Index   : Integer;
      Tangent : Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Tangent_Argument : aliased constant Long_Float := Long_Float (Tangent);
   begin
      Runtime.Call (Set_Point_Right_Tangent_Bind, "Curve", "set_point_right_tangent", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Tangent_Argument'Address],
         System.Null_Address);
   end Set_Point_Right_Tangent;

   Set_Point_Left_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Point_Left_Mode
     (Self  : Godot.Curve.Curve;
      Index : Integer;
      Mode  : Godot.Curve.TangentMode) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Curve.TangentMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Point_Left_Mode_Bind, "Curve", "set_point_left_mode", 1217242874,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Mode_Argument'Address], System.Null_Address);
   end Set_Point_Left_Mode;

   Set_Point_Right_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Point_Right_Mode
     (Self  : Godot.Curve.Curve;
      Index : Integer;
      Mode  : Godot.Curve.TangentMode) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Curve.TangentMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Point_Right_Mode_Bind, "Curve", "set_point_right_mode", 1217242874,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Mode_Argument'Address], System.Null_Address);
   end Set_Point_Right_Mode;

   Get_Min_Value_Bind : Runtime.Method_Cache;

   function Get_Min_Value (Self : Godot.Curve.Curve) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Min_Value_Bind, "Curve", "get_min_value", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Min_Value;

   Set_Min_Value_Bind : Runtime.Method_Cache;

   procedure Set_Min_Value (Self : Godot.Curve.Curve; Min : Float) is
      Min_Argument : aliased constant Long_Float := Long_Float (Min);
   begin
      Runtime.Call (Set_Min_Value_Bind, "Curve", "set_min_value", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Min_Argument'Address], System.Null_Address);
   end Set_Min_Value;

   Get_Max_Value_Bind : Runtime.Method_Cache;

   function Get_Max_Value (Self : Godot.Curve.Curve) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Max_Value_Bind, "Curve", "get_max_value", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Max_Value;

   Set_Max_Value_Bind : Runtime.Method_Cache;

   procedure Set_Max_Value (Self : Godot.Curve.Curve; Max : Float) is
      Max_Argument : aliased constant Long_Float := Long_Float (Max);
   begin
      Runtime.Call (Set_Max_Value_Bind, "Curve", "set_max_value", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Max_Argument'Address], System.Null_Address);
   end Set_Max_Value;

   Get_Value_Range_Bind : Runtime.Method_Cache;

   function Get_Value_Range (Self : Godot.Curve.Curve) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Value_Range_Bind, "Curve", "get_value_range", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Value_Range;

   Get_Min_Domain_Bind : Runtime.Method_Cache;

   function Get_Min_Domain (Self : Godot.Curve.Curve) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Min_Domain_Bind, "Curve", "get_min_domain", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Min_Domain;

   Set_Min_Domain_Bind : Runtime.Method_Cache;

   procedure Set_Min_Domain (Self : Godot.Curve.Curve; Min : Float) is
      Min_Argument : aliased constant Long_Float := Long_Float (Min);
   begin
      Runtime.Call (Set_Min_Domain_Bind, "Curve", "set_min_domain", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Min_Argument'Address], System.Null_Address);
   end Set_Min_Domain;

   Get_Max_Domain_Bind : Runtime.Method_Cache;

   function Get_Max_Domain (Self : Godot.Curve.Curve) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Max_Domain_Bind, "Curve", "get_max_domain", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Max_Domain;

   Set_Max_Domain_Bind : Runtime.Method_Cache;

   procedure Set_Max_Domain (Self : Godot.Curve.Curve; Max : Float) is
      Max_Argument : aliased constant Long_Float := Long_Float (Max);
   begin
      Runtime.Call (Set_Max_Domain_Bind, "Curve", "set_max_domain", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Max_Argument'Address], System.Null_Address);
   end Set_Max_Domain;

   Get_Domain_Range_Bind : Runtime.Method_Cache;

   function Get_Domain_Range (Self : Godot.Curve.Curve) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Domain_Range_Bind, "Curve", "get_domain_range", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Domain_Range;

   Clean_Dupes_Bind : Runtime.Method_Cache;

   procedure Clean_Dupes (Self : Godot.Curve.Curve) is
   begin
      Runtime.Call (Clean_Dupes_Bind, "Curve", "clean_dupes", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clean_Dupes;

   Bake_Bind : Runtime.Method_Cache;

   procedure Bake (Self : Godot.Curve.Curve) is
   begin
      Runtime.Call (Bake_Bind, "Curve", "bake", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Bake;

   Get_Bake_Resolution_Bind : Runtime.Method_Cache;

   function Get_Bake_Resolution (Self : Godot.Curve.Curve) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bake_Resolution_Bind, "Curve", "get_bake_resolution", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Bake_Resolution;

   Set_Bake_Resolution_Bind : Runtime.Method_Cache;

   procedure Set_Bake_Resolution (Self : Godot.Curve.Curve; Resolution : Integer) is
      Resolution_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Resolution);
   begin
      Runtime.Call (Set_Bake_Resolution_Bind, "Curve", "set_bake_resolution", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Resolution_Argument'Address], System.Null_Address);
   end Set_Bake_Resolution;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Setup_Local_To_Scene /= null then
            Shared.Add_Virtual ("_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Shared.Add_Virtual ("_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Shared.Add_Virtual ("_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Shared.Add_Virtual ("_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Curve", Godot.Curve.Curve'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Curve;
