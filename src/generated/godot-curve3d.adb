--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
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
         Class := Registry.New_Class (Name, "Curve3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("Curve3D", Godot.Curve3D.Curve3D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Curve3D;
