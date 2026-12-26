--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.CameraAttributesPractical is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CameraAttributesPractical.CameraAttributesPractical do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CameraAttributesPractical'Class is
   begin
      return CameraAttributesPractical'Class (Runtime.Construct_Object ("CameraAttributesPractical",
        CameraAttributesPractical'Tag));
   end Create;

   Set_Dof_Blur_Far_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Dof_Blur_Far_Enabled
     (Self    : Godot.CameraAttributesPractical.CameraAttributesPractical;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Dof_Blur_Far_Enabled_Bind, "CameraAttributesPractical", "set_dof_blur_far_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Dof_Blur_Far_Enabled;

   Is_Dof_Blur_Far_Enabled_Bind : Runtime.Method_Cache;

   function Is_Dof_Blur_Far_Enabled (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Dof_Blur_Far_Enabled_Bind, "CameraAttributesPractical", "is_dof_blur_far_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Dof_Blur_Far_Enabled;

   Set_Dof_Blur_Far_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Dof_Blur_Far_Distance
     (Self     : Godot.CameraAttributesPractical.CameraAttributesPractical;
      Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Dof_Blur_Far_Distance_Bind, "CameraAttributesPractical", "set_dof_blur_far_distance",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Distance_Argument'Address], System.Null_Address);
   end Set_Dof_Blur_Far_Distance;

   Get_Dof_Blur_Far_Distance_Bind : Runtime.Method_Cache;

   function Get_Dof_Blur_Far_Distance (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Dof_Blur_Far_Distance_Bind, "CameraAttributesPractical", "get_dof_blur_far_distance",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Dof_Blur_Far_Distance;

   Set_Dof_Blur_Far_Transition_Bind : Runtime.Method_Cache;

   procedure Set_Dof_Blur_Far_Transition
     (Self     : Godot.CameraAttributesPractical.CameraAttributesPractical;
      Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Dof_Blur_Far_Transition_Bind, "CameraAttributesPractical", "set_dof_blur_far_transition",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Distance_Argument'Address], System.Null_Address);
   end Set_Dof_Blur_Far_Transition;

   Get_Dof_Blur_Far_Transition_Bind : Runtime.Method_Cache;

   function Get_Dof_Blur_Far_Transition
     (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Dof_Blur_Far_Transition_Bind, "CameraAttributesPractical", "get_dof_blur_far_transition",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Dof_Blur_Far_Transition;

   Set_Dof_Blur_Near_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Dof_Blur_Near_Enabled
     (Self    : Godot.CameraAttributesPractical.CameraAttributesPractical;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Dof_Blur_Near_Enabled_Bind, "CameraAttributesPractical", "set_dof_blur_near_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Dof_Blur_Near_Enabled;

   Is_Dof_Blur_Near_Enabled_Bind : Runtime.Method_Cache;

   function Is_Dof_Blur_Near_Enabled
     (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Dof_Blur_Near_Enabled_Bind, "CameraAttributesPractical", "is_dof_blur_near_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Dof_Blur_Near_Enabled;

   Set_Dof_Blur_Near_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Dof_Blur_Near_Distance
     (Self     : Godot.CameraAttributesPractical.CameraAttributesPractical;
      Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Dof_Blur_Near_Distance_Bind, "CameraAttributesPractical", "set_dof_blur_near_distance",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Distance_Argument'Address], System.Null_Address);
   end Set_Dof_Blur_Near_Distance;

   Get_Dof_Blur_Near_Distance_Bind : Runtime.Method_Cache;

   function Get_Dof_Blur_Near_Distance
     (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Dof_Blur_Near_Distance_Bind, "CameraAttributesPractical", "get_dof_blur_near_distance",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Dof_Blur_Near_Distance;

   Set_Dof_Blur_Near_Transition_Bind : Runtime.Method_Cache;

   procedure Set_Dof_Blur_Near_Transition
     (Self     : Godot.CameraAttributesPractical.CameraAttributesPractical;
      Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Dof_Blur_Near_Transition_Bind, "CameraAttributesPractical", "set_dof_blur_near_transition",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Distance_Argument'Address], System.Null_Address);
   end Set_Dof_Blur_Near_Transition;

   Get_Dof_Blur_Near_Transition_Bind : Runtime.Method_Cache;

   function Get_Dof_Blur_Near_Transition
     (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Dof_Blur_Near_Transition_Bind, "CameraAttributesPractical", "get_dof_blur_near_transition",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Dof_Blur_Near_Transition;

   Set_Dof_Blur_Amount_Bind : Runtime.Method_Cache;

   procedure Set_Dof_Blur_Amount (Self : Godot.CameraAttributesPractical.CameraAttributesPractical; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Dof_Blur_Amount_Bind, "CameraAttributesPractical", "set_dof_blur_amount", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Dof_Blur_Amount;

   Get_Dof_Blur_Amount_Bind : Runtime.Method_Cache;

   function Get_Dof_Blur_Amount (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Dof_Blur_Amount_Bind, "CameraAttributesPractical", "get_dof_blur_amount", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Dof_Blur_Amount;

   Set_Auto_Exposure_Max_Sensitivity_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Exposure_Max_Sensitivity
     (Self            : Godot.CameraAttributesPractical.CameraAttributesPractical;
      Max_Sensitivity : Float) is
      Max_Sensitivity_Argument : aliased constant Long_Float := Long_Float (Max_Sensitivity);
   begin
      Runtime.Call (Set_Auto_Exposure_Max_Sensitivity_Bind, "CameraAttributesPractical",
         "set_auto_exposure_max_sensitivity", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Max_Sensitivity_Argument'Address], System.Null_Address);
   end Set_Auto_Exposure_Max_Sensitivity;

   Get_Auto_Exposure_Max_Sensitivity_Bind : Runtime.Method_Cache;

   function Get_Auto_Exposure_Max_Sensitivity
     (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Auto_Exposure_Max_Sensitivity_Bind, "CameraAttributesPractical",
         "get_auto_exposure_max_sensitivity", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Auto_Exposure_Max_Sensitivity;

   Set_Auto_Exposure_Min_Sensitivity_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Exposure_Min_Sensitivity
     (Self            : Godot.CameraAttributesPractical.CameraAttributesPractical;
      Min_Sensitivity : Float) is
      Min_Sensitivity_Argument : aliased constant Long_Float := Long_Float (Min_Sensitivity);
   begin
      Runtime.Call (Set_Auto_Exposure_Min_Sensitivity_Bind, "CameraAttributesPractical",
         "set_auto_exposure_min_sensitivity", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Min_Sensitivity_Argument'Address], System.Null_Address);
   end Set_Auto_Exposure_Min_Sensitivity;

   Get_Auto_Exposure_Min_Sensitivity_Bind : Runtime.Method_Cache;

   function Get_Auto_Exposure_Min_Sensitivity
     (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Auto_Exposure_Min_Sensitivity_Bind, "CameraAttributesPractical",
         "get_auto_exposure_min_sensitivity", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Auto_Exposure_Min_Sensitivity;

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
      Runtime.Register_Class ("CameraAttributesPractical",
        Godot.CameraAttributesPractical.CameraAttributesPractical'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.CameraAttributesPractical;
