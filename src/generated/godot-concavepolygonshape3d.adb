--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.ConcavePolygonShape3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ConcavePolygonShape3D.ConcavePolygonShape3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ConcavePolygonShape3D'Class is
   begin
      return ConcavePolygonShape3D'Class (Runtime.Construct_Object ("ConcavePolygonShape3D",
        ConcavePolygonShape3D'Tag));
   end Create;

   Set_Faces_Bind : Runtime.Method_Cache;

   procedure Set_Faces (Self : Godot.ConcavePolygonShape3D.ConcavePolygonShape3D; Faces : Godot.PackedVector3Array) is
   begin
      Runtime.Call (Set_Faces_Bind, "ConcavePolygonShape3D", "set_faces", 334873810,
         Runtime.Not_Null (Godot.Handle (Self)), [Faces.Value.Native'Address], System.Null_Address);
   end Set_Faces;

   Get_Faces_Bind : Runtime.Method_Cache;

   function Get_Faces (Self : Godot.ConcavePolygonShape3D.ConcavePolygonShape3D) return Godot.PackedVector3Array is
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Get_Faces_Bind, "ConcavePolygonShape3D", "get_faces", 497664490,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Faces;

   Set_Backface_Collision_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Backface_Collision_Enabled
     (Self    : Godot.ConcavePolygonShape3D.ConcavePolygonShape3D;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Backface_Collision_Enabled_Bind, "ConcavePolygonShape3D", "set_backface_collision_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Backface_Collision_Enabled;

   Is_Backface_Collision_Enabled_Bind : Runtime.Method_Cache;

   function Is_Backface_Collision_Enabled (Self : Godot.ConcavePolygonShape3D.ConcavePolygonShape3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Backface_Collision_Enabled_Bind, "ConcavePolygonShape3D", "is_backface_collision_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Backface_Collision_Enabled;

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
      Runtime.Register_Class ("ConcavePolygonShape3D", Godot.ConcavePolygonShape3D.ConcavePolygonShape3D'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.ConcavePolygonShape3D;
