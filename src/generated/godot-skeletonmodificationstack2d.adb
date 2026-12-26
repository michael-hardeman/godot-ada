--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Skeleton2D;
with Godot.SkeletonModification2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.SkeletonModificationStack2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SkeletonModificationStack2D'Class is
   begin
      return SkeletonModificationStack2D'Class (Runtime.Construct_Object ("SkeletonModificationStack2D",
        SkeletonModificationStack2D'Tag));
   end Create;

   Setup_Bind : Runtime.Method_Cache;

   procedure Setup (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D) is
   begin
      Runtime.Call (Setup_Bind, "SkeletonModificationStack2D", "setup", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Setup;

   Execute_Bind : Runtime.Method_Cache;

   procedure Execute
     (Self           : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Delta_Value    : Float;
      Execution_Mode : Integer) is
      Delta_Value_Argument : aliased constant Long_Float := Long_Float (Delta_Value);
      Execution_Mode_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Execution_Mode);
   begin
      Runtime.Call (Execute_Bind, "SkeletonModificationStack2D", "execute", 1005356550,
         Runtime.Not_Null (Godot.Handle (Self)), [Delta_Value_Argument'Address, Execution_Mode_Argument'Address],
         System.Null_Address);
   end Execute;

   Enable_All_Modifications_Bind : Runtime.Method_Cache;

   procedure Enable_All_Modifications
     (Self    : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Enable_All_Modifications_Bind, "SkeletonModificationStack2D", "enable_all_modifications",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Enable_All_Modifications;

   Get_Modification_Bind : Runtime.Method_Cache;

   function Get_Modification
     (Self    : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Mod_Idx : Integer) return Godot.SkeletonModification2D.SkeletonModification2D'Class is
      Mod_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mod_Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Modification_Bind, "SkeletonModificationStack2D", "get_modification", 2570274329,
         Runtime.Not_Null (Godot.Handle (Self)), [Mod_Idx_Argument'Address], Result'Address);
      return Godot.SkeletonModification2D.SkeletonModification2D'Class (Runtime.Wrap (Result,
         Godot.SkeletonModification2D.SkeletonModification2D'Tag, Owned => True));
   end Get_Modification;

   Add_Modification_Bind : Runtime.Method_Cache;

   procedure Add_Modification
     (Self         : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Modification : Godot.SkeletonModification2D.SkeletonModification2D'Class) is
      Modification_Argument : aliased constant System.Address := Godot.Handle (Modification);
   begin
      Runtime.Call (Add_Modification_Bind, "SkeletonModificationStack2D", "add_modification", 354162120,
         Runtime.Not_Null (Godot.Handle (Self)), [Modification_Argument'Address], System.Null_Address);
   end Add_Modification;

   Delete_Modification_Bind : Runtime.Method_Cache;

   procedure Delete_Modification
     (Self    : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Mod_Idx : Integer) is
      Mod_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mod_Idx);
   begin
      Runtime.Call (Delete_Modification_Bind, "SkeletonModificationStack2D", "delete_modification", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Mod_Idx_Argument'Address], System.Null_Address);
   end Delete_Modification;

   Set_Modification_Bind : Runtime.Method_Cache;

   procedure Set_Modification
     (Self         : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Mod_Idx      : Integer;
      Modification : Godot.SkeletonModification2D.SkeletonModification2D'Class) is
      Mod_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mod_Idx);
      Modification_Argument : aliased constant System.Address := Godot.Handle (Modification);
   begin
      Runtime.Call (Set_Modification_Bind, "SkeletonModificationStack2D", "set_modification", 1098262544,
         Runtime.Not_Null (Godot.Handle (Self)), [Mod_Idx_Argument'Address, Modification_Argument'Address],
         System.Null_Address);
   end Set_Modification;

   Set_Modification_Count_Bind : Runtime.Method_Cache;

   procedure Set_Modification_Count
     (Self  : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Modification_Count_Bind, "SkeletonModificationStack2D", "set_modification_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Count_Argument'Address], System.Null_Address);
   end Set_Modification_Count;

   Get_Modification_Count_Bind : Runtime.Method_Cache;

   function Get_Modification_Count
     (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Modification_Count_Bind, "SkeletonModificationStack2D", "get_modification_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Modification_Count;

   Get_Is_Setup_Bind : Runtime.Method_Cache;

   function Get_Is_Setup (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Is_Setup_Bind, "SkeletonModificationStack2D", "get_is_setup", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Is_Setup;

   Set_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Enabled (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Enabled_Bind, "SkeletonModificationStack2D", "set_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Enabled;

   Get_Enabled_Bind : Runtime.Method_Cache;

   function Get_Enabled (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Enabled_Bind, "SkeletonModificationStack2D", "get_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Enabled;

   Set_Strength_Bind : Runtime.Method_Cache;

   procedure Set_Strength (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D; Strength : Float) is
      Strength_Argument : aliased constant Long_Float := Long_Float (Strength);
   begin
      Runtime.Call (Set_Strength_Bind, "SkeletonModificationStack2D", "set_strength", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Strength_Argument'Address], System.Null_Address);
   end Set_Strength;

   Get_Strength_Bind : Runtime.Method_Cache;

   function Get_Strength (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Strength_Bind, "SkeletonModificationStack2D", "get_strength", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Strength;

   Get_Skeleton_Bind : Runtime.Method_Cache;

   function Get_Skeleton
     (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D) return Godot.Skeleton2D.Skeleton2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Skeleton_Bind, "SkeletonModificationStack2D", "get_skeleton", 1697361217,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Skeleton2D.Skeleton2D'Class (Runtime.Wrap (Result, Godot.Skeleton2D.Skeleton2D'Tag, Owned => False));
   end Get_Skeleton;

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
      Runtime.Register_Class ("SkeletonModificationStack2D",
        Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.SkeletonModificationStack2D;
