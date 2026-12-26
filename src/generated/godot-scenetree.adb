--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.MultiplayerAPI;
with Godot.Node;
with Godot.PackedScene;
with Godot.Runtime;
with Godot.SceneTreeTimer;
with Godot.Tween;
with Godot.Virtuals;
with Godot.Window;
with System;
with Godot.Virtuals.MainLoop;

package body Godot.SceneTree is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SceneTree.SceneTree do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SceneTree'Class is
   begin
      return SceneTree'Class (Runtime.Construct_Object ("SceneTree", SceneTree'Tag));
   end Create;

   Get_Root_Bind : Runtime.Method_Cache;

   function Get_Root (Self : Godot.SceneTree.SceneTree) return Godot.Window.Window'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Root_Bind, "SceneTree", "get_root", 1757182445, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Window.Window'Class (Runtime.Wrap (Result, Godot.Window.Window'Tag, Owned => False));
   end Get_Root;

   Has_Group_Bind : Runtime.Method_Cache;

   function Has_Group (Self : Godot.SceneTree.SceneTree; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Group_Bind, "SceneTree", "has_group", 2619796661, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Group;

   Is_Accessibility_Enabled_Bind : Runtime.Method_Cache;

   function Is_Accessibility_Enabled (Self : Godot.SceneTree.SceneTree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Accessibility_Enabled_Bind, "SceneTree", "is_accessibility_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Accessibility_Enabled;

   Is_Accessibility_Supported_Bind : Runtime.Method_Cache;

   function Is_Accessibility_Supported (Self : Godot.SceneTree.SceneTree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Accessibility_Supported_Bind, "SceneTree", "is_accessibility_supported", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Accessibility_Supported;

   Is_Auto_Accept_Quit_Bind : Runtime.Method_Cache;

   function Is_Auto_Accept_Quit (Self : Godot.SceneTree.SceneTree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Auto_Accept_Quit_Bind, "SceneTree", "is_auto_accept_quit", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Auto_Accept_Quit;

   Set_Auto_Accept_Quit_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Accept_Quit (Self : Godot.SceneTree.SceneTree; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Auto_Accept_Quit_Bind, "SceneTree", "set_auto_accept_quit", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Auto_Accept_Quit;

   Is_Quit_On_Go_Back_Bind : Runtime.Method_Cache;

   function Is_Quit_On_Go_Back (Self : Godot.SceneTree.SceneTree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Quit_On_Go_Back_Bind, "SceneTree", "is_quit_on_go_back", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Quit_On_Go_Back;

   Set_Quit_On_Go_Back_Bind : Runtime.Method_Cache;

   procedure Set_Quit_On_Go_Back (Self : Godot.SceneTree.SceneTree; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Quit_On_Go_Back_Bind, "SceneTree", "set_quit_on_go_back", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Quit_On_Go_Back;

   Set_Debug_Collisions_Hint_Bind : Runtime.Method_Cache;

   procedure Set_Debug_Collisions_Hint (Self : Godot.SceneTree.SceneTree; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Debug_Collisions_Hint_Bind, "SceneTree", "set_debug_collisions_hint", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Debug_Collisions_Hint;

   Is_Debugging_Collisions_Hint_Bind : Runtime.Method_Cache;

   function Is_Debugging_Collisions_Hint (Self : Godot.SceneTree.SceneTree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Debugging_Collisions_Hint_Bind, "SceneTree", "is_debugging_collisions_hint", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Debugging_Collisions_Hint;

   Set_Debug_Paths_Hint_Bind : Runtime.Method_Cache;

   procedure Set_Debug_Paths_Hint (Self : Godot.SceneTree.SceneTree; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Debug_Paths_Hint_Bind, "SceneTree", "set_debug_paths_hint", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Debug_Paths_Hint;

   Is_Debugging_Paths_Hint_Bind : Runtime.Method_Cache;

   function Is_Debugging_Paths_Hint (Self : Godot.SceneTree.SceneTree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Debugging_Paths_Hint_Bind, "SceneTree", "is_debugging_paths_hint", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Debugging_Paths_Hint;

   Set_Debug_Navigation_Hint_Bind : Runtime.Method_Cache;

   procedure Set_Debug_Navigation_Hint (Self : Godot.SceneTree.SceneTree; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Debug_Navigation_Hint_Bind, "SceneTree", "set_debug_navigation_hint", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Debug_Navigation_Hint;

   Is_Debugging_Navigation_Hint_Bind : Runtime.Method_Cache;

   function Is_Debugging_Navigation_Hint (Self : Godot.SceneTree.SceneTree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Debugging_Navigation_Hint_Bind, "SceneTree", "is_debugging_navigation_hint", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Debugging_Navigation_Hint;

   Set_Edited_Scene_Root_Bind : Runtime.Method_Cache;

   procedure Set_Edited_Scene_Root (Self : Godot.SceneTree.SceneTree; Scene : Godot.Node.Node'Class) is
      Scene_Argument : aliased constant System.Address := Godot.Handle (Scene);
   begin
      Runtime.Call (Set_Edited_Scene_Root_Bind, "SceneTree", "set_edited_scene_root", 1078189570,
         Runtime.Not_Null (Godot.Handle (Self)), [Scene_Argument'Address], System.Null_Address);
   end Set_Edited_Scene_Root;

   Get_Edited_Scene_Root_Bind : Runtime.Method_Cache;

   function Get_Edited_Scene_Root (Self : Godot.SceneTree.SceneTree) return Godot.Node.Node'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Edited_Scene_Root_Bind, "SceneTree", "get_edited_scene_root", 3160264692,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Get_Edited_Scene_Root;

   Set_Pause_Bind : Runtime.Method_Cache;

   procedure Set_Pause (Self : Godot.SceneTree.SceneTree; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Pause_Bind, "SceneTree", "set_pause", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Pause;

   Is_Paused_Bind : Runtime.Method_Cache;

   function Is_Paused (Self : Godot.SceneTree.SceneTree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Paused_Bind, "SceneTree", "is_paused", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Paused;

   Create_Timer_Bind : Runtime.Method_Cache;

   function Create_Timer
     (Self               : Godot.SceneTree.SceneTree;
      Time_Sec           : Long_Float;
      Process_Always     : Boolean := True;
      Process_In_Physics : Boolean := False;
      Ignore_Time_Scale  : Boolean := False) return Godot.SceneTreeTimer.SceneTreeTimer'Class is
      Time_Sec_Argument : aliased constant Long_Float := Time_Sec;
      Process_Always_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Process_Always);
      Process_In_Physics_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Process_In_Physics);
      Ignore_Time_Scale_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Ignore_Time_Scale);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Timer_Bind, "SceneTree", "create_timer", 2709170273,
         Runtime.Not_Null (Godot.Handle (Self)), [Time_Sec_Argument'Address, Process_Always_Argument'Address,
         Process_In_Physics_Argument'Address, Ignore_Time_Scale_Argument'Address], Result'Address);
      return Godot.SceneTreeTimer.SceneTreeTimer'Class (Runtime.Wrap (Result, Godot.SceneTreeTimer.SceneTreeTimer'Tag,
         Owned => True));
   end Create_Timer;

   Create_Tween_Bind : Runtime.Method_Cache;

   function Create_Tween (Self : Godot.SceneTree.SceneTree) return Godot.Tween.Tween'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Tween_Bind, "SceneTree", "create_tween", 3426978995,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Tween.Tween'Class (Runtime.Wrap (Result, Godot.Tween.Tween'Tag, Owned => True));
   end Create_Tween;

   Get_Processed_Tweens_Bind : Runtime.Method_Cache;

   function Get_Processed_Tweens (Self : Godot.SceneTree.SceneTree) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Processed_Tweens_Bind, "SceneTree", "get_processed_tweens", 2915620761,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Processed_Tweens;

   Get_Node_Count_Bind : Runtime.Method_Cache;

   function Get_Node_Count (Self : Godot.SceneTree.SceneTree) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Node_Count_Bind, "SceneTree", "get_node_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Node_Count;

   Get_Frame_Bind : Runtime.Method_Cache;

   function Get_Frame (Self : Godot.SceneTree.SceneTree) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Frame_Bind, "SceneTree", "get_frame", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Frame;

   Quit_Bind : Runtime.Method_Cache;

   procedure Quit (Self : Godot.SceneTree.SceneTree; Exit_Code : Integer := 0) is
      Exit_Code_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Exit_Code);
   begin
      Runtime.Call (Quit_Bind, "SceneTree", "quit", 1995695955, Runtime.Not_Null (Godot.Handle (Self)),
         [Exit_Code_Argument'Address], System.Null_Address);
   end Quit;

   Set_Physics_Interpolation_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Interpolation_Enabled (Self : Godot.SceneTree.SceneTree; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Physics_Interpolation_Enabled_Bind, "SceneTree", "set_physics_interpolation_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Physics_Interpolation_Enabled;

   Is_Physics_Interpolation_Enabled_Bind : Runtime.Method_Cache;

   function Is_Physics_Interpolation_Enabled (Self : Godot.SceneTree.SceneTree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Physics_Interpolation_Enabled_Bind, "SceneTree", "is_physics_interpolation_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Physics_Interpolation_Enabled;

   Queue_Delete_Bind : Runtime.Method_Cache;

   procedure Queue_Delete (Self : Godot.SceneTree.SceneTree; Obj : Godot.Object.Object'Class) is
      Obj_Argument : aliased constant System.Address := Godot.Handle (Obj);
   begin
      Runtime.Call (Queue_Delete_Bind, "SceneTree", "queue_delete", 3975164845,
         Runtime.Not_Null (Godot.Handle (Self)), [Obj_Argument'Address], System.Null_Address);
   end Queue_Delete;

   Call_Group_Flags_Bind : Runtime.Method_Cache;

   procedure Call_Group_Flags
     (Self      : Godot.SceneTree.SceneTree;
      Flags     : Long_Long_Integer;
      Group     : Godot.StringName;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) is
      Variants : constant Godot.Variant_Array :=
        Godot.Variant_Array'[Godot.To_Variant (Long_Long_Integer (Interfaces.Integer_64 (Flags))),
        Godot.To_Variant (Group), Godot.To_Variant (Method)] & Arguments;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Vararg (Call_Group_Flags_Bind, "SceneTree", "call_group_flags", 1527739229,
         Runtime.Not_Null (Godot.Handle (Self)), Godot.Addresses (Variants), Result.Value.Native'Address);
   end Call_Group_Flags;

   Notify_Group_Flags_Bind : Runtime.Method_Cache;

   procedure Notify_Group_Flags
     (Self         : Godot.SceneTree.SceneTree;
      Call_Flags   : Interfaces.Unsigned_32;
      Group        : Godot.StringName;
      Notification : Integer) is
      Call_Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Call_Flags);
      Notification_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Notification);
   begin
      Runtime.Call (Notify_Group_Flags_Bind, "SceneTree", "notify_group_flags", 1245489420,
         Runtime.Not_Null (Godot.Handle (Self)), [Call_Flags_Argument'Address, Group.Value.Native'Address,
         Notification_Argument'Address], System.Null_Address);
   end Notify_Group_Flags;

   Set_Group_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Group_Flags
     (Self       : Godot.SceneTree.SceneTree;
      Call_Flags : Interfaces.Unsigned_32;
      Group      : Godot.StringName;
      Property   : Godot.GString;
      Value      : Godot.Variant) is
      Call_Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Call_Flags);
   begin
      Runtime.Call (Set_Group_Flags_Bind, "SceneTree", "set_group_flags", 3497599527,
         Runtime.Not_Null (Godot.Handle (Self)), [Call_Flags_Argument'Address, Group.Value.Native'Address,
         Property.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Set_Group_Flags;

   Call_Group_Bind : Runtime.Method_Cache;

   procedure Call_Group
     (Self      : Godot.SceneTree.SceneTree;
      Group     : Godot.StringName;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) is
      Variants : constant Godot.Variant_Array := Godot.Variant_Array'[Godot.To_Variant (Group),
         Godot.To_Variant (Method)] & Arguments;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Vararg (Call_Group_Bind, "SceneTree", "call_group", 1257962832,
         Runtime.Not_Null (Godot.Handle (Self)), Godot.Addresses (Variants), Result.Value.Native'Address);
   end Call_Group;

   Notify_Group_Bind : Runtime.Method_Cache;

   procedure Notify_Group
     (Self         : Godot.SceneTree.SceneTree;
      Group        : Godot.StringName;
      Notification : Integer) is
      Notification_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Notification);
   begin
      Runtime.Call (Notify_Group_Bind, "SceneTree", "notify_group", 2415702435,
         Runtime.Not_Null (Godot.Handle (Self)), [Group.Value.Native'Address, Notification_Argument'Address],
         System.Null_Address);
   end Notify_Group;

   Set_Group_Bind : Runtime.Method_Cache;

   procedure Set_Group
     (Self     : Godot.SceneTree.SceneTree;
      Group    : Godot.StringName;
      Property : Godot.GString;
      Value    : Godot.Variant) is
   begin
      Runtime.Call (Set_Group_Bind, "SceneTree", "set_group", 1279312029, Runtime.Not_Null (Godot.Handle (Self)),
         [Group.Value.Native'Address, Property.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Set_Group;

   Get_Nodes_In_Group_Bind : Runtime.Method_Cache;

   function Get_Nodes_In_Group (Self : Godot.SceneTree.SceneTree; Group : Godot.StringName) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Nodes_In_Group_Bind, "SceneTree", "get_nodes_in_group", 689397652,
         Runtime.Not_Null (Godot.Handle (Self)), [Group.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Nodes_In_Group;

   Get_First_Node_In_Group_Bind : Runtime.Method_Cache;

   function Get_First_Node_In_Group
     (Self  : Godot.SceneTree.SceneTree;
      Group : Godot.StringName) return Godot.Node.Node'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_First_Node_In_Group_Bind, "SceneTree", "get_first_node_in_group", 4071044623,
         Runtime.Not_Null (Godot.Handle (Self)), [Group.Value.Native'Address], Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Get_First_Node_In_Group;

   Get_Node_Count_In_Group_Bind : Runtime.Method_Cache;

   function Get_Node_Count_In_Group (Self : Godot.SceneTree.SceneTree; Group : Godot.StringName) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Node_Count_In_Group_Bind, "SceneTree", "get_node_count_in_group", 2458036349,
         Runtime.Not_Null (Godot.Handle (Self)), [Group.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Get_Node_Count_In_Group;

   Set_Current_Scene_Bind : Runtime.Method_Cache;

   procedure Set_Current_Scene (Self : Godot.SceneTree.SceneTree; Child_Node : Godot.Node.Node'Class) is
      Child_Node_Argument : aliased constant System.Address := Godot.Handle (Child_Node);
   begin
      Runtime.Call (Set_Current_Scene_Bind, "SceneTree", "set_current_scene", 1078189570,
         Runtime.Not_Null (Godot.Handle (Self)), [Child_Node_Argument'Address], System.Null_Address);
   end Set_Current_Scene;

   Get_Current_Scene_Bind : Runtime.Method_Cache;

   function Get_Current_Scene (Self : Godot.SceneTree.SceneTree) return Godot.Node.Node'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Current_Scene_Bind, "SceneTree", "get_current_scene", 3160264692,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Get_Current_Scene;

   Change_Scene_To_File_Bind : Runtime.Method_Cache;

   function Change_Scene_To_File
     (Self : Godot.SceneTree.SceneTree;
      Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Change_Scene_To_File_Bind, "SceneTree", "change_scene_to_file", 166001499,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Change_Scene_To_File;

   procedure Change_Scene_To_File (Self : Godot.SceneTree.SceneTree; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Change_Scene_To_File (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "SceneTree.change_scene_to_file: " & Status_Of_Call'Image;
      end if;
   end Change_Scene_To_File;

   Change_Scene_To_Packed_Bind : Runtime.Method_Cache;

   function Change_Scene_To_Packed
     (Self         : Godot.SceneTree.SceneTree;
      Packed_Scene : Godot.PackedScene.PackedScene'Class) return Godot.Global_Scope.Error is
      Packed_Scene_Argument : aliased constant System.Address := Godot.Handle (Packed_Scene);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Change_Scene_To_Packed_Bind, "SceneTree", "change_scene_to_packed", 107349098,
         Runtime.Not_Null (Godot.Handle (Self)), [Packed_Scene_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Change_Scene_To_Packed;

   procedure Change_Scene_To_Packed
     (Self         : Godot.SceneTree.SceneTree;
      Packed_Scene : Godot.PackedScene.PackedScene'Class) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Change_Scene_To_Packed (Self => Self,
        Packed_Scene => Packed_Scene);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "SceneTree.change_scene_to_packed: " & Status_Of_Call'Image;
      end if;
   end Change_Scene_To_Packed;

   Change_Scene_To_Node_Bind : Runtime.Method_Cache;

   function Change_Scene_To_Node
     (Self       : Godot.SceneTree.SceneTree;
      Node_Value : Godot.Node.Node'Class) return Godot.Global_Scope.Error is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Change_Scene_To_Node_Bind, "SceneTree", "change_scene_to_node", 2584678054,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Value_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Change_Scene_To_Node;

   procedure Change_Scene_To_Node (Self : Godot.SceneTree.SceneTree; Node_Value : Godot.Node.Node'Class) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Change_Scene_To_Node (Self => Self,
        Node_Value => Node_Value);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "SceneTree.change_scene_to_node: " & Status_Of_Call'Image;
      end if;
   end Change_Scene_To_Node;

   Reload_Current_Scene_Bind : Runtime.Method_Cache;

   function Reload_Current_Scene (Self : Godot.SceneTree.SceneTree) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Reload_Current_Scene_Bind, "SceneTree", "reload_current_scene", 166280745,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Reload_Current_Scene;

   procedure Reload_Current_Scene (Self : Godot.SceneTree.SceneTree) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Reload_Current_Scene (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "SceneTree.reload_current_scene: " & Status_Of_Call'Image;
      end if;
   end Reload_Current_Scene;

   Unload_Current_Scene_Bind : Runtime.Method_Cache;

   procedure Unload_Current_Scene (Self : Godot.SceneTree.SceneTree) is
   begin
      Runtime.Call (Unload_Current_Scene_Bind, "SceneTree", "unload_current_scene", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Unload_Current_Scene;

   Set_Multiplayer_Bind : Runtime.Method_Cache;

   procedure Set_Multiplayer
     (Self        : Godot.SceneTree.SceneTree;
      Multiplayer : Godot.MultiplayerAPI.MultiplayerAPI'Class;
      Root_Path   : Godot.NodePath := "") is
      Multiplayer_Argument : aliased constant System.Address := Godot.Handle (Multiplayer);
   begin
      Runtime.Call (Set_Multiplayer_Bind, "SceneTree", "set_multiplayer", 2385607013,
         Runtime.Not_Null (Godot.Handle (Self)), [Multiplayer_Argument'Address, Root_Path.Value.Native'Address],
         System.Null_Address);
   end Set_Multiplayer;

   Get_Multiplayer_Bind : Runtime.Method_Cache;

   function Get_Multiplayer
     (Self     : Godot.SceneTree.SceneTree;
      For_Path : Godot.NodePath := "") return Godot.MultiplayerAPI.MultiplayerAPI'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Multiplayer_Bind, "SceneTree", "get_multiplayer", 3453401404,
         Runtime.Not_Null (Godot.Handle (Self)), [For_Path.Value.Native'Address], Result'Address);
      return Godot.MultiplayerAPI.MultiplayerAPI'Class (Runtime.Wrap (Result, Godot.MultiplayerAPI.MultiplayerAPI'Tag,
         Owned => True));
   end Get_Multiplayer;

   Set_Multiplayer_Poll_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Multiplayer_Poll_Enabled (Self : Godot.SceneTree.SceneTree; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Multiplayer_Poll_Enabled_Bind, "SceneTree", "set_multiplayer_poll_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Multiplayer_Poll_Enabled;

   Is_Multiplayer_Poll_Enabled_Bind : Runtime.Method_Cache;

   function Is_Multiplayer_Poll_Enabled (Self : Godot.SceneTree.SceneTree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Multiplayer_Poll_Enabled_Bind, "SceneTree", "is_multiplayer_poll_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Multiplayer_Poll_Enabled;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Initialize_Callback :
        access procedure
          (Self : in out Extended) := Initialize;
      procedure Initialize_Thunk
        is new Godot.Virtuals.MainLoop.Initialize
          (Extended, Initialize_Callback);
      Physics_Process_Callback :
        access function
          (Self        : in out Extended;
           Delta_Value : Long_Float)
          return Boolean := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.MainLoop.Physics_Process
          (Extended, Physics_Process_Callback);
      Process_Callback :
        access function
          (Self        : in out Extended;
           Delta_Value : Long_Float)
          return Boolean := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.MainLoop.Process
          (Extended, Process_Callback);
      Finalize_Callback :
        access procedure
          (Self : in out Extended) := Finalize;
      procedure Finalize_Thunk
        is new Godot.Virtuals.MainLoop.Finalize
          (Extended, Finalize_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Initialize /= null then
            Shared.Add_Virtual ("_initialize", Initialize_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Shared.Add_Virtual ("_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Shared.Add_Virtual ("_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Finalize /= null then
            Shared.Add_Virtual ("_finalize", Finalize_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("SceneTree", Godot.SceneTree.SceneTree'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.SceneTree;
