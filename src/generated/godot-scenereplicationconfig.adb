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

package body Godot.SceneReplicationConfig is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SceneReplicationConfig.SceneReplicationConfig do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SceneReplicationConfig'Class is
   begin
      return SceneReplicationConfig'Class (Runtime.Construct_Object ("SceneReplicationConfig",
        SceneReplicationConfig'Tag, Counted => True));
   end Create;

   Get_Properties_Bind : Runtime.Method_Cache;

   function Get_Properties (Self : Godot.SceneReplicationConfig.SceneReplicationConfig) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Properties_Bind, "SceneReplicationConfig", "get_properties", 3995934104, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Properties;

   Add_Property_Bind : Runtime.Method_Cache;

   procedure Add_Property
     (Self  : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path  : Godot.NodePath;
      Index : Integer := -1) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Add_Property_Bind, "SceneReplicationConfig", "add_property", 4094619021, Godot.Handle (Self),
         [Path.Value.Native'Address, Index_Argument'Address], System.Null_Address);
   end Add_Property;

   Has_Property_Bind : Runtime.Method_Cache;

   function Has_Property
     (Self : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path : Godot.NodePath) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Property_Bind, "SceneReplicationConfig", "has_property", 861721659, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Property;

   Remove_Property_Bind : Runtime.Method_Cache;

   procedure Remove_Property (Self : Godot.SceneReplicationConfig.SceneReplicationConfig; Path : Godot.NodePath) is
   begin
      Runtime.Call (Remove_Property_Bind, "SceneReplicationConfig", "remove_property", 1348162250,
         Godot.Handle (Self), [Path.Value.Native'Address], System.Null_Address);
   end Remove_Property;

   Property_Get_Index_Bind : Runtime.Method_Cache;

   function Property_Get_Index
     (Self : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path : Godot.NodePath) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Property_Get_Index_Bind, "SceneReplicationConfig", "property_get_index", 1382022557,
         Godot.Handle (Self), [Path.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Property_Get_Index;

   Property_Get_Spawn_Bind : Runtime.Method_Cache;

   function Property_Get_Spawn
     (Self : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path : Godot.NodePath) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Property_Get_Spawn_Bind, "SceneReplicationConfig", "property_get_spawn", 3456846888,
         Godot.Handle (Self), [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Property_Get_Spawn;

   Property_Set_Spawn_Bind : Runtime.Method_Cache;

   procedure Property_Set_Spawn
     (Self    : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path    : Godot.NodePath;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Property_Set_Spawn_Bind, "SceneReplicationConfig", "property_set_spawn", 3868023870,
         Godot.Handle (Self), [Path.Value.Native'Address, Enabled_Argument'Address], System.Null_Address);
   end Property_Set_Spawn;

   Property_Get_Replication_Mode_Bind : Runtime.Method_Cache;

   function Property_Get_Replication_Mode
     (Self : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path : Godot.NodePath) return Godot.SceneReplicationConfig.ReplicationMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Property_Get_Replication_Mode_Bind, "SceneReplicationConfig", "property_get_replication_mode",
         2870606336, Godot.Handle (Self), [Path.Value.Native'Address], Result'Address);
      return Godot.SceneReplicationConfig.ReplicationMode'Enum_Val (Result);
   end Property_Get_Replication_Mode;

   Property_Set_Replication_Mode_Bind : Runtime.Method_Cache;

   procedure Property_Set_Replication_Mode
     (Self : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path : Godot.NodePath;
      Mode : Godot.SceneReplicationConfig.ReplicationMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.SceneReplicationConfig.ReplicationMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Property_Set_Replication_Mode_Bind, "SceneReplicationConfig", "property_set_replication_mode",
         3200083865, Godot.Handle (Self), [Path.Value.Native'Address, Mode_Argument'Address], System.Null_Address);
   end Property_Set_Replication_Mode;

   Property_Get_Sync_Bind : Runtime.Method_Cache;

   function Property_Get_Sync
     (Self : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path : Godot.NodePath) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Property_Get_Sync_Bind, "SceneReplicationConfig", "property_get_sync", 3456846888,
         Godot.Handle (Self), [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Property_Get_Sync;

   Property_Set_Sync_Bind : Runtime.Method_Cache;

   procedure Property_Set_Sync
     (Self    : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path    : Godot.NodePath;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Property_Set_Sync_Bind, "SceneReplicationConfig", "property_set_sync", 3868023870,
         Godot.Handle (Self), [Path.Value.Native'Address, Enabled_Argument'Address], System.Null_Address);
   end Property_Set_Sync;

   Property_Get_Watch_Bind : Runtime.Method_Cache;

   function Property_Get_Watch
     (Self : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path : Godot.NodePath) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Property_Get_Watch_Bind, "SceneReplicationConfig", "property_get_watch", 3456846888,
         Godot.Handle (Self), [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Property_Get_Watch;

   Property_Set_Watch_Bind : Runtime.Method_Cache;

   procedure Property_Set_Watch
     (Self    : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path    : Godot.NodePath;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Property_Set_Watch_Bind, "SceneReplicationConfig", "property_set_watch", 3868023870,
         Godot.Handle (Self), [Path.Value.Native'Address, Enabled_Argument'Address], System.Null_Address);
   end Property_Set_Watch;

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
         Class := Registry.New_Class (Name, "SceneReplicationConfig", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("SceneReplicationConfig", Godot.SceneReplicationConfig.SceneReplicationConfig'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.SceneReplicationConfig;
