--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.Curve3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Curve3D.Curve3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Curve3D'Class is
   begin
      return Curve3D'Class (Runtime.Construct_Object ("Curve3D", Curve3D'Tag));
   end Create;

   Get_Point_Count_Bind : Runtime.Method_Cache;

   function Get_Point_Count (Self : Godot.Curve3D.Curve3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Point_Count_Bind, "Curve3D", "get_point_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Point_Count;

   Set_Point_Count_Bind : Runtime.Method_Cache;

   procedure Set_Point_Count (Self : Godot.Curve3D.Curve3D; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Point_Count_Bind, "Curve3D", "set_point_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Count_Argument'Address], System.Null_Address);
   end Set_Point_Count;

   Add_Point_Bind : Runtime.Method_Cache;

   procedure Add_Point
     (Self      : Godot.Curve3D.Curve3D;
      Position  : Godot.Vector3;
      In_Value  : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0);
      Out_Value : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0);
      Index     : Integer := -1) is
      Position_Argument : aliased constant Godot.Vector3 := Position;
      In_Value_Argument : aliased constant Godot.Vector3 := In_Value;
      Out_Value_Argument : aliased constant Godot.Vector3 := Out_Value;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Add_Point_Bind, "Curve3D", "add_point", 2931053748, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address, In_Value_Argument'Address, Out_Value_Argument'Address, Index_Argument'Address],
         System.Null_Address);
   end Add_Point;

   Set_Point_Position_Bind : Runtime.Method_Cache;

   procedure Set_Point_Position
     (Self     : Godot.Curve3D.Curve3D;
      Idx      : Integer;
      Position : Godot.Vector3) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Set_Point_Position_Bind, "Curve3D", "set_point_position", 1530502735,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Position_Argument'Address],
         System.Null_Address);
   end Set_Point_Position;

   Get_Point_Position_Bind : Runtime.Method_Cache;

   function Get_Point_Position (Self : Godot.Curve3D.Curve3D; Idx : Integer) return Godot.Vector3 is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Point_Position_Bind, "Curve3D", "get_point_position", 711720468,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Point_Position;

   Set_Point_Tilt_Bind : Runtime.Method_Cache;

   procedure Set_Point_Tilt
     (Self : Godot.Curve3D.Curve3D;
      Idx  : Integer;
      Tilt : Float) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Tilt_Argument : aliased constant Long_Float := Long_Float (Tilt);
   begin
      Runtime.Call (Set_Point_Tilt_Bind, "Curve3D", "set_point_tilt", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Tilt_Argument'Address], System.Null_Address);
   end Set_Point_Tilt;

   Get_Point_Tilt_Bind : Runtime.Method_Cache;

   function Get_Point_Tilt (Self : Godot.Curve3D.Curve3D; Idx : Integer) return Float is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Point_Tilt_Bind, "Curve3D", "get_point_tilt", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Point_Tilt;

   Set_Point_In_Bind : Runtime.Method_Cache;

   procedure Set_Point_In
     (Self     : Godot.Curve3D.Curve3D;
      Idx      : Integer;
      Position : Godot.Vector3) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Set_Point_In_Bind, "Curve3D", "set_point_in", 1530502735, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Set_Point_In;

   Get_Point_In_Bind : Runtime.Method_Cache;

   function Get_Point_In (Self : Godot.Curve3D.Curve3D; Idx : Integer) return Godot.Vector3 is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Point_In_Bind, "Curve3D", "get_point_in", 711720468, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Point_In;

   Set_Point_Out_Bind : Runtime.Method_Cache;

   procedure Set_Point_Out
     (Self     : Godot.Curve3D.Curve3D;
      Idx      : Integer;
      Position : Godot.Vector3) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Set_Point_Out_Bind, "Curve3D", "set_point_out", 1530502735,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Position_Argument'Address],
         System.Null_Address);
   end Set_Point_Out;

   Get_Point_Out_Bind : Runtime.Method_Cache;

   function Get_Point_Out (Self : Godot.Curve3D.Curve3D; Idx : Integer) return Godot.Vector3 is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Point_Out_Bind, "Curve3D", "get_point_out", 711720468, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Point_Out;

   Remove_Point_Bind : Runtime.Method_Cache;

   procedure Remove_Point (Self : Godot.Curve3D.Curve3D; Idx : Integer) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Remove_Point_Bind, "Curve3D", "remove_point", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address], System.Null_Address);
   end Remove_Point;

   Clear_Points_Bind : Runtime.Method_Cache;

   procedure Clear_Points (Self : Godot.Curve3D.Curve3D) is
   begin
      Runtime.Call (Clear_Points_Bind, "Curve3D", "clear_points", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Points;

   Sample_Bind : Runtime.Method_Cache;

   function Sample
     (Self : Godot.Curve3D.Curve3D;
      Idx  : Integer;
      T    : Float) return Godot.Vector3 is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      T_Argument : aliased constant Long_Float := Long_Float (T);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Sample_Bind, "Curve3D", "sample", 3285246857, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address, T_Argument'Address], Result'Address);
      return Result;
   end Sample;

   Samplef_Bind : Runtime.Method_Cache;

   function Samplef (Self : Godot.Curve3D.Curve3D; Fofs : Float) return Godot.Vector3 is
      Fofs_Argument : aliased constant Long_Float := Long_Float (Fofs);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Samplef_Bind, "Curve3D", "samplef", 2553580215, Runtime.Not_Null (Godot.Handle (Self)),
         [Fofs_Argument'Address], Result'Address);
      return Result;
   end Samplef;

   Set_Closed_Bind : Runtime.Method_Cache;

   procedure Set_Closed (Self : Godot.Curve3D.Curve3D; Closed : Boolean) is
      Closed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Closed);
   begin
      Runtime.Call (Set_Closed_Bind, "Curve3D", "set_closed", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Closed_Argument'Address], System.Null_Address);
   end Set_Closed;

   Is_Closed_Bind : Runtime.Method_Cache;

   function Is_Closed (Self : Godot.Curve3D.Curve3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Closed_Bind, "Curve3D", "is_closed", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Closed;

   Set_Bake_Interval_Bind : Runtime.Method_Cache;

   procedure Set_Bake_Interval (Self : Godot.Curve3D.Curve3D; Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Bake_Interval_Bind, "Curve3D", "set_bake_interval", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Distance_Argument'Address], System.Null_Address);
   end Set_Bake_Interval;

   Get_Bake_Interval_Bind : Runtime.Method_Cache;

   function Get_Bake_Interval (Self : Godot.Curve3D.Curve3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Bake_Interval_Bind, "Curve3D", "get_bake_interval", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Bake_Interval;

   Set_Up_Vector_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Up_Vector_Enabled (Self : Godot.Curve3D.Curve3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Up_Vector_Enabled_Bind, "Curve3D", "set_up_vector_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Up_Vector_Enabled;

   Is_Up_Vector_Enabled_Bind : Runtime.Method_Cache;

   function Is_Up_Vector_Enabled (Self : Godot.Curve3D.Curve3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Up_Vector_Enabled_Bind, "Curve3D", "is_up_vector_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Up_Vector_Enabled;

   Get_Baked_Length_Bind : Runtime.Method_Cache;

   function Get_Baked_Length (Self : Godot.Curve3D.Curve3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Baked_Length_Bind, "Curve3D", "get_baked_length", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Baked_Length;

   Sample_Baked_Bind : Runtime.Method_Cache;

   function Sample_Baked
     (Self   : Godot.Curve3D.Curve3D;
      Offset : Float := 0.0;
      Cubic  : Boolean := False) return Godot.Vector3 is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
      Cubic_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Cubic);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Sample_Baked_Bind, "Curve3D", "sample_baked", 1350085894, Runtime.Not_Null (Godot.Handle (Self)),
         [Offset_Argument'Address, Cubic_Argument'Address], Result'Address);
      return Result;
   end Sample_Baked;

   Sample_Baked_With_Rotation_Bind : Runtime.Method_Cache;

   function Sample_Baked_With_Rotation
     (Self       : Godot.Curve3D.Curve3D;
      Offset     : Float := 0.0;
      Cubic      : Boolean := False;
      Apply_Tilt : Boolean := False) return Godot.Transform3D is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
      Cubic_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Cubic);
      Apply_Tilt_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Apply_Tilt);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Sample_Baked_With_Rotation_Bind, "Curve3D", "sample_baked_with_rotation", 1939359131,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address, Cubic_Argument'Address,
         Apply_Tilt_Argument'Address], Result'Address);
      return Result;
   end Sample_Baked_With_Rotation;

   Sample_Baked_Up_Vector_Bind : Runtime.Method_Cache;

   function Sample_Baked_Up_Vector
     (Self       : Godot.Curve3D.Curve3D;
      Offset     : Float;
      Apply_Tilt : Boolean := False) return Godot.Vector3 is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
      Apply_Tilt_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Apply_Tilt);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Sample_Baked_Up_Vector_Bind, "Curve3D", "sample_baked_up_vector", 1362627031,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address, Apply_Tilt_Argument'Address],
         Result'Address);
      return Result;
   end Sample_Baked_Up_Vector;

   Get_Baked_Points_Bind : Runtime.Method_Cache;

   function Get_Baked_Points (Self : Godot.Curve3D.Curve3D) return Godot.PackedVector3Array is
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Get_Baked_Points_Bind, "Curve3D", "get_baked_points", 497664490,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Baked_Points;

   Get_Baked_Tilts_Bind : Runtime.Method_Cache;

   function Get_Baked_Tilts (Self : Godot.Curve3D.Curve3D) return Godot.PackedFloat32Array is
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Get_Baked_Tilts_Bind, "Curve3D", "get_baked_tilts", 675695659,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Baked_Tilts;

   Get_Baked_Up_Vectors_Bind : Runtime.Method_Cache;

   function Get_Baked_Up_Vectors (Self : Godot.Curve3D.Curve3D) return Godot.PackedVector3Array is
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Get_Baked_Up_Vectors_Bind, "Curve3D", "get_baked_up_vectors", 497664490,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Baked_Up_Vectors;

   Get_Closest_Point_Bind : Runtime.Method_Cache;

   function Get_Closest_Point (Self : Godot.Curve3D.Curve3D; To_Point : Godot.Vector3) return Godot.Vector3 is
      To_Point_Argument : aliased constant Godot.Vector3 := To_Point;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Closest_Point_Bind, "Curve3D", "get_closest_point", 192990374,
         Runtime.Not_Null (Godot.Handle (Self)), [To_Point_Argument'Address], Result'Address);
      return Result;
   end Get_Closest_Point;

   Get_Closest_Offset_Bind : Runtime.Method_Cache;

   function Get_Closest_Offset (Self : Godot.Curve3D.Curve3D; To_Point : Godot.Vector3) return Float is
      To_Point_Argument : aliased constant Godot.Vector3 := To_Point;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Closest_Offset_Bind, "Curve3D", "get_closest_offset", 1109078154,
         Runtime.Not_Null (Godot.Handle (Self)), [To_Point_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Closest_Offset;

   Tessellate_Bind : Runtime.Method_Cache;

   function Tessellate
     (Self              : Godot.Curve3D.Curve3D;
      Max_Stages        : Integer := 5;
      Tolerance_Degrees : Float := 4.0) return Godot.PackedVector3Array is
      Max_Stages_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Stages);
      Tolerance_Degrees_Argument : aliased constant Long_Float := Long_Float (Tolerance_Degrees);
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Tessellate_Bind, "Curve3D", "tessellate", 1519759391, Runtime.Not_Null (Godot.Handle (Self)),
         [Max_Stages_Argument'Address, Tolerance_Degrees_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Tessellate;

   Tessellate_Even_Length_Bind : Runtime.Method_Cache;

   function Tessellate_Even_Length
     (Self             : Godot.Curve3D.Curve3D;
      Max_Stages       : Integer := 5;
      Tolerance_Length : Float := 0.2) return Godot.PackedVector3Array is
      Max_Stages_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Stages);
      Tolerance_Length_Argument : aliased constant Long_Float := Long_Float (Tolerance_Length);
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Tessellate_Even_Length_Bind, "Curve3D", "tessellate_even_length", 133237049,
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
      Runtime.Register_Class ("Curve3D", Godot.Curve3D.Curve3D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Curve3D;
