--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.ArrayMesh;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.Shape3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Shape3D.Shape3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Custom_Solver_Bias_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Solver_Bias (Self : Godot.Shape3D.Shape3D; Bias : Float) is
      Bias_Argument : aliased constant Long_Float := Long_Float (Bias);
   begin
      Runtime.Call (Set_Custom_Solver_Bias_Bind, "Shape3D", "set_custom_solver_bias", 373806689, Godot.Handle (Self),
         [Bias_Argument'Address], System.Null_Address);
   end Set_Custom_Solver_Bias;

   Get_Custom_Solver_Bias_Bind : Runtime.Method_Cache;

   function Get_Custom_Solver_Bias (Self : Godot.Shape3D.Shape3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Custom_Solver_Bias_Bind, "Shape3D", "get_custom_solver_bias", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Custom_Solver_Bias;

   Set_Margin_Bind : Runtime.Method_Cache;

   procedure Set_Margin (Self : Godot.Shape3D.Shape3D; Margin : Float) is
      Margin_Argument : aliased constant Long_Float := Long_Float (Margin);
   begin
      Runtime.Call (Set_Margin_Bind, "Shape3D", "set_margin", 373806689, Godot.Handle (Self),
         [Margin_Argument'Address], System.Null_Address);
   end Set_Margin;

   Get_Margin_Bind : Runtime.Method_Cache;

   function Get_Margin (Self : Godot.Shape3D.Shape3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Margin_Bind, "Shape3D", "get_margin", 1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Float (Result);
   end Get_Margin;

   Get_Debug_Mesh_Bind : Runtime.Method_Cache;

   function Get_Debug_Mesh (Self : Godot.Shape3D.Shape3D) return Godot.ArrayMesh.ArrayMesh'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Debug_Mesh_Bind, "Shape3D", "get_debug_mesh", 1605880883, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ArrayMesh.ArrayMesh'Class (Runtime.Wrap (Result, Godot.ArrayMesh.ArrayMesh'Tag, Counted => True,
         Owned => True));
   end Get_Debug_Mesh;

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
         Class := Registry.New_Class (Name, "Shape3D", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("Shape3D", Godot.Shape3D.Shape3D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.Shape3D;
