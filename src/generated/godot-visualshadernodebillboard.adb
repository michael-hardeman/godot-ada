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

package body Godot.VisualShaderNodeBillboard is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderNodeBillboard.VisualShaderNodeBillboard do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return VisualShaderNodeBillboard'Class is
   begin
      return VisualShaderNodeBillboard'Class (Runtime.Construct_Object ("VisualShaderNodeBillboard",
        VisualShaderNodeBillboard'Tag, Counted => True));
   end Create;

   Set_Billboard_Type_Bind : Runtime.Method_Cache;

   procedure Set_Billboard_Type
     (Self           : Godot.VisualShaderNodeBillboard.VisualShaderNodeBillboard;
      Billboard_Type : Godot.VisualShaderNodeBillboard.BillboardType) is
      Billboard_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeBillboard.BillboardType'Enum_Rep (Billboard_Type);
   begin
      Runtime.Call (Set_Billboard_Type_Bind, "VisualShaderNodeBillboard", "set_billboard_type", 1227463289,
         Godot.Handle (Self), [Billboard_Type_Argument'Address], System.Null_Address);
   end Set_Billboard_Type;

   Get_Billboard_Type_Bind : Runtime.Method_Cache;

   function Get_Billboard_Type
     (Self : Godot.VisualShaderNodeBillboard.VisualShaderNodeBillboard)
     return Godot.VisualShaderNodeBillboard.BillboardType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Billboard_Type_Bind, "VisualShaderNodeBillboard", "get_billboard_type", 3724188517,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeBillboard.BillboardType'Enum_Val (Result);
   end Get_Billboard_Type;

   Set_Keep_Scale_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Keep_Scale_Enabled
     (Self    : Godot.VisualShaderNodeBillboard.VisualShaderNodeBillboard;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Keep_Scale_Enabled_Bind, "VisualShaderNodeBillboard", "set_keep_scale_enabled", 2586408642,
         Godot.Handle (Self), [Enabled_Argument'Address], System.Null_Address);
   end Set_Keep_Scale_Enabled;

   Is_Keep_Scale_Enabled_Bind : Runtime.Method_Cache;

   function Is_Keep_Scale_Enabled (Self : Godot.VisualShaderNodeBillboard.VisualShaderNodeBillboard) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Keep_Scale_Enabled_Bind, "VisualShaderNodeBillboard", "is_keep_scale_enabled", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Keep_Scale_Enabled;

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
         Class := Registry.New_Class (Name, "VisualShaderNodeBillboard", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("VisualShaderNodeBillboard",
        Godot.VisualShaderNodeBillboard.VisualShaderNodeBillboard'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.VisualShaderNodeBillboard;
