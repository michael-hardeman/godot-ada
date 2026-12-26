--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Camera3D;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.GLTFCamera is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFCamera.GLTFCamera do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFCamera'Class is
   begin
      return GLTFCamera'Class (Runtime.Construct_Object ("GLTFCamera", GLTFCamera'Tag));
   end Create;

   From_Node_Bind : Runtime.Method_Cache;

   function From_Node (Camera_Node : Godot.Camera3D.Camera3D'Class) return Godot.GLTFCamera.GLTFCamera'Class is
      Camera_Node_Argument : aliased constant System.Address := Godot.Handle (Camera_Node);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Node_Bind, "GLTFCamera", "from_node", 237784, System.Null_Address,
         [Camera_Node_Argument'Address], Result'Address);
      return Godot.GLTFCamera.GLTFCamera'Class (Runtime.Wrap (Result, Godot.GLTFCamera.GLTFCamera'Tag, Owned => True));
   end From_Node;

   To_Node_Bind : Runtime.Method_Cache;

   function To_Node (Self : Godot.GLTFCamera.GLTFCamera) return Godot.Camera3D.Camera3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (To_Node_Bind, "GLTFCamera", "to_node", 2285090890, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Camera3D.Camera3D'Class (Runtime.Wrap (Result, Godot.Camera3D.Camera3D'Tag, Owned => False));
   end To_Node;

   From_Dictionary_Bind : Runtime.Method_Cache;

   function From_Dictionary (Dictionary_Value : Godot.Dictionary) return Godot.GLTFCamera.GLTFCamera'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Dictionary_Bind, "GLTFCamera", "from_dictionary", 2495512509, System.Null_Address,
         [Dictionary_Value.Value.Native'Address], Result'Address);
      return Godot.GLTFCamera.GLTFCamera'Class (Runtime.Wrap (Result, Godot.GLTFCamera.GLTFCamera'Tag, Owned => True));
   end From_Dictionary;

   To_Dictionary_Bind : Runtime.Method_Cache;

   function To_Dictionary (Self : Godot.GLTFCamera.GLTFCamera) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (To_Dictionary_Bind, "GLTFCamera", "to_dictionary", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Dictionary;

   Get_Perspective_Bind : Runtime.Method_Cache;

   function Get_Perspective (Self : Godot.GLTFCamera.GLTFCamera) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Perspective_Bind, "GLTFCamera", "get_perspective", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Perspective;

   Set_Perspective_Bind : Runtime.Method_Cache;

   procedure Set_Perspective (Self : Godot.GLTFCamera.GLTFCamera; Perspective : Boolean) is
      Perspective_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Perspective);
   begin
      Runtime.Call (Set_Perspective_Bind, "GLTFCamera", "set_perspective", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Perspective_Argument'Address], System.Null_Address);
   end Set_Perspective;

   Get_Fov_Bind : Runtime.Method_Cache;

   function Get_Fov (Self : Godot.GLTFCamera.GLTFCamera) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fov_Bind, "GLTFCamera", "get_fov", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fov;

   Set_Fov_Bind : Runtime.Method_Cache;

   procedure Set_Fov (Self : Godot.GLTFCamera.GLTFCamera; Fov : Float) is
      Fov_Argument : aliased constant Long_Float := Long_Float (Fov);
   begin
      Runtime.Call (Set_Fov_Bind, "GLTFCamera", "set_fov", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Fov_Argument'Address], System.Null_Address);
   end Set_Fov;

   Get_Size_Mag_Bind : Runtime.Method_Cache;

   function Get_Size_Mag (Self : Godot.GLTFCamera.GLTFCamera) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Size_Mag_Bind, "GLTFCamera", "get_size_mag", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Size_Mag;

   Set_Size_Mag_Bind : Runtime.Method_Cache;

   procedure Set_Size_Mag (Self : Godot.GLTFCamera.GLTFCamera; Size_Mag : Float) is
      Size_Mag_Argument : aliased constant Long_Float := Long_Float (Size_Mag);
   begin
      Runtime.Call (Set_Size_Mag_Bind, "GLTFCamera", "set_size_mag", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Mag_Argument'Address], System.Null_Address);
   end Set_Size_Mag;

   Get_Depth_Far_Bind : Runtime.Method_Cache;

   function Get_Depth_Far (Self : Godot.GLTFCamera.GLTFCamera) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Depth_Far_Bind, "GLTFCamera", "get_depth_far", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Depth_Far;

   Set_Depth_Far_Bind : Runtime.Method_Cache;

   procedure Set_Depth_Far (Self : Godot.GLTFCamera.GLTFCamera; Zdepth_Far : Float) is
      Zdepth_Far_Argument : aliased constant Long_Float := Long_Float (Zdepth_Far);
   begin
      Runtime.Call (Set_Depth_Far_Bind, "GLTFCamera", "set_depth_far", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Zdepth_Far_Argument'Address], System.Null_Address);
   end Set_Depth_Far;

   Get_Depth_Near_Bind : Runtime.Method_Cache;

   function Get_Depth_Near (Self : Godot.GLTFCamera.GLTFCamera) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Depth_Near_Bind, "GLTFCamera", "get_depth_near", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Depth_Near;

   Set_Depth_Near_Bind : Runtime.Method_Cache;

   procedure Set_Depth_Near (Self : Godot.GLTFCamera.GLTFCamera; Zdepth_Near : Float) is
      Zdepth_Near_Argument : aliased constant Long_Float := Long_Float (Zdepth_Near);
   begin
      Runtime.Call (Set_Depth_Near_Bind, "GLTFCamera", "set_depth_near", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Zdepth_Near_Argument'Address], System.Null_Address);
   end Set_Depth_Near;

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
      Runtime.Register_Class ("GLTFCamera", Godot.GLTFCamera.GLTFCamera'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.GLTFCamera;
