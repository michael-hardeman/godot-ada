--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRIPBinding;
with Godot.OpenXRIPBindingModifier;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.OpenXRInteractionProfile is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRInteractionProfile'Class is
   begin
      return OpenXRInteractionProfile'Class (Runtime.Construct_Object ("OpenXRInteractionProfile",
        OpenXRInteractionProfile'Tag, Counted => True));
   end Create;

   Set_Interaction_Profile_Path_Bind : Runtime.Method_Cache;

   procedure Set_Interaction_Profile_Path
     (Self                     : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile;
      Interaction_Profile_Path : Godot.GString) is
   begin
      Runtime.Call (Set_Interaction_Profile_Path_Bind, "OpenXRInteractionProfile", "set_interaction_profile_path",
         83702148, Godot.Handle (Self), [Interaction_Profile_Path.Value.Native'Address], System.Null_Address);
   end Set_Interaction_Profile_Path;

   Get_Interaction_Profile_Path_Bind : Runtime.Method_Cache;

   function Get_Interaction_Profile_Path
     (Self : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Interaction_Profile_Path_Bind, "OpenXRInteractionProfile", "get_interaction_profile_path",
         201670096, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Interaction_Profile_Path;

   Get_Binding_Count_Bind : Runtime.Method_Cache;

   function Get_Binding_Count (Self : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Binding_Count_Bind, "OpenXRInteractionProfile", "get_binding_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Binding_Count;

   Get_Binding_Bind : Runtime.Method_Cache;

   function Get_Binding
     (Self  : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile;
      Index : Integer) return Godot.OpenXRIPBinding.OpenXRIPBinding'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Binding_Bind, "OpenXRInteractionProfile", "get_binding", 3934429652, Godot.Handle (Self),
         [Index_Argument'Address], Result'Address);
      return Godot.OpenXRIPBinding.OpenXRIPBinding'Class (Runtime.Wrap (Result,
         Godot.OpenXRIPBinding.OpenXRIPBinding'Tag, Counted => True, Owned => True));
   end Get_Binding;

   Set_Bindings_Bind : Runtime.Method_Cache;

   procedure Set_Bindings (Self : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile; Bindings : Godot.GArray) is
   begin
      Runtime.Call (Set_Bindings_Bind, "OpenXRInteractionProfile", "set_bindings", 381264803, Godot.Handle (Self),
         [Bindings.Value.Native'Address], System.Null_Address);
   end Set_Bindings;

   Get_Bindings_Bind : Runtime.Method_Cache;

   function Get_Bindings (Self : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Bindings_Bind, "OpenXRInteractionProfile", "get_bindings", 3995934104, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Bindings;

   Get_Binding_Modifier_Count_Bind : Runtime.Method_Cache;

   function Get_Binding_Modifier_Count
     (Self : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Binding_Modifier_Count_Bind, "OpenXRInteractionProfile", "get_binding_modifier_count",
         3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Binding_Modifier_Count;

   Get_Binding_Modifier_Bind : Runtime.Method_Cache;

   function Get_Binding_Modifier
     (Self  : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile;
      Index : Integer) return Godot.OpenXRIPBindingModifier.OpenXRIPBindingModifier'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Binding_Modifier_Bind, "OpenXRInteractionProfile", "get_binding_modifier", 2419896583,
         Godot.Handle (Self), [Index_Argument'Address], Result'Address);
      return Godot.OpenXRIPBindingModifier.OpenXRIPBindingModifier'Class (Runtime.Wrap (Result,
         Godot.OpenXRIPBindingModifier.OpenXRIPBindingModifier'Tag, Counted => True, Owned => True));
   end Get_Binding_Modifier;

   Set_Binding_Modifiers_Bind : Runtime.Method_Cache;

   procedure Set_Binding_Modifiers
     (Self              : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile;
      Binding_Modifiers : Godot.GArray) is
   begin
      Runtime.Call (Set_Binding_Modifiers_Bind, "OpenXRInteractionProfile", "set_binding_modifiers", 381264803,
         Godot.Handle (Self), [Binding_Modifiers.Value.Native'Address], System.Null_Address);
   end Set_Binding_Modifiers;

   Get_Binding_Modifiers_Bind : Runtime.Method_Cache;

   function Get_Binding_Modifiers
     (Self : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Binding_Modifiers_Bind, "OpenXRInteractionProfile", "get_binding_modifiers", 3995934104,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Binding_Modifiers;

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
         Class := Registry.New_Class (Name, "OpenXRInteractionProfile", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("OpenXRInteractionProfile", Godot.OpenXRInteractionProfile.OpenXRInteractionProfile'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.OpenXRInteractionProfile;
