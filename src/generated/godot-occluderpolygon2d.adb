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

package body Godot.OccluderPolygon2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OccluderPolygon2D.OccluderPolygon2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OccluderPolygon2D'Class is
   begin
      return OccluderPolygon2D'Class (Runtime.Construct_Object ("OccluderPolygon2D", OccluderPolygon2D'Tag,
        Counted => True));
   end Create;

   Set_Closed_Bind : Runtime.Method_Cache;

   procedure Set_Closed (Self : Godot.OccluderPolygon2D.OccluderPolygon2D; Closed : Boolean) is
      Closed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Closed);
   begin
      Runtime.Call (Set_Closed_Bind, "OccluderPolygon2D", "set_closed", 2586408642, Godot.Handle (Self),
         [Closed_Argument'Address], System.Null_Address);
   end Set_Closed;

   Is_Closed_Bind : Runtime.Method_Cache;

   function Is_Closed (Self : Godot.OccluderPolygon2D.OccluderPolygon2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Closed_Bind, "OccluderPolygon2D", "is_closed", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Closed;

   Set_Cull_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Cull_Mode
     (Self      : Godot.OccluderPolygon2D.OccluderPolygon2D;
      Cull_Mode : Godot.OccluderPolygon2D.CullMode) is
      Cull_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OccluderPolygon2D.CullMode'Enum_Rep (Cull_Mode);
   begin
      Runtime.Call (Set_Cull_Mode_Bind, "OccluderPolygon2D", "set_cull_mode", 3500863002, Godot.Handle (Self),
         [Cull_Mode_Argument'Address], System.Null_Address);
   end Set_Cull_Mode;

   Get_Cull_Mode_Bind : Runtime.Method_Cache;

   function Get_Cull_Mode (Self : Godot.OccluderPolygon2D.OccluderPolygon2D) return Godot.OccluderPolygon2D.CullMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Cull_Mode_Bind, "OccluderPolygon2D", "get_cull_mode", 33931036, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OccluderPolygon2D.CullMode'Enum_Val (Result);
   end Get_Cull_Mode;

   Set_Polygon_Bind : Runtime.Method_Cache;

   procedure Set_Polygon (Self : Godot.OccluderPolygon2D.OccluderPolygon2D; Polygon : Godot.PackedVector2Array) is
   begin
      Runtime.Call (Set_Polygon_Bind, "OccluderPolygon2D", "set_polygon", 1509147220, Godot.Handle (Self),
         [Polygon.Value.Native'Address], System.Null_Address);
   end Set_Polygon;

   Get_Polygon_Bind : Runtime.Method_Cache;

   function Get_Polygon (Self : Godot.OccluderPolygon2D.OccluderPolygon2D) return Godot.PackedVector2Array is
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Polygon_Bind, "OccluderPolygon2D", "get_polygon", 2961356807, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Polygon;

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
         Class := Registry.New_Class (Name, "OccluderPolygon2D", New_Instance'Unrestricted_Access,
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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OccluderPolygon2D", Godot.OccluderPolygon2D.OccluderPolygon2D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.OccluderPolygon2D;
