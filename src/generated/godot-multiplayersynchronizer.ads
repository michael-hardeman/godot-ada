--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node;
limited with Godot.InputEvent;
limited with Godot.SceneReplicationConfig;

package Godot.MultiplayerSynchronizer is

   type MultiplayerSynchronizer is new Godot.Node.Node with null record;

   type VisibilityUpdateMode is
     (VISIBILITY_PROCESS_IDLE,
      VISIBILITY_PROCESS_PHYSICS,
      VISIBILITY_PROCESS_NONE);
   for VisibilityUpdateMode use
     (VISIBILITY_PROCESS_IDLE => 0,
      VISIBILITY_PROCESS_PHYSICS => 1,
      VISIBILITY_PROCESS_NONE => 2);
   for VisibilityUpdateMode'Size use 64;

   --  A new MultiplayerSynchronizer, like MultiplayerSynchronizer.new () in GDScript.
   function Create return MultiplayerSynchronizer'Class;

   procedure Set_Root_Path (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer; Path : Godot.NodePath);

   function Get_Root_Path (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer) return Godot.NodePath;

   procedure Set_Replication_Interval
     (Self         : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      Milliseconds : Long_Float);

   function Get_Replication_Interval (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer) return Long_Float;

   procedure Set_Delta_Interval
     (Self         : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      Milliseconds : Long_Float);

   function Get_Delta_Interval (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer) return Long_Float;

   procedure Set_Replication_Config
     (Self   : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      Config : Godot.SceneReplicationConfig.SceneReplicationConfig'Class);

   function Get_Replication_Config
     (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer)
     return Godot.SceneReplicationConfig.SceneReplicationConfig'Class;

   procedure Set_Visibility_Update_Mode
     (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      Mode : Godot.MultiplayerSynchronizer.VisibilityUpdateMode);

   function Get_Visibility_Update_Mode
     (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer)
     return Godot.MultiplayerSynchronizer.VisibilityUpdateMode;

   procedure Update_Visibility
     (Self     : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      For_Peer : Integer := 0);

   procedure Set_Visibility_Public (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer; Visible : Boolean);

   function Is_Visibility_Public (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer) return Boolean;

   procedure Add_Visibility_Filter
     (Self   : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      Filter : Godot.Callable);

   procedure Remove_Visibility_Filter
     (Self   : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      Filter : Godot.Callable);

   procedure Set_Visibility_For
     (Self    : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      Peer    : Integer;
      Visible : Boolean);

   function Get_Visibility_For
     (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      Peer : Integer) return Boolean;

   --  Make Extended, an Ada type derived from MultiplayerSynchronizer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MultiplayerSynchronizer.MultiplayerSynchronizer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.MultiplayerSynchronizer;
