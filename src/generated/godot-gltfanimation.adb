--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.GLTFAnimation is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFAnimation.GLTFAnimation do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFAnimation'Class is
   begin
      return GLTFAnimation'Class (Runtime.Construct_Object ("GLTFAnimation", GLTFAnimation'Tag));
   end Create;

   Get_Original_Name_Bind : Runtime.Method_Cache;

   function Get_Original_Name (Self : Godot.GLTFAnimation.GLTFAnimation) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Original_Name_Bind, "GLTFAnimation", "get_original_name", 2841200299,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Original_Name;

   Set_Original_Name_Bind : Runtime.Method_Cache;

   procedure Set_Original_Name (Self : Godot.GLTFAnimation.GLTFAnimation; Original_Name : Godot.GString) is
   begin
      Runtime.Call (Set_Original_Name_Bind, "GLTFAnimation", "set_original_name", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Original_Name.Value.Native'Address], System.Null_Address);
   end Set_Original_Name;

   Get_Loop_Bind : Runtime.Method_Cache;

   function Get_Loop (Self : Godot.GLTFAnimation.GLTFAnimation) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Loop_Bind, "GLTFAnimation", "get_loop", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Loop;

   Set_Loop_Bind : Runtime.Method_Cache;

   procedure Set_Loop (Self : Godot.GLTFAnimation.GLTFAnimation; Loop_Value : Boolean) is
      Loop_Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Loop_Value);
   begin
      Runtime.Call (Set_Loop_Bind, "GLTFAnimation", "set_loop", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Loop_Value_Argument'Address], System.Null_Address);
   end Set_Loop;

   Get_Additional_Data_Bind : Runtime.Method_Cache;

   function Get_Additional_Data
     (Self           : Godot.GLTFAnimation.GLTFAnimation;
      Extension_Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Additional_Data_Bind, "GLTFAnimation", "get_additional_data", 2138907829,
         Runtime.Not_Null (Godot.Handle (Self)), [Extension_Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Additional_Data;

   Set_Additional_Data_Bind : Runtime.Method_Cache;

   procedure Set_Additional_Data
     (Self            : Godot.GLTFAnimation.GLTFAnimation;
      Extension_Name  : Godot.StringName;
      Additional_Data : Godot.Variant) is
   begin
      Runtime.Call (Set_Additional_Data_Bind, "GLTFAnimation", "set_additional_data", 3776071444,
         Runtime.Not_Null (Godot.Handle (Self)), [Extension_Name.Value.Native'Address,
         Additional_Data.Value.Native'Address], System.Null_Address);
   end Set_Additional_Data;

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
      Runtime.Register_Class ("GLTFAnimation", Godot.GLTFAnimation.GLTFAnimation'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.GLTFAnimation;
