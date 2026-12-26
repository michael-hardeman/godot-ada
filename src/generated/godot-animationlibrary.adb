--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Animation;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.AnimationLibrary is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AnimationLibrary.AnimationLibrary do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AnimationLibrary'Class is
   begin
      return AnimationLibrary'Class (Runtime.Construct_Object ("AnimationLibrary", AnimationLibrary'Tag,
        Counted => True));
   end Create;

   Add_Animation_Bind : Runtime.Method_Cache;

   function Add_Animation
     (Self            : Godot.AnimationLibrary.AnimationLibrary;
      Name            : Godot.StringName;
      Animation_Value : Godot.Animation.Animation'Class) return Godot.Global_Scope.Error is
      Animation_Value_Argument : aliased constant System.Address := Godot.Handle (Animation_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Animation_Bind, "AnimationLibrary", "add_animation", 1811855551, Godot.Handle (Self),
         [Name.Value.Native'Address, Animation_Value_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Add_Animation;

   Remove_Animation_Bind : Runtime.Method_Cache;

   procedure Remove_Animation (Self : Godot.AnimationLibrary.AnimationLibrary; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Animation_Bind, "AnimationLibrary", "remove_animation", 3304788590, Godot.Handle (Self),
         [Name.Value.Native'Address], System.Null_Address);
   end Remove_Animation;

   Rename_Animation_Bind : Runtime.Method_Cache;

   procedure Rename_Animation
     (Self    : Godot.AnimationLibrary.AnimationLibrary;
      Name    : Godot.StringName;
      Newname : Godot.StringName) is
   begin
      Runtime.Call (Rename_Animation_Bind, "AnimationLibrary", "rename_animation", 3740211285, Godot.Handle (Self),
         [Name.Value.Native'Address, Newname.Value.Native'Address], System.Null_Address);
   end Rename_Animation;

   Has_Animation_Bind : Runtime.Method_Cache;

   function Has_Animation (Self : Godot.AnimationLibrary.AnimationLibrary; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Animation_Bind, "AnimationLibrary", "has_animation", 2619796661, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Animation;

   Get_Animation_Bind : Runtime.Method_Cache;

   function Get_Animation
     (Self : Godot.AnimationLibrary.AnimationLibrary;
      Name : Godot.StringName) return Godot.Animation.Animation'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Animation_Bind, "AnimationLibrary", "get_animation", 2933122410, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Godot.Animation.Animation'Class (Runtime.Wrap (Result, Godot.Animation.Animation'Tag, Counted => True,
         Owned => True));
   end Get_Animation;

   Get_Animation_List_Bind : Runtime.Method_Cache;

   function Get_Animation_List (Self : Godot.AnimationLibrary.AnimationLibrary) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Animation_List_Bind, "AnimationLibrary", "get_animation_list", 3995934104,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Animation_List;

   Get_Animation_List_Size_Bind : Runtime.Method_Cache;

   function Get_Animation_List_Size (Self : Godot.AnimationLibrary.AnimationLibrary) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Animation_List_Size_Bind, "AnimationLibrary", "get_animation_list_size", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Animation_List_Size;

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
         Class := Registry.New_Class (Name, "AnimationLibrary", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("AnimationLibrary", Godot.AnimationLibrary.AnimationLibrary'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.AnimationLibrary;
