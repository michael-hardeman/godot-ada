--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRAction;
with Godot.OpenXRActionBindingModifier;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.OpenXRIPBinding is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRIPBinding.OpenXRIPBinding do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRIPBinding'Class is
   begin
      return OpenXRIPBinding'Class (Runtime.Construct_Object ("OpenXRIPBinding", OpenXRIPBinding'Tag));
   end Create;

   Set_Action_Bind : Runtime.Method_Cache;

   procedure Set_Action
     (Self   : Godot.OpenXRIPBinding.OpenXRIPBinding;
      Action : Godot.OpenXRAction.OpenXRAction'Class) is
      Action_Argument : aliased constant System.Address := Godot.Handle (Action);
   begin
      Runtime.Call (Set_Action_Bind, "OpenXRIPBinding", "set_action", 349361333,
         Runtime.Not_Null (Godot.Handle (Self)), [Action_Argument'Address], System.Null_Address);
   end Set_Action;

   Get_Action_Bind : Runtime.Method_Cache;

   function Get_Action (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Godot.OpenXRAction.OpenXRAction'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Action_Bind, "OpenXRIPBinding", "get_action", 4072409085,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRAction.OpenXRAction'Class (Runtime.Wrap (Result, Godot.OpenXRAction.OpenXRAction'Tag,
         Owned => True));
   end Get_Action;

   Set_Binding_Path_Bind : Runtime.Method_Cache;

   procedure Set_Binding_Path (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Binding_Path : Godot.GString) is
   begin
      Runtime.Call (Set_Binding_Path_Bind, "OpenXRIPBinding", "set_binding_path", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Binding_Path.Value.Native'Address], System.Null_Address);
   end Set_Binding_Path;

   Get_Binding_Path_Bind : Runtime.Method_Cache;

   function Get_Binding_Path (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Binding_Path_Bind, "OpenXRIPBinding", "get_binding_path", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Binding_Path;

   Get_Binding_Modifier_Count_Bind : Runtime.Method_Cache;

   function Get_Binding_Modifier_Count (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Binding_Modifier_Count_Bind, "OpenXRIPBinding", "get_binding_modifier_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Binding_Modifier_Count;

   Get_Binding_Modifier_Bind : Runtime.Method_Cache;

   function Get_Binding_Modifier
     (Self  : Godot.OpenXRIPBinding.OpenXRIPBinding;
      Index : Integer) return Godot.OpenXRActionBindingModifier.OpenXRActionBindingModifier'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Binding_Modifier_Bind, "OpenXRIPBinding", "get_binding_modifier", 3538296211,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.OpenXRActionBindingModifier.OpenXRActionBindingModifier'Class (Runtime.Wrap (Result,
         Godot.OpenXRActionBindingModifier.OpenXRActionBindingModifier'Tag, Owned => True));
   end Get_Binding_Modifier;

   Set_Binding_Modifiers_Bind : Runtime.Method_Cache;

   procedure Set_Binding_Modifiers (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Binding_Modifiers : Godot.GArray) is
   begin
      Runtime.Call (Set_Binding_Modifiers_Bind, "OpenXRIPBinding", "set_binding_modifiers", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Binding_Modifiers.Value.Native'Address], System.Null_Address);
   end Set_Binding_Modifiers;

   Get_Binding_Modifiers_Bind : Runtime.Method_Cache;

   function Get_Binding_Modifiers (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Binding_Modifiers_Bind, "OpenXRIPBinding", "get_binding_modifiers", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Binding_Modifiers;

   Set_Paths_Bind : Runtime.Method_Cache;

   procedure Set_Paths (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Paths : Godot.PackedStringArray) is
   begin
      Runtime.Call (Set_Paths_Bind, "OpenXRIPBinding", "set_paths", 4015028928,
         Runtime.Not_Null (Godot.Handle (Self)), [Paths.Value.Native'Address], System.Null_Address);
   end Set_Paths;

   Get_Paths_Bind : Runtime.Method_Cache;

   function Get_Paths (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Paths_Bind, "OpenXRIPBinding", "get_paths", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Paths;

   Get_Path_Count_Bind : Runtime.Method_Cache;

   function Get_Path_Count (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Path_Count_Bind, "OpenXRIPBinding", "get_path_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Path_Count;

   Has_Path_Bind : Runtime.Method_Cache;

   function Has_Path (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Path_Bind, "OpenXRIPBinding", "has_path", 3927539163, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Path;

   Add_Path_Bind : Runtime.Method_Cache;

   procedure Add_Path (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Path : Godot.GString) is
   begin
      Runtime.Call (Add_Path_Bind, "OpenXRIPBinding", "add_path", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], System.Null_Address);
   end Add_Path;

   Remove_Path_Bind : Runtime.Method_Cache;

   procedure Remove_Path (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Path : Godot.GString) is
   begin
      Runtime.Call (Remove_Path_Bind, "OpenXRIPBinding", "remove_path", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], System.Null_Address);
   end Remove_Path;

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
      Runtime.Register_Class ("OpenXRIPBinding", Godot.OpenXRIPBinding.OpenXRIPBinding'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRIPBinding;
