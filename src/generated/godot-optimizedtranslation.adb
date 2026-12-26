--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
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
      return OptimizedTranslation'Class (Runtime.Construct_Object ("OptimizedTranslation", OptimizedTranslation'Tag));
   end Create;

   Generate_Bind : Runtime.Method_Cache;

   function Generate
     (Self : Godot.OptimizedTranslation.OptimizedTranslation;
      From : Godot.Translation.Translation'Class) return Boolean is
      From_Argument : aliased constant System.Address := Godot.Handle (From);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Generate_Bind, "OptimizedTranslation", "generate", 2141509306,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Argument'Address], Result'Address);
      return Result /= 0;
   end Generate;

   package body Extension is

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
         Shared.Start_Class;
         if Get_Plural_Message /= null then
            Shared.Add_Virtual ("_get_plural_message", Get_Plural_Message_Thunk'Unrestricted_Access);
         end if;
         if Get_Message /= null then
            Shared.Add_Virtual ("_get_message", Get_Message_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("OptimizedTranslation", Godot.OptimizedTranslation.OptimizedTranslation'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.OptimizedTranslation;
