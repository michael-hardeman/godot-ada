--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.Curve2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Curve2D.Curve2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Curve2D'Class is
   begin
      return Curve2D'Class (Runtime.Construct_Object ("Curve2D", Curve2D'Tag));
   end Create;

   Get_Point_Count_Bind : Runtime.Method_Cache;

   function Get_Point_Count (Self : Godot.Curve2D.Curve2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Point_Count_Bind, "Curve2D", "get_point_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Point_Count;

   Set_Point_Count_Bind : Runtime.Method_Cache;

   procedure Set_Point_Count (Self : Godot.Curve2D.Curve2D; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Point_Count_Bind, "Curve2D", "set_point_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Count_Argument'Address], System.Null_Address);
   end Set_Point_Count;

   Add_Point_Bind : Runtime.Method_Cache;

   procedure Add_Point
     (Self      : Godot.Curve2D.Curve2D;
      Position  : Godot.Vector2;
      In_Value  : Godot.Vector2 := Godot.Vector2'(0.0, 0.0);
      Out_Value : Godot.Vector2 := Godot.Vector2'(0.0, 0.0);
      Index     : Integer := -1) is
      Position_Argument : aliased constant Godot.Vector2 := Position;
      In_Value_Argument : aliased constant Godot.Vector2 := In_Value;
      Out_Value_Argument : aliased constant Godot.Vector2 := Out_Value;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Add_Point_Bind, "Curve2D", "add_point", 4175465202, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address, In_Value_Argument'Address, Out_Value_Argument'Address, Index_Argument'Address],
         System.Null_Address);
   end Add_Point;

   Set_Point_Position_Bind : Runtime.Method_Cache;

   procedure Set_Point_Position
     (Self     : Godot.Curve2D.Curve2D;
      Idx      : Integer;
      Position : Godot.Vector2) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Set_Point_Position_Bind, "Curve2D", "set_point_position", 163021252,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Position_Argument'Address],
         System.Null_Address);
   end Set_Point_Position;

   Get_Point_Position_Bind : Runtime.Method_Cache;

   function Get_Point_Position (Self : Godot.Curve2D.Curve2D; Idx : Integer) return Godot.Vector2 is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Point_Position_Bind, "Curve2D", "get_point_position", 2299179447,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Point_Position;

   Set_Point_In_Bind : Runtime.Method_Cache;

   procedure Set_Point_In
     (Self     : Godot.Curve2D.Curve2D;
      Idx      : Integer;
      Position : Godot.Vector2) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Set_Point_In_Bind, "Curve2D", "set_point_in", 163021252, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Set_Point_In;

   Get_Point_In_Bind : Runtime.Method_Cache;

   function Get_Point_In (Self : Godot.Curve2D.Curve2D; Idx : Integer) return Godot.Vector2 is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Point_In_Bind, "Curve2D", "get_point_in", 2299179447, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Point_In;

   Set_Point_Out_Bind : Runtime.Method_Cache;

   procedure Set_Point_Out
     (Self     : Godot.Curve2D.Curve2D;
      Idx      : Integer;
      Position : Godot.Vector2) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Set_Point_Out_Bind, "Curve2D", "set_point_out", 163021252, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Set_Point_Out;

   Get_Point_Out_Bind : Runtime.Method_Cache;

   function Get_Point_Out (Self : Godot.Curve2D.Curve2D; Idx : Integer) return Godot.Vector2 is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Point_Out_Bind, "Curve2D", "get_point_out", 2299179447,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Point_Out;

   Remove_Point_Bind : Runtime.Method_Cache;

   procedure Remove_Point (Self : Godot.Curve2D.Curve2D; Idx : Integer) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Remove_Point_Bind, "Curve2D", "remove_point", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address], System.Null_Address);
   end Remove_Point;

   Clear_Points_Bind : Runtime.Method_Cache;

   procedure Clear_Points (Self : Godot.Curve2D.Curve2D) is
   begin
      Runtime.Call (Clear_Points_Bind, "Curve2D", "clear_points", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Points;

   Sample_Bind : Runtime.Method_Cache;

   function Sample
     (Self : Godot.Curve2D.Curve2D;
      Idx  : Integer;
      T    : Float) return Godot.Vector2 is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      T_Argument : aliased constant Long_Float := Long_Float (T);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Sample_Bind, "Curve2D", "sample", 26514310, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address, T_Argument'Address], Result'Address);
      return Result;
   end Sample;

   Samplef_Bind : Runtime.Method_Cache;

   function Samplef (Self : Godot.Curve2D.Curve2D; Fofs : Float) return Godot.Vector2 is
      Fofs_Argument : aliased constant Long_Float := Long_Float (Fofs);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Samplef_Bind, "Curve2D", "samplef", 3588506812, Runtime.Not_Null (Godot.Handle (Self)),
         [Fofs_Argument'Address], Result'Address);
      return Result;
   end Samplef;

   Set_Bake_Interval_Bind : Runtime.Method_Cache;

   procedure Set_Bake_Interval (Self : Godot.Curve2D.Curve2D; Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Bake_Interval_Bind, "Curve2D", "set_bake_interval", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Distance_Argument'Address], System.Null_Address);
   end Set_Bake_Interval;

   Get_Bake_Interval_Bind : Runtime.Method_Cache;

   function Get_Bake_Interval (Self : Godot.Curve2D.Curve2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Bake_Interval_Bind, "Curve2D", "get_bake_interval", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Bake_Interval;

   Get_Baked_Length_Bind : Runtime.Method_Cache;

   function Get_Baked_Length (Self : Godot.Curve2D.Curve2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Baked_Length_Bind, "Curve2D", "get_baked_length", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Baked_Length;

   Sample_Baked_Bind : Runtime.Method_Cache;

   function Sample_Baked
     (Self   : Godot.Curve2D.Curve2D;
      Offset : Float := 0.0;
      Cubic  : Boolean := False) return Godot.Vector2 is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
      Cubic_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Cubic);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Sample_Baked_Bind, "Curve2D", "sample_baked", 3464257706, Runtime.Not_Null (Godot.Handle (Self)),
         [Offset_Argument'Address, Cubic_Argument'Address], Result'Address);
      return Result;
   end Sample_Baked;

   Sample_Baked_With_Rotation_Bind : Runtime.Method_Cache;

   function Sample_Baked_With_Rotation
     (Self   : Godot.Curve2D.Curve2D;
      Offset : Float := 0.0;
      Cubic  : Boolean := False) return Godot.Transform2D is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
      Cubic_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Cubic);
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Sample_Baked_With_Rotation_Bind, "Curve2D", "sample_baked_with_rotation", 3296056341,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address, Cubic_Argument'Address], Result'Address);
      return Result;
   end Sample_Baked_With_Rotation;

   Get_Baked_Points_Bind : Runtime.Method_Cache;

   function Get_Baked_Points (Self : Godot.Curve2D.Curve2D) return Godot.PackedVector2Array is
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Baked_Points_Bind, "Curve2D", "get_baked_points", 2961356807,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Baked_Points;

   Get_Closest_Point_Bind : Runtime.Method_Cache;

   function Get_Closest_Point (Self : Godot.Curve2D.Curve2D; To_Point : Godot.Vector2) return Godot.Vector2 is
      To_Point_Argument : aliased constant Godot.Vector2 := To_Point;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Closest_Point_Bind, "Curve2D", "get_closest_point", 2656412154,
         Runtime.Not_Null (Godot.Handle (Self)), [To_Point_Argument'Address], Result'Address);
      return Result;
   end Get_Closest_Point;

   Get_Closest_Offset_Bind : Runtime.Method_Cache;

   function Get_Closest_Offset (Self : Godot.Curve2D.Curve2D; To_Point : Godot.Vector2) return Float is
      To_Point_Argument : aliased constant Godot.Vector2 := To_Point;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Closest_Offset_Bind, "Curve2D", "get_closest_offset", 2276447920,
         Runtime.Not_Null (Godot.Handle (Self)), [To_Point_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Closest_Offset;

   Tessellate_Bind : Runtime.Method_Cache;

   function Tessellate
     (Self              : Godot.Curve2D.Curve2D;
      Max_Stages        : Integer := 5;
      Tolerance_Degrees : Float := 4.0) return Godot.PackedVector2Array is
      Max_Stages_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Stages);
      Tolerance_Degrees_Argument : aliased constant Long_Float := Long_Float (Tolerance_Degrees);
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Tessellate_Bind, "Curve2D", "tessellate", 958145977, Runtime.Not_Null (Godot.Handle (Self)),
         [Max_Stages_Argument'Address, Tolerance_Degrees_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Tessellate;

   Tessellate_Even_Length_Bind : Runtime.Method_Cache;

   function Tessellate_Even_Length
     (Self             : Godot.Curve2D.Curve2D;
      Max_Stages       : Integer := 5;
      Tolerance_Length : Float := 20.0) return Godot.PackedVector2Array is
      Max_Stages_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Stages);
      Tolerance_Length_Argument : aliased constant Long_Float := Long_Float (Tolerance_Length);
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Tessellate_Even_Length_Bind, "Curve2D", "tessellate_even_length", 2319761637,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Stages_Argument'Address, Tolerance_Length_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Tessellate_Even_Length;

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
      Runtime.Register_Class ("Curve2D", Godot.Curve2D.Curve2D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Curve2D;
