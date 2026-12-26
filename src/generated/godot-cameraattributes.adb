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

package body Godot.CameraAttributes is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CameraAttributes.CameraAttributes do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CameraAttributes'Class is
   begin
      return CameraAttributes'Class (Runtime.Construct_Object ("CameraAttributes", CameraAttributes'Tag,
        Counted => True));
   end Create;

   Set_Exposure_Multiplier_Bind : Runtime.Method_Cache;

   procedure Set_Exposure_Multiplier (Self : Godot.CameraAttributes.CameraAttributes; Multiplier : Float) is
      Multiplier_Argument : aliased constant Long_Float := Long_Float (Multiplier);
   begin
      Runtime.Call (Set_Exposure_Multiplier_Bind, "CameraAttributes", "set_exposure_multiplier", 373806689,
         Godot.Handle (Self), [Multiplier_Argument'Address], System.Null_Address);
   end Set_Exposure_Multiplier;

   Get_Exposure_Multiplier_Bind : Runtime.Method_Cache;

   function Get_Exposure_Multiplier (Self : Godot.CameraAttributes.CameraAttributes) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Exposure_Multiplier_Bind, "CameraAttributes", "get_exposure_multiplier", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Exposure_Multiplier;

   Set_Exposure_Sensitivity_Bind : Runtime.Method_Cache;

   procedure Set_Exposure_Sensitivity (Self : Godot.CameraAttributes.CameraAttributes; Sensitivity : Float) is
      Sensitivity_Argument : aliased constant Long_Float := Long_Float (Sensitivity);
   begin
      Runtime.Call (Set_Exposure_Sensitivity_Bind, "CameraAttributes", "set_exposure_sensitivity", 373806689,
         Godot.Handle (Self), [Sensitivity_Argument'Address], System.Null_Address);
   end Set_Exposure_Sensitivity;

   Get_Exposure_Sensitivity_Bind : Runtime.Method_Cache;

   function Get_Exposure_Sensitivity (Self : Godot.CameraAttributes.CameraAttributes) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Exposure_Sensitivity_Bind, "CameraAttributes", "get_exposure_sensitivity", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Exposure_Sensitivity;

   Set_Auto_Exposure_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Exposure_Enabled (Self : Godot.CameraAttributes.CameraAttributes; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Auto_Exposure_Enabled_Bind, "CameraAttributes", "set_auto_exposure_enabled", 2586408642,
         Godot.Handle (Self), [Enabled_Argument'Address], System.Null_Address);
   end Set_Auto_Exposure_Enabled;

   Is_Auto_Exposure_Enabled_Bind : Runtime.Method_Cache;

   function Is_Auto_Exposure_Enabled (Self : Godot.CameraAttributes.CameraAttributes) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Auto_Exposure_Enabled_Bind, "CameraAttributes", "is_auto_exposure_enabled", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Auto_Exposure_Enabled;

   Set_Auto_Exposure_Speed_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Exposure_Speed (Self : Godot.CameraAttributes.CameraAttributes; Exposure_Speed : Float) is
      Exposure_Speed_Argument : aliased constant Long_Float := Long_Float (Exposure_Speed);
   begin
      Runtime.Call (Set_Auto_Exposure_Speed_Bind, "CameraAttributes", "set_auto_exposure_speed", 373806689,
         Godot.Handle (Self), [Exposure_Speed_Argument'Address], System.Null_Address);
   end Set_Auto_Exposure_Speed;

   Get_Auto_Exposure_Speed_Bind : Runtime.Method_Cache;

   function Get_Auto_Exposure_Speed (Self : Godot.CameraAttributes.CameraAttributes) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Auto_Exposure_Speed_Bind, "CameraAttributes", "get_auto_exposure_speed", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Auto_Exposure_Speed;

   Set_Auto_Exposure_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Exposure_Scale (Self : Godot.CameraAttributes.CameraAttributes; Exposure_Grey : Float) is
      Exposure_Grey_Argument : aliased constant Long_Float := Long_Float (Exposure_Grey);
   begin
      Runtime.Call (Set_Auto_Exposure_Scale_Bind, "CameraAttributes", "set_auto_exposure_scale", 373806689,
         Godot.Handle (Self), [Exposure_Grey_Argument'Address], System.Null_Address);
   end Set_Auto_Exposure_Scale;

   Get_Auto_Exposure_Scale_Bind : Runtime.Method_Cache;

   function Get_Auto_Exposure_Scale (Self : Godot.CameraAttributes.CameraAttributes) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Auto_Exposure_Scale_Bind, "CameraAttributes", "get_auto_exposure_scale", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Auto_Exposure_Scale;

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
         Class := Registry.New_Class (Name, "CameraAttributes", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("CameraAttributes", Godot.CameraAttributes.CameraAttributes'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.CameraAttributes;
