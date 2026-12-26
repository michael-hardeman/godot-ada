--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node;
with Godot.Runtime;
with Godot.SceneState;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.PackedScene is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PackedScene.PackedScene do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PackedScene'Class is
   begin
      return PackedScene'Class (Runtime.Construct_Object ("PackedScene", PackedScene'Tag));
   end Create;

   Pack_Bind : Runtime.Method_Cache;

   function Pack (Self : Godot.PackedScene.PackedScene; Path : Godot.Node.Node'Class) return Godot.Global_Scope.Error is
      Path_Argument : aliased constant System.Address := Godot.Handle (Path);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Pack_Bind, "PackedScene", "pack", 2584678054, Runtime.Not_Null (Godot.Handle (Self)),
         [Path_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Pack;

   procedure Pack (Self : Godot.PackedScene.PackedScene; Path : Godot.Node.Node'Class) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Pack (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "PackedScene.pack: " & Status_Of_Call'Image;
      end if;
   end Pack;

   Instantiate_Bind : Runtime.Method_Cache;

   function Instantiate
     (Self       : Godot.PackedScene.PackedScene;
      Edit_State : Godot.PackedScene.GenEditState := Godot.PackedScene.GEN_EDIT_STATE_DISABLED)
     return Godot.Node.Node'Class is
      Edit_State_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PackedScene.GenEditState'Enum_Rep (Edit_State);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Instantiate_Bind, "PackedScene", "instantiate", 2628778455,
         Runtime.Not_Null (Godot.Handle (Self)), [Edit_State_Argument'Address], Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Instantiate;

   Can_Instantiate_Bind : Runtime.Method_Cache;

   function Can_Instantiate (Self : Godot.PackedScene.PackedScene) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Can_Instantiate_Bind, "PackedScene", "can_instantiate", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Can_Instantiate;

   Get_State_Bind : Runtime.Method_Cache;

   function Get_State (Self : Godot.PackedScene.PackedScene) return Godot.SceneState.SceneState'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_State_Bind, "PackedScene", "get_state", 3479783971, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.SceneState.SceneState'Class (Runtime.Wrap (Result, Godot.SceneState.SceneState'Tag, Owned => True));
   end Get_State;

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
      Runtime.Register_Class ("PackedScene", Godot.PackedScene.PackedScene'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.PackedScene;
