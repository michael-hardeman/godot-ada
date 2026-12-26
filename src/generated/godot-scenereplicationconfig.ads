--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.SceneReplicationConfig is

   type SceneReplicationConfig is new Godot.Resource.Resource with null record;

   type ReplicationMode is
     (REPLICATION_MODE_NEVER,
      REPLICATION_MODE_ALWAYS,
      REPLICATION_MODE_ON_CHANGE);
   for ReplicationMode use
     (REPLICATION_MODE_NEVER => 0,
      REPLICATION_MODE_ALWAYS => 1,
      REPLICATION_MODE_ON_CHANGE => 2);
   for ReplicationMode'Size use 64;

   --  A new SceneReplicationConfig, like SceneReplicationConfig.new () in GDScript.
   function Create return SceneReplicationConfig'Class;

   function Get_Properties (Self : Godot.SceneReplicationConfig.SceneReplicationConfig) return Godot.GArray;

   procedure Add_Property
     (Self  : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path  : Godot.NodePath;
      Index : Integer := -1);

   function Has_Property
     (Self : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path : Godot.NodePath) return Boolean;

   procedure Remove_Property (Self : Godot.SceneReplicationConfig.SceneReplicationConfig; Path : Godot.NodePath);

   function Property_Get_Index
     (Self : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path : Godot.NodePath) return Integer;

   function Property_Get_Spawn
     (Self : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path : Godot.NodePath) return Boolean;

   procedure Property_Set_Spawn
     (Self    : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path    : Godot.NodePath;
      Enabled : Boolean);

   function Property_Get_Replication_Mode
     (Self : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path : Godot.NodePath) return Godot.SceneReplicationConfig.ReplicationMode;

   procedure Property_Set_Replication_Mode
     (Self : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path : Godot.NodePath;
      Mode : Godot.SceneReplicationConfig.ReplicationMode);

   function Property_Get_Sync
     (Self : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path : Godot.NodePath) return Boolean;

   procedure Property_Set_Sync
     (Self    : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path    : Godot.NodePath;
      Enabled : Boolean);

   function Property_Get_Watch
     (Self : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path : Godot.NodePath) return Boolean;

   procedure Property_Set_Watch
     (Self    : Godot.SceneReplicationConfig.SceneReplicationConfig;
      Path    : Godot.NodePath;
      Enabled : Boolean);

   --  Make Extended, an Ada type derived from SceneReplicationConfig, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SceneReplicationConfig.SceneReplicationConfig with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.SceneReplicationConfig;
