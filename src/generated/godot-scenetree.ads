--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.MainLoop;
with Godot.Object;
with Interfaces;
limited with Godot.MultiplayerAPI;
limited with Godot.Node;
limited with Godot.PackedScene;
limited with Godot.SceneTreeTimer;
limited with Godot.Tween;
limited with Godot.Window;

package Godot.SceneTree is

   type SceneTree is new Godot.MainLoop.MainLoop with null record;

   type GroupCallFlags is
     (GROUP_CALL_DEFAULT,
      GROUP_CALL_REVERSE,
      GROUP_CALL_DEFERRED,
      GROUP_CALL_UNIQUE);
   for GroupCallFlags use
     (GROUP_CALL_DEFAULT => 0,
      GROUP_CALL_REVERSE => 1,
      GROUP_CALL_DEFERRED => 2,
      GROUP_CALL_UNIQUE => 4);
   for GroupCallFlags'Size use 64;

   --  A new SceneTree, like SceneTree.new () in GDScript.
   function Create return SceneTree'Class;

   function Get_Root (Self : Godot.SceneTree.SceneTree) return Godot.Window.Window'Class;

   function Has_Group (Self : Godot.SceneTree.SceneTree; Name : Godot.StringName) return Boolean;

   function Is_Accessibility_Enabled (Self : Godot.SceneTree.SceneTree) return Boolean;

   function Is_Accessibility_Supported (Self : Godot.SceneTree.SceneTree) return Boolean;

   function Is_Auto_Accept_Quit (Self : Godot.SceneTree.SceneTree) return Boolean;

   procedure Set_Auto_Accept_Quit (Self : Godot.SceneTree.SceneTree; Enabled : Boolean);

   function Is_Quit_On_Go_Back (Self : Godot.SceneTree.SceneTree) return Boolean;

   procedure Set_Quit_On_Go_Back (Self : Godot.SceneTree.SceneTree; Enabled : Boolean);

   procedure Set_Debug_Collisions_Hint (Self : Godot.SceneTree.SceneTree; Enable : Boolean);

   function Is_Debugging_Collisions_Hint (Self : Godot.SceneTree.SceneTree) return Boolean;

   procedure Set_Debug_Paths_Hint (Self : Godot.SceneTree.SceneTree; Enable : Boolean);

   function Is_Debugging_Paths_Hint (Self : Godot.SceneTree.SceneTree) return Boolean;

   procedure Set_Debug_Navigation_Hint (Self : Godot.SceneTree.SceneTree; Enable : Boolean);

   function Is_Debugging_Navigation_Hint (Self : Godot.SceneTree.SceneTree) return Boolean;

   procedure Set_Edited_Scene_Root (Self : Godot.SceneTree.SceneTree; Scene : Godot.Node.Node'Class);

   function Get_Edited_Scene_Root (Self : Godot.SceneTree.SceneTree) return Godot.Node.Node'Class;

   procedure Set_Pause (Self : Godot.SceneTree.SceneTree; Enable : Boolean);

   function Is_Paused (Self : Godot.SceneTree.SceneTree) return Boolean;

   function Create_Timer
     (Self               : Godot.SceneTree.SceneTree;
      Time_Sec           : Long_Float;
      Process_Always     : Boolean := True;
      Process_In_Physics : Boolean := False;
      Ignore_Time_Scale  : Boolean := False) return Godot.SceneTreeTimer.SceneTreeTimer'Class;

   function Create_Tween (Self : Godot.SceneTree.SceneTree) return Godot.Tween.Tween'Class;

   function Get_Processed_Tweens (Self : Godot.SceneTree.SceneTree) return Godot.GArray;

   function Get_Node_Count (Self : Godot.SceneTree.SceneTree) return Integer;

   function Get_Frame (Self : Godot.SceneTree.SceneTree) return Long_Long_Integer;

   procedure Quit (Self : Godot.SceneTree.SceneTree; Exit_Code : Integer := 0);

   procedure Set_Physics_Interpolation_Enabled (Self : Godot.SceneTree.SceneTree; Enabled : Boolean);

   function Is_Physics_Interpolation_Enabled (Self : Godot.SceneTree.SceneTree) return Boolean;

   procedure Queue_Delete (Self : Godot.SceneTree.SceneTree; Obj : Godot.Object.Object'Class);

   procedure Call_Group_Flags
     (Self      : Godot.SceneTree.SceneTree;
      Flags     : Long_Long_Integer;
      Group     : Godot.StringName;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   procedure Notify_Group_Flags
     (Self         : Godot.SceneTree.SceneTree;
      Call_Flags   : Interfaces.Unsigned_32;
      Group        : Godot.StringName;
      Notification : Integer);

   procedure Set_Group_Flags
     (Self       : Godot.SceneTree.SceneTree;
      Call_Flags : Interfaces.Unsigned_32;
      Group      : Godot.StringName;
      Property   : Godot.GString;
      Value      : Godot.Variant);

   procedure Call_Group
     (Self      : Godot.SceneTree.SceneTree;
      Group     : Godot.StringName;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   procedure Notify_Group
     (Self         : Godot.SceneTree.SceneTree;
      Group        : Godot.StringName;
      Notification : Integer);

   procedure Set_Group
     (Self     : Godot.SceneTree.SceneTree;
      Group    : Godot.StringName;
      Property : Godot.GString;
      Value    : Godot.Variant);

   function Get_Nodes_In_Group (Self : Godot.SceneTree.SceneTree; Group : Godot.StringName) return Godot.GArray;

   function Get_First_Node_In_Group
     (Self  : Godot.SceneTree.SceneTree;
      Group : Godot.StringName) return Godot.Node.Node'Class;

   function Get_Node_Count_In_Group (Self : Godot.SceneTree.SceneTree; Group : Godot.StringName) return Integer;

   procedure Set_Current_Scene (Self : Godot.SceneTree.SceneTree; Child_Node : Godot.Node.Node'Class);

   function Get_Current_Scene (Self : Godot.SceneTree.SceneTree) return Godot.Node.Node'Class;

   function Change_Scene_To_File
     (Self : Godot.SceneTree.SceneTree;
      Path : Godot.GString) return Godot.Global_Scope.Error;

   function Change_Scene_To_Packed
     (Self         : Godot.SceneTree.SceneTree;
      Packed_Scene : Godot.PackedScene.PackedScene'Class) return Godot.Global_Scope.Error;

   function Change_Scene_To_Node
     (Self       : Godot.SceneTree.SceneTree;
      Node_Value : Godot.Node.Node'Class) return Godot.Global_Scope.Error;

   function Reload_Current_Scene (Self : Godot.SceneTree.SceneTree) return Godot.Global_Scope.Error;

   procedure Unload_Current_Scene (Self : Godot.SceneTree.SceneTree);

   procedure Set_Multiplayer
     (Self        : Godot.SceneTree.SceneTree;
      Multiplayer : Godot.MultiplayerAPI.MultiplayerAPI'Class;
      Root_Path   : Godot.NodePath := +"");

   function Get_Multiplayer
     (Self     : Godot.SceneTree.SceneTree;
      For_Path : Godot.NodePath := +"") return Godot.MultiplayerAPI.MultiplayerAPI'Class;

   procedure Set_Multiplayer_Poll_Enabled (Self : Godot.SceneTree.SceneTree; Enabled : Boolean);

   function Is_Multiplayer_Poll_Enabled (Self : Godot.SceneTree.SceneTree) return Boolean;

   --  Make Extended, an Ada type derived from SceneTree, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SceneTree.SceneTree with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Initialize :
        access procedure
          (Self : in out Extended) := null;
      Physics_Process :
        access function
          (Self        : in out Extended;
           Delta_Value : Long_Float)
          return Boolean := null;
      Process :
        access function
          (Self        : in out Extended;
           Delta_Value : Long_Float)
          return Boolean := null;
      Finalize :
        access procedure
          (Self : in out Extended) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.SceneTree;
