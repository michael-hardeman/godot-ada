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
with Godot.Virtuals.Translation;

package body Godot.OptimizedTranslation is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OptimizedTranslation.OptimizedTranslation do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OptimizedTranslation'Class is
   begin
      return OptimizedTranslation'Class (Runtime.Construct_Object ("OptimizedTranslation", OptimizedTranslation'Tag,
        Counted => True));
   end Create;

   Generate_Bind : Runtime.Method_Cache;

   function Generate
     (Self : Godot.OptimizedTranslation.OptimizedTranslation;
      From : Godot.Translation.Translation'Class) return Boolean is
      From_Argument : aliased constant System.Address := Godot.Handle (From);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Generate_Bind, "OptimizedTranslation", "generate", 2141509306, Godot.Handle (Self),
         [From_Argument'Address], Result'Address);
      return Result /= 0;
   end Generate;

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
      Get_Plural_Message_Callback :
        access function
          (Self               : in out Extended;
           Src_Message        : Godot.StringName;
           Src_Plural_Message : Godot.StringName;
           N                  : Integer;
           Context            : Godot.StringName)
          return Godot.StringName := Get_Plural_Message;
      procedure Get_Plural_Message_Thunk
        is new Godot.Virtuals.Translation.Get_Plural_Message
          (Extended, Get_Plural_Message_Callback);
      Get_Message_Callback :
        access function
          (Self        : in out Extended;
           Src_Message : Godot.StringName;
           Context     : Godot.StringName)
          return Godot.StringName := Get_Message;
      procedure Get_Message_Thunk
        is new Godot.Virtuals.Translation.Get_Message
          (Extended, Get_Message_Callback);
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
         Class := Registry.New_Class (Name, "OptimizedTranslation", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Plural_Message /= null then
            Registry.Add_Virtual (Class, "_get_plural_message", Get_Plural_Message_Thunk'Unrestricted_Access);
         end if;
         if Get_Message /= null then
            Registry.Add_Virtual (Class, "_get_message", Get_Message_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("OptimizedTranslation", Godot.OptimizedTranslation.OptimizedTranslation'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.OptimizedTranslation;
