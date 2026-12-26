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

package body Godot.OpenXRAction is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRAction.OpenXRAction do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRAction'Class is
   begin
      return OpenXRAction'Class (Runtime.Construct_Object ("OpenXRAction", OpenXRAction'Tag, Counted => True));
   end Create;

   Set_Localized_Name_Bind : Runtime.Method_Cache;

   procedure Set_Localized_Name (Self : Godot.OpenXRAction.OpenXRAction; Localized_Name : Godot.GString) is
   begin
      Runtime.Call (Set_Localized_Name_Bind, "OpenXRAction", "set_localized_name", 83702148, Godot.Handle (Self),
         [Localized_Name.Value.Native'Address], System.Null_Address);
   end Set_Localized_Name;

   Get_Localized_Name_Bind : Runtime.Method_Cache;

   function Get_Localized_Name (Self : Godot.OpenXRAction.OpenXRAction) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Localized_Name_Bind, "OpenXRAction", "get_localized_name", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Localized_Name;

   Set_Action_Type_Bind : Runtime.Method_Cache;

   procedure Set_Action_Type (Self : Godot.OpenXRAction.OpenXRAction; Action_Type : Godot.OpenXRAction.ActionType) is
      Action_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OpenXRAction.ActionType'Enum_Rep (Action_Type);
   begin
      Runtime.Call (Set_Action_Type_Bind, "OpenXRAction", "set_action_type", 1675238366, Godot.Handle (Self),
         [Action_Type_Argument'Address], System.Null_Address);
   end Set_Action_Type;

   Get_Action_Type_Bind : Runtime.Method_Cache;

   function Get_Action_Type (Self : Godot.OpenXRAction.OpenXRAction) return Godot.OpenXRAction.ActionType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Action_Type_Bind, "OpenXRAction", "get_action_type", 3536542431, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRAction.ActionType'Enum_Val (Result);
   end Get_Action_Type;

   Set_Toplevel_Paths_Bind : Runtime.Method_Cache;

   procedure Set_Toplevel_Paths (Self : Godot.OpenXRAction.OpenXRAction; Toplevel_Paths : Godot.PackedStringArray) is
   begin
      Runtime.Call (Set_Toplevel_Paths_Bind, "OpenXRAction", "set_toplevel_paths", 4015028928, Godot.Handle (Self),
         [Toplevel_Paths.Value.Native'Address], System.Null_Address);
   end Set_Toplevel_Paths;

   Get_Toplevel_Paths_Bind : Runtime.Method_Cache;

   function Get_Toplevel_Paths (Self : Godot.OpenXRAction.OpenXRAction) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Toplevel_Paths_Bind, "OpenXRAction", "get_toplevel_paths", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Toplevel_Paths;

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
         Class := Registry.New_Class (Name, "OpenXRAction", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("OpenXRAction", Godot.OpenXRAction.OpenXRAction'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.OpenXRAction;
