--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.PolygonPathFinder is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PolygonPathFinder.PolygonPathFinder do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PolygonPathFinder'Class is
   begin
      return PolygonPathFinder'Class (Runtime.Construct_Object ("PolygonPathFinder", PolygonPathFinder'Tag));
   end Create;

   Setup_Bind : Runtime.Method_Cache;

   procedure Setup
     (Self        : Godot.PolygonPathFinder.PolygonPathFinder;
      Points      : Godot.PackedVector2Array;
      Connections : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Setup_Bind, "PolygonPathFinder", "setup", 3251786936, Runtime.Not_Null (Godot.Handle (Self)),
         [Points.Value.Native'Address, Connections.Value.Native'Address], System.Null_Address);
   end Setup;

   Find_Path_Bind : Runtime.Method_Cache;

   function Find_Path
     (Self : Godot.PolygonPathFinder.PolygonPathFinder;
      From : Godot.Vector2;
      To   : Godot.Vector2) return Godot.PackedVector2Array is
      From_Argument : aliased constant Godot.Vector2 := From;
      To_Argument : aliased constant Godot.Vector2 := To;
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Find_Path_Bind, "PolygonPathFinder", "find_path", 1562168077,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Argument'Address, To_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Find_Path;

   Get_Intersections_Bind : Runtime.Method_Cache;

   function Get_Intersections
     (Self : Godot.PolygonPathFinder.PolygonPathFinder;
      From : Godot.Vector2;
      To   : Godot.Vector2) return Godot.PackedVector2Array is
      From_Argument : aliased constant Godot.Vector2 := From;
      To_Argument : aliased constant Godot.Vector2 := To;
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Intersections_Bind, "PolygonPathFinder", "get_intersections", 3932192302,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Argument'Address, To_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Intersections;

   Get_Closest_Point_Bind : Runtime.Method_Cache;

   function Get_Closest_Point
     (Self  : Godot.PolygonPathFinder.PolygonPathFinder;
      Point : Godot.Vector2) return Godot.Vector2 is
      Point_Argument : aliased constant Godot.Vector2 := Point;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Closest_Point_Bind, "PolygonPathFinder", "get_closest_point", 2656412154,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address], Result'Address);
      return Result;
   end Get_Closest_Point;

   Is_Point_Inside_Bind : Runtime.Method_Cache;

   function Is_Point_Inside (Self : Godot.PolygonPathFinder.PolygonPathFinder; Point : Godot.Vector2) return Boolean is
      Point_Argument : aliased constant Godot.Vector2 := Point;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Point_Inside_Bind, "PolygonPathFinder", "is_point_inside", 556197845,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Point_Inside;

   Set_Point_Penalty_Bind : Runtime.Method_Cache;

   procedure Set_Point_Penalty
     (Self    : Godot.PolygonPathFinder.PolygonPathFinder;
      Idx     : Integer;
      Penalty : Float) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Penalty_Argument : aliased constant Long_Float := Long_Float (Penalty);
   begin
      Runtime.Call (Set_Point_Penalty_Bind, "PolygonPathFinder", "set_point_penalty", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Penalty_Argument'Address], System.Null_Address);
   end Set_Point_Penalty;

   Get_Point_Penalty_Bind : Runtime.Method_Cache;

   function Get_Point_Penalty (Self : Godot.PolygonPathFinder.PolygonPathFinder; Idx : Integer) return Float is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Point_Penalty_Bind, "PolygonPathFinder", "get_point_penalty", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Point_Penalty;

   Get_Bounds_Bind : Runtime.Method_Cache;

   function Get_Bounds (Self : Godot.PolygonPathFinder.PolygonPathFinder) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Bounds_Bind, "PolygonPathFinder", "get_bounds", 1639390495,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Bounds;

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
      Runtime.Register_Class ("PolygonPathFinder", Godot.PolygonPathFinder.PolygonPathFinder'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.PolygonPathFinder;
