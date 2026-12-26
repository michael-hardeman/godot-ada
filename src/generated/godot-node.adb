--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.MultiplayerAPI;
with Godot.Runtime;
with Godot.SceneTree;
with Godot.Tween;
with Godot.Viewport;
with Godot.Virtuals;
with Godot.Window;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;

package body Godot.Node is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Node.Node do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Node'Class is
   begin
      return Node'Class (Runtime.Construct_Object ("Node", Node'Tag));
   end Create;

   Print_Orphan_Nodes_Bind : Runtime.Method_Cache;

   procedure Print_Orphan_Nodes is
   begin
      Runtime.Call (Print_Orphan_Nodes_Bind, "Node", "print_orphan_nodes", 3218959716, System.Null_Address,
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Print_Orphan_Nodes;

   Get_Orphan_Node_Ids_Bind : Runtime.Method_Cache;

   function Get_Orphan_Node_Ids return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Orphan_Node_Ids_Bind, "Node", "get_orphan_node_ids", 2915620761, System.Null_Address,
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Orphan_Node_Ids;

   Add_Sibling_Bind : Runtime.Method_Cache;

   procedure Add_Sibling
     (Self                : Godot.Node.Node;
      Sibling             : Godot.Node.Node'Class;
      Force_Readable_Name : Boolean := False) is
      Sibling_Argument : aliased constant System.Address := Godot.Handle (Sibling);
      Force_Readable_Name_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Force_Readable_Name);
   begin
      Runtime.Call (Add_Sibling_Bind, "Node", "add_sibling", 2570952461, Runtime.Not_Null (Godot.Handle (Self)),
         [Sibling_Argument'Address, Force_Readable_Name_Argument'Address], System.Null_Address);
   end Add_Sibling;

   Set_Name_Bind : Runtime.Method_Cache;

   procedure Set_Name (Self : Godot.Node.Node; Name : Godot.StringName) is
   begin
      Runtime.Call (Set_Name_Bind, "Node", "set_name", 3304788590, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], System.Null_Address);
   end Set_Name;

   Get_Name_Bind : Runtime.Method_Cache;

   function Get_Name (Self : Godot.Node.Node) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Name_Bind, "Node", "get_name", 2002593661, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Name;

   Add_Child_Bind : Runtime.Method_Cache;

   procedure Add_Child
     (Self                : Godot.Node.Node;
      Node_Value          : Godot.Node.Node'Class;
      Force_Readable_Name : Boolean := False;
      Internal            : Godot.Node.InternalMode := Godot.Node.INTERNAL_MODE_DISABLED) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
      Force_Readable_Name_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Force_Readable_Name);
      Internal_Argument : aliased constant Interfaces.Integer_64 := Godot.Node.InternalMode'Enum_Rep (Internal);
   begin
      Runtime.Call (Add_Child_Bind, "Node", "add_child", 3863233950, Runtime.Not_Null (Godot.Handle (Self)),
         [Node_Value_Argument'Address, Force_Readable_Name_Argument'Address, Internal_Argument'Address],
         System.Null_Address);
   end Add_Child;

   Remove_Child_Bind : Runtime.Method_Cache;

   procedure Remove_Child (Self : Godot.Node.Node; Node_Value : Godot.Node.Node'Class) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
   begin
      Runtime.Call (Remove_Child_Bind, "Node", "remove_child", 1078189570, Runtime.Not_Null (Godot.Handle (Self)),
         [Node_Value_Argument'Address], System.Null_Address);
   end Remove_Child;

   Reparent_Bind : Runtime.Method_Cache;

   procedure Reparent
     (Self                  : Godot.Node.Node;
      New_Parent            : Godot.Node.Node'Class;
      Keep_Global_Transform : Boolean := True) is
      New_Parent_Argument : aliased constant System.Address := Godot.Handle (New_Parent);
      Keep_Global_Transform_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep_Global_Transform);
   begin
      Runtime.Call (Reparent_Bind, "Node", "reparent", 3685795103, Runtime.Not_Null (Godot.Handle (Self)),
         [New_Parent_Argument'Address, Keep_Global_Transform_Argument'Address], System.Null_Address);
   end Reparent;

   Get_Child_Count_Bind : Runtime.Method_Cache;

   function Get_Child_Count (Self : Godot.Node.Node; Include_Internal : Boolean := False) return Integer is
      Include_Internal_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Include_Internal);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Child_Count_Bind, "Node", "get_child_count", 894402480,
         Runtime.Not_Null (Godot.Handle (Self)), [Include_Internal_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Child_Count;

   Get_Children_Bind : Runtime.Method_Cache;

   function Get_Children (Self : Godot.Node.Node; Include_Internal : Boolean := False) return Godot.GArray is
      Include_Internal_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Include_Internal);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Children_Bind, "Node", "get_children", 873284517, Runtime.Not_Null (Godot.Handle (Self)),
         [Include_Internal_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Children;

   Get_Child_Bind : Runtime.Method_Cache;

   function Get_Child
     (Self             : Godot.Node.Node;
      Idx              : Integer;
      Include_Internal : Boolean := False) return Godot.Node.Node'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Include_Internal_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Include_Internal);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Child_Bind, "Node", "get_child", 541253412, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address, Include_Internal_Argument'Address], Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Get_Child;

   Has_Node_Bind : Runtime.Method_Cache;

   function Has_Node (Self : Godot.Node.Node; Path : Godot.NodePath) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Node_Bind, "Node", "has_node", 861721659, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Node;

   Get_Node_Bind : Runtime.Method_Cache;

   function Get_Node (Self : Godot.Node.Node; Path : Godot.NodePath) return Godot.Node.Node'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Node_Bind, "Node", "get_node", 2734337346, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Get_Node;

   Get_Node_Or_Null_Bind : Runtime.Method_Cache;

   function Get_Node_Or_Null (Self : Godot.Node.Node; Path : Godot.NodePath) return Godot.Node.Node'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Node_Or_Null_Bind, "Node", "get_node_or_null", 2734337346,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Get_Node_Or_Null;

   Get_Parent_Bind : Runtime.Method_Cache;

   function Get_Parent (Self : Godot.Node.Node) return Godot.Node.Node'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Parent_Bind, "Node", "get_parent", 3160264692, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Get_Parent;

   Find_Child_Bind : Runtime.Method_Cache;

   function Find_Child
     (Self      : Godot.Node.Node;
      Pattern   : Godot.GString;
      Recursive : Boolean := True;
      Owned     : Boolean := True) return Godot.Node.Node'Class is
      Recursive_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Recursive);
      Owned_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Owned);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Find_Child_Bind, "Node", "find_child", 2008217037, Runtime.Not_Null (Godot.Handle (Self)),
         [Pattern.Value.Native'Address, Recursive_Argument'Address, Owned_Argument'Address], Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Find_Child;

   Find_Children_Bind : Runtime.Method_Cache;

   function Find_Children
     (Self       : Godot.Node.Node;
      Pattern    : Godot.GString;
      Type_Value : Godot.GString := "";
      Recursive  : Boolean := True;
      Owned      : Boolean := True) return Godot.GArray is
      Recursive_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Recursive);
      Owned_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Owned);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Find_Children_Bind, "Node", "find_children", 2560337219, Runtime.Not_Null (Godot.Handle (Self)),
         [Pattern.Value.Native'Address, Type_Value.Value.Native'Address, Recursive_Argument'Address,
         Owned_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Find_Children;

   Find_Parent_Bind : Runtime.Method_Cache;

   function Find_Parent (Self : Godot.Node.Node; Pattern : Godot.GString) return Godot.Node.Node'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Find_Parent_Bind, "Node", "find_parent", 1140089439, Runtime.Not_Null (Godot.Handle (Self)),
         [Pattern.Value.Native'Address], Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Find_Parent;

   Has_Node_And_Resource_Bind : Runtime.Method_Cache;

   function Has_Node_And_Resource (Self : Godot.Node.Node; Path : Godot.NodePath) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Node_And_Resource_Bind, "Node", "has_node_and_resource", 861721659,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Node_And_Resource;

   Get_Node_And_Resource_Bind : Runtime.Method_Cache;

   function Get_Node_And_Resource (Self : Godot.Node.Node; Path : Godot.NodePath) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Node_And_Resource_Bind, "Node", "get_node_and_resource", 502563882,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Node_And_Resource;

   Is_Inside_Tree_Bind : Runtime.Method_Cache;

   function Is_Inside_Tree (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Inside_Tree_Bind, "Node", "is_inside_tree", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Inside_Tree;

   Is_Part_Of_Edited_Scene_Bind : Runtime.Method_Cache;

   function Is_Part_Of_Edited_Scene (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Part_Of_Edited_Scene_Bind, "Node", "is_part_of_edited_scene", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Part_Of_Edited_Scene;

   Is_Ancestor_Of_Bind : Runtime.Method_Cache;

   function Is_Ancestor_Of (Self : Godot.Node.Node; Node_Value : Godot.Node.Node'Class) return Boolean is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Ancestor_Of_Bind, "Node", "is_ancestor_of", 3093956946, Runtime.Not_Null (Godot.Handle (Self)),
         [Node_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Ancestor_Of;

   Is_Greater_Than_Bind : Runtime.Method_Cache;

   function Is_Greater_Than (Self : Godot.Node.Node; Node_Value : Godot.Node.Node'Class) return Boolean is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Greater_Than_Bind, "Node", "is_greater_than", 3093956946,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Greater_Than;

   Get_Path_Bind : Runtime.Method_Cache;

   function Get_Path (Self : Godot.Node.Node) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Path_Bind, "Node", "get_path", 4075236667, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Path;

   Get_Path_To_Bind : Runtime.Method_Cache;

   function Get_Path_To
     (Self            : Godot.Node.Node;
      Node_Value      : Godot.Node.Node'Class;
      Use_Unique_Path : Boolean := False) return Godot.NodePath is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
      Use_Unique_Path_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Unique_Path);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Path_To_Bind, "Node", "get_path_to", 498846349, Runtime.Not_Null (Godot.Handle (Self)),
         [Node_Value_Argument'Address, Use_Unique_Path_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Path_To;

   Add_To_Group_Bind : Runtime.Method_Cache;

   procedure Add_To_Group
     (Self       : Godot.Node.Node;
      Group      : Godot.StringName;
      Persistent : Boolean := False) is
      Persistent_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Persistent);
   begin
      Runtime.Call (Add_To_Group_Bind, "Node", "add_to_group", 3683006648, Runtime.Not_Null (Godot.Handle (Self)),
         [Group.Value.Native'Address, Persistent_Argument'Address], System.Null_Address);
   end Add_To_Group;

   Remove_From_Group_Bind : Runtime.Method_Cache;

   procedure Remove_From_Group (Self : Godot.Node.Node; Group : Godot.StringName) is
   begin
      Runtime.Call (Remove_From_Group_Bind, "Node", "remove_from_group", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Group.Value.Native'Address], System.Null_Address);
   end Remove_From_Group;

   Is_In_Group_Bind : Runtime.Method_Cache;

   function Is_In_Group (Self : Godot.Node.Node; Group : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_In_Group_Bind, "Node", "is_in_group", 2619796661, Runtime.Not_Null (Godot.Handle (Self)),
         [Group.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_In_Group;

   Move_Child_Bind : Runtime.Method_Cache;

   procedure Move_Child
     (Self       : Godot.Node.Node;
      Child_Node : Godot.Node.Node'Class;
      To_Index   : Integer) is
      Child_Node_Argument : aliased constant System.Address := Godot.Handle (Child_Node);
      To_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Index);
   begin
      Runtime.Call (Move_Child_Bind, "Node", "move_child", 3315886247, Runtime.Not_Null (Godot.Handle (Self)),
         [Child_Node_Argument'Address, To_Index_Argument'Address], System.Null_Address);
   end Move_Child;

   Get_Groups_Bind : Runtime.Method_Cache;

   function Get_Groups (Self : Godot.Node.Node) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Groups_Bind, "Node", "get_groups", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Groups;

   Set_Owner_Bind : Runtime.Method_Cache;

   procedure Set_Owner (Self : Godot.Node.Node; Owner : Godot.Node.Node'Class) is
      Owner_Argument : aliased constant System.Address := Godot.Handle (Owner);
   begin
      Runtime.Call (Set_Owner_Bind, "Node", "set_owner", 1078189570, Runtime.Not_Null (Godot.Handle (Self)),
         [Owner_Argument'Address], System.Null_Address);
   end Set_Owner;

   Get_Owner_Bind : Runtime.Method_Cache;

   function Get_Owner (Self : Godot.Node.Node) return Godot.Node.Node'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Owner_Bind, "Node", "get_owner", 3160264692, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Get_Owner;

   Get_Index_Bind : Runtime.Method_Cache;

   function Get_Index (Self : Godot.Node.Node; Include_Internal : Boolean := False) return Integer is
      Include_Internal_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Include_Internal);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Index_Bind, "Node", "get_index", 894402480, Runtime.Not_Null (Godot.Handle (Self)),
         [Include_Internal_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Index;

   Print_Tree_Bind : Runtime.Method_Cache;

   procedure Print_Tree (Self : Godot.Node.Node) is
   begin
      Runtime.Call (Print_Tree_Bind, "Node", "print_tree", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Print_Tree;

   Print_Tree_Pretty_Bind : Runtime.Method_Cache;

   procedure Print_Tree_Pretty (Self : Godot.Node.Node) is
   begin
      Runtime.Call (Print_Tree_Pretty_Bind, "Node", "print_tree_pretty", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Print_Tree_Pretty;

   Get_Tree_String_Bind : Runtime.Method_Cache;

   function Get_Tree_String (Self : Godot.Node.Node) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Tree_String_Bind, "Node", "get_tree_string", 2841200299,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Tree_String;

   Get_Tree_String_Pretty_Bind : Runtime.Method_Cache;

   function Get_Tree_String_Pretty (Self : Godot.Node.Node) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Tree_String_Pretty_Bind, "Node", "get_tree_string_pretty", 2841200299,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Tree_String_Pretty;

   Set_Scene_File_Path_Bind : Runtime.Method_Cache;

   procedure Set_Scene_File_Path (Self : Godot.Node.Node; Scene_File_Path : Godot.GString) is
   begin
      Runtime.Call (Set_Scene_File_Path_Bind, "Node", "set_scene_file_path", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Scene_File_Path.Value.Native'Address], System.Null_Address);
   end Set_Scene_File_Path;

   Get_Scene_File_Path_Bind : Runtime.Method_Cache;

   function Get_Scene_File_Path (Self : Godot.Node.Node) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Scene_File_Path_Bind, "Node", "get_scene_file_path", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Scene_File_Path;

   Propagate_Notification_Bind : Runtime.Method_Cache;

   procedure Propagate_Notification (Self : Godot.Node.Node; What : Integer) is
      What_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (What);
   begin
      Runtime.Call (Propagate_Notification_Bind, "Node", "propagate_notification", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [What_Argument'Address], System.Null_Address);
   end Propagate_Notification;

   Propagate_Call_Bind : Runtime.Method_Cache;

   procedure Propagate_Call
     (Self         : Godot.Node.Node;
      Method       : Godot.StringName;
      Args         : Godot.GArray := Godot.Empty;
      Parent_First : Boolean := False) is
      Parent_First_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Parent_First);
   begin
      Runtime.Call (Propagate_Call_Bind, "Node", "propagate_call", 1871007965, Runtime.Not_Null (Godot.Handle (Self)),
         [Method.Value.Native'Address, Args.Value.Native'Address, Parent_First_Argument'Address], System.Null_Address);
   end Propagate_Call;

   Set_Physics_Process_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Process (Self : Godot.Node.Node; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Physics_Process_Bind, "Node", "set_physics_process", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Physics_Process;

   Get_Physics_Process_Delta_Time_Bind : Runtime.Method_Cache;

   function Get_Physics_Process_Delta_Time (Self : Godot.Node.Node) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Physics_Process_Delta_Time_Bind, "Node", "get_physics_process_delta_time", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Physics_Process_Delta_Time;

   Is_Physics_Processing_Bind : Runtime.Method_Cache;

   function Is_Physics_Processing (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Physics_Processing_Bind, "Node", "is_physics_processing", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Physics_Processing;

   Get_Process_Delta_Time_Bind : Runtime.Method_Cache;

   function Get_Process_Delta_Time (Self : Godot.Node.Node) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Process_Delta_Time_Bind, "Node", "get_process_delta_time", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Process_Delta_Time;

   Set_Process_Bind : Runtime.Method_Cache;

   procedure Set_Process (Self : Godot.Node.Node; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Process_Bind, "Node", "set_process", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Process;

   Set_Process_Priority_Bind : Runtime.Method_Cache;

   procedure Set_Process_Priority (Self : Godot.Node.Node; Priority : Integer) is
      Priority_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Priority);
   begin
      Runtime.Call (Set_Process_Priority_Bind, "Node", "set_process_priority", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Priority_Argument'Address], System.Null_Address);
   end Set_Process_Priority;

   Get_Process_Priority_Bind : Runtime.Method_Cache;

   function Get_Process_Priority (Self : Godot.Node.Node) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Process_Priority_Bind, "Node", "get_process_priority", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Process_Priority;

   Set_Physics_Process_Priority_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Process_Priority (Self : Godot.Node.Node; Priority : Integer) is
      Priority_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Priority);
   begin
      Runtime.Call (Set_Physics_Process_Priority_Bind, "Node", "set_physics_process_priority", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Priority_Argument'Address], System.Null_Address);
   end Set_Physics_Process_Priority;

   Get_Physics_Process_Priority_Bind : Runtime.Method_Cache;

   function Get_Physics_Process_Priority (Self : Godot.Node.Node) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Physics_Process_Priority_Bind, "Node", "get_physics_process_priority", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Physics_Process_Priority;

   Is_Processing_Bind : Runtime.Method_Cache;

   function Is_Processing (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Processing_Bind, "Node", "is_processing", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Processing;

   Set_Process_Input_Bind : Runtime.Method_Cache;

   procedure Set_Process_Input (Self : Godot.Node.Node; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Process_Input_Bind, "Node", "set_process_input", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Process_Input;

   Is_Processing_Input_Bind : Runtime.Method_Cache;

   function Is_Processing_Input (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Processing_Input_Bind, "Node", "is_processing_input", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Processing_Input;

   Set_Process_Shortcut_Input_Bind : Runtime.Method_Cache;

   procedure Set_Process_Shortcut_Input (Self : Godot.Node.Node; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Process_Shortcut_Input_Bind, "Node", "set_process_shortcut_input", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Process_Shortcut_Input;

   Is_Processing_Shortcut_Input_Bind : Runtime.Method_Cache;

   function Is_Processing_Shortcut_Input (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Processing_Shortcut_Input_Bind, "Node", "is_processing_shortcut_input", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Processing_Shortcut_Input;

   Set_Process_Unhandled_Input_Bind : Runtime.Method_Cache;

   procedure Set_Process_Unhandled_Input (Self : Godot.Node.Node; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Process_Unhandled_Input_Bind, "Node", "set_process_unhandled_input", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Process_Unhandled_Input;

   Is_Processing_Unhandled_Input_Bind : Runtime.Method_Cache;

   function Is_Processing_Unhandled_Input (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Processing_Unhandled_Input_Bind, "Node", "is_processing_unhandled_input", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Processing_Unhandled_Input;

   Set_Process_Unhandled_Key_Input_Bind : Runtime.Method_Cache;

   procedure Set_Process_Unhandled_Key_Input (Self : Godot.Node.Node; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Process_Unhandled_Key_Input_Bind, "Node", "set_process_unhandled_key_input", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Process_Unhandled_Key_Input;

   Is_Processing_Unhandled_Key_Input_Bind : Runtime.Method_Cache;

   function Is_Processing_Unhandled_Key_Input (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Processing_Unhandled_Key_Input_Bind, "Node", "is_processing_unhandled_key_input", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Processing_Unhandled_Key_Input;

   Set_Process_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Process_Mode (Self : Godot.Node.Node; Mode : Godot.Node.ProcessMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Node.ProcessMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Process_Mode_Bind, "Node", "set_process_mode", 1841290486,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Process_Mode;

   Get_Process_Mode_Bind : Runtime.Method_Cache;

   function Get_Process_Mode (Self : Godot.Node.Node) return Godot.Node.ProcessMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Process_Mode_Bind, "Node", "get_process_mode", 739966102,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node.ProcessMode'Enum_Val (Result);
   end Get_Process_Mode;

   Can_Process_Bind : Runtime.Method_Cache;

   function Can_Process (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Can_Process_Bind, "Node", "can_process", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Can_Process;

   Set_Process_Thread_Group_Bind : Runtime.Method_Cache;

   procedure Set_Process_Thread_Group (Self : Godot.Node.Node; Mode : Godot.Node.ProcessThreadGroup) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Node.ProcessThreadGroup'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Process_Thread_Group_Bind, "Node", "set_process_thread_group", 2275442745,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Process_Thread_Group;

   Get_Process_Thread_Group_Bind : Runtime.Method_Cache;

   function Get_Process_Thread_Group (Self : Godot.Node.Node) return Godot.Node.ProcessThreadGroup is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Process_Thread_Group_Bind, "Node", "get_process_thread_group", 1866404740,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node.ProcessThreadGroup'Enum_Val (Result);
   end Get_Process_Thread_Group;

   Set_Process_Thread_Messages_Bind : Runtime.Method_Cache;

   procedure Set_Process_Thread_Messages (Self : Godot.Node.Node; Flags : Godot.Node.ProcessThreadMessages) is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
   begin
      Runtime.Call (Set_Process_Thread_Messages_Bind, "Node", "set_process_thread_messages", 1357280998,
         Runtime.Not_Null (Godot.Handle (Self)), [Flags_Argument'Address], System.Null_Address);
   end Set_Process_Thread_Messages;

   Get_Process_Thread_Messages_Bind : Runtime.Method_Cache;

   function Get_Process_Thread_Messages (Self : Godot.Node.Node) return Godot.Node.ProcessThreadMessages is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Process_Thread_Messages_Bind, "Node", "get_process_thread_messages", 4228993612,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node.ProcessThreadMessages (Runtime.To_Unsigned_64 (Result));
   end Get_Process_Thread_Messages;

   Set_Process_Thread_Group_Order_Bind : Runtime.Method_Cache;

   procedure Set_Process_Thread_Group_Order (Self : Godot.Node.Node; Order : Integer) is
      Order_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Order);
   begin
      Runtime.Call (Set_Process_Thread_Group_Order_Bind, "Node", "set_process_thread_group_order", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Order_Argument'Address], System.Null_Address);
   end Set_Process_Thread_Group_Order;

   Get_Process_Thread_Group_Order_Bind : Runtime.Method_Cache;

   function Get_Process_Thread_Group_Order (Self : Godot.Node.Node) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Process_Thread_Group_Order_Bind, "Node", "get_process_thread_group_order", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Process_Thread_Group_Order;

   Queue_Accessibility_Update_Bind : Runtime.Method_Cache;

   procedure Queue_Accessibility_Update (Self : Godot.Node.Node) is
   begin
      Runtime.Call (Queue_Accessibility_Update_Bind, "Node", "queue_accessibility_update", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Queue_Accessibility_Update;

   Get_Accessibility_Element_Bind : Runtime.Method_Cache;

   function Get_Accessibility_Element (Self : Godot.Node.Node) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Accessibility_Element_Bind, "Node", "get_accessibility_element", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Accessibility_Element;

   Set_Display_Folded_Bind : Runtime.Method_Cache;

   procedure Set_Display_Folded (Self : Godot.Node.Node; Fold : Boolean) is
      Fold_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Fold);
   begin
      Runtime.Call (Set_Display_Folded_Bind, "Node", "set_display_folded", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Fold_Argument'Address], System.Null_Address);
   end Set_Display_Folded;

   Is_Displayed_Folded_Bind : Runtime.Method_Cache;

   function Is_Displayed_Folded (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Displayed_Folded_Bind, "Node", "is_displayed_folded", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Displayed_Folded;

   Set_Process_Internal_Bind : Runtime.Method_Cache;

   procedure Set_Process_Internal (Self : Godot.Node.Node; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Process_Internal_Bind, "Node", "set_process_internal", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Process_Internal;

   Is_Processing_Internal_Bind : Runtime.Method_Cache;

   function Is_Processing_Internal (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Processing_Internal_Bind, "Node", "is_processing_internal", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Processing_Internal;

   Set_Physics_Process_Internal_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Process_Internal (Self : Godot.Node.Node; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Physics_Process_Internal_Bind, "Node", "set_physics_process_internal", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Physics_Process_Internal;

   Is_Physics_Processing_Internal_Bind : Runtime.Method_Cache;

   function Is_Physics_Processing_Internal (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Physics_Processing_Internal_Bind, "Node", "is_physics_processing_internal", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Physics_Processing_Internal;

   Set_Physics_Interpolation_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Interpolation_Mode (Self : Godot.Node.Node; Mode : Godot.Node.PhysicsInterpolationMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Node.PhysicsInterpolationMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Physics_Interpolation_Mode_Bind, "Node", "set_physics_interpolation_mode", 3202404928,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Physics_Interpolation_Mode;

   Get_Physics_Interpolation_Mode_Bind : Runtime.Method_Cache;

   function Get_Physics_Interpolation_Mode (Self : Godot.Node.Node) return Godot.Node.PhysicsInterpolationMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Physics_Interpolation_Mode_Bind, "Node", "get_physics_interpolation_mode", 2920385216,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node.PhysicsInterpolationMode'Enum_Val (Result);
   end Get_Physics_Interpolation_Mode;

   Is_Physics_Interpolated_Bind : Runtime.Method_Cache;

   function Is_Physics_Interpolated (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Physics_Interpolated_Bind, "Node", "is_physics_interpolated", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Physics_Interpolated;

   Is_Physics_Interpolated_And_Enabled_Bind : Runtime.Method_Cache;

   function Is_Physics_Interpolated_And_Enabled (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Physics_Interpolated_And_Enabled_Bind, "Node", "is_physics_interpolated_and_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Physics_Interpolated_And_Enabled;

   Reset_Physics_Interpolation_Bind : Runtime.Method_Cache;

   procedure Reset_Physics_Interpolation (Self : Godot.Node.Node) is
   begin
      Runtime.Call (Reset_Physics_Interpolation_Bind, "Node", "reset_physics_interpolation", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reset_Physics_Interpolation;

   Set_Auto_Translate_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Translate_Mode (Self : Godot.Node.Node; Mode : Godot.Node.AutoTranslateMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Node.AutoTranslateMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Auto_Translate_Mode_Bind, "Node", "set_auto_translate_mode", 776149714,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Auto_Translate_Mode;

   Get_Auto_Translate_Mode_Bind : Runtime.Method_Cache;

   function Get_Auto_Translate_Mode (Self : Godot.Node.Node) return Godot.Node.AutoTranslateMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Auto_Translate_Mode_Bind, "Node", "get_auto_translate_mode", 2498906432,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node.AutoTranslateMode'Enum_Val (Result);
   end Get_Auto_Translate_Mode;

   Can_Auto_Translate_Bind : Runtime.Method_Cache;

   function Can_Auto_Translate (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Can_Auto_Translate_Bind, "Node", "can_auto_translate", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Can_Auto_Translate;

   Set_Translation_Domain_Inherited_Bind : Runtime.Method_Cache;

   procedure Set_Translation_Domain_Inherited (Self : Godot.Node.Node) is
   begin
      Runtime.Call (Set_Translation_Domain_Inherited_Bind, "Node", "set_translation_domain_inherited", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Set_Translation_Domain_Inherited;

   Get_Window_Bind : Runtime.Method_Cache;

   function Get_Window (Self : Godot.Node.Node) return Godot.Window.Window'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Window_Bind, "Node", "get_window", 1757182445, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Window.Window'Class (Runtime.Wrap (Result, Godot.Window.Window'Tag, Owned => False));
   end Get_Window;

   Get_Last_Exclusive_Window_Bind : Runtime.Method_Cache;

   function Get_Last_Exclusive_Window (Self : Godot.Node.Node) return Godot.Window.Window'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Last_Exclusive_Window_Bind, "Node", "get_last_exclusive_window", 1757182445,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Window.Window'Class (Runtime.Wrap (Result, Godot.Window.Window'Tag, Owned => False));
   end Get_Last_Exclusive_Window;

   Get_Tree_Bind : Runtime.Method_Cache;

   function Get_Tree (Self : Godot.Node.Node) return Godot.SceneTree.SceneTree'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Tree_Bind, "Node", "get_tree", 2958820483, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.SceneTree.SceneTree'Class (Runtime.Wrap (Result, Godot.SceneTree.SceneTree'Tag, Owned => False));
   end Get_Tree;

   Create_Tween_Bind : Runtime.Method_Cache;

   function Create_Tween (Self : Godot.Node.Node) return Godot.Tween.Tween'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Tween_Bind, "Node", "create_tween", 3426978995, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Tween.Tween'Class (Runtime.Wrap (Result, Godot.Tween.Tween'Tag, Owned => True));
   end Create_Tween;

   Duplicate_Bind : Runtime.Method_Cache;

   function Duplicate (Self : Godot.Node.Node; Flags : Integer := 15) return Godot.Node.Node'Class is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Flags);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Duplicate_Bind, "Node", "duplicate", 3511555459, Runtime.Not_Null (Godot.Handle (Self)),
         [Flags_Argument'Address], Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Duplicate;

   Replace_By_Bind : Runtime.Method_Cache;

   procedure Replace_By
     (Self        : Godot.Node.Node;
      Node_Value  : Godot.Node.Node'Class;
      Keep_Groups : Boolean := False) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
      Keep_Groups_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep_Groups);
   begin
      Runtime.Call (Replace_By_Bind, "Node", "replace_by", 2570952461, Runtime.Not_Null (Godot.Handle (Self)),
         [Node_Value_Argument'Address, Keep_Groups_Argument'Address], System.Null_Address);
   end Replace_By;

   Set_Scene_Instance_Load_Placeholder_Bind : Runtime.Method_Cache;

   procedure Set_Scene_Instance_Load_Placeholder (Self : Godot.Node.Node; Load_Placeholder : Boolean) is
      Load_Placeholder_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Load_Placeholder);
   begin
      Runtime.Call (Set_Scene_Instance_Load_Placeholder_Bind, "Node", "set_scene_instance_load_placeholder",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Load_Placeholder_Argument'Address], System.Null_Address);
   end Set_Scene_Instance_Load_Placeholder;

   Get_Scene_Instance_Load_Placeholder_Bind : Runtime.Method_Cache;

   function Get_Scene_Instance_Load_Placeholder (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Scene_Instance_Load_Placeholder_Bind, "Node", "get_scene_instance_load_placeholder", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Scene_Instance_Load_Placeholder;

   Set_Editable_Instance_Bind : Runtime.Method_Cache;

   procedure Set_Editable_Instance
     (Self        : Godot.Node.Node;
      Node_Value  : Godot.Node.Node'Class;
      Is_Editable : Boolean) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
      Is_Editable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Editable);
   begin
      Runtime.Call (Set_Editable_Instance_Bind, "Node", "set_editable_instance", 2731852923,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Value_Argument'Address, Is_Editable_Argument'Address],
         System.Null_Address);
   end Set_Editable_Instance;

   Is_Editable_Instance_Bind : Runtime.Method_Cache;

   function Is_Editable_Instance (Self : Godot.Node.Node; Node_Value : Godot.Node.Node'Class) return Boolean is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Editable_Instance_Bind, "Node", "is_editable_instance", 3093956946,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Editable_Instance;

   Get_Viewport_Bind : Runtime.Method_Cache;

   function Get_Viewport (Self : Godot.Node.Node) return Godot.Viewport.Viewport'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Viewport_Bind, "Node", "get_viewport", 3596683776, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Viewport.Viewport'Class (Runtime.Wrap (Result, Godot.Viewport.Viewport'Tag, Owned => False));
   end Get_Viewport;

   Queue_Free_Bind : Runtime.Method_Cache;

   procedure Queue_Free (Self : Godot.Node.Node) is
   begin
      Runtime.Call (Queue_Free_Bind, "Node", "queue_free", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Queue_Free;

   Request_Ready_Bind : Runtime.Method_Cache;

   procedure Request_Ready (Self : Godot.Node.Node) is
   begin
      Runtime.Call (Request_Ready_Bind, "Node", "request_ready", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Request_Ready;

   Is_Node_Ready_Bind : Runtime.Method_Cache;

   function Is_Node_Ready (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Node_Ready_Bind, "Node", "is_node_ready", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Node_Ready;

   Set_Multiplayer_Authority_Bind : Runtime.Method_Cache;

   procedure Set_Multiplayer_Authority
     (Self      : Godot.Node.Node;
      Id        : Integer;
      Recursive : Boolean := True) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Recursive_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Recursive);
   begin
      Runtime.Call (Set_Multiplayer_Authority_Bind, "Node", "set_multiplayer_authority", 972357352,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Recursive_Argument'Address],
         System.Null_Address);
   end Set_Multiplayer_Authority;

   Get_Multiplayer_Authority_Bind : Runtime.Method_Cache;

   function Get_Multiplayer_Authority (Self : Godot.Node.Node) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Multiplayer_Authority_Bind, "Node", "get_multiplayer_authority", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Multiplayer_Authority;

   Is_Multiplayer_Authority_Bind : Runtime.Method_Cache;

   function Is_Multiplayer_Authority (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Multiplayer_Authority_Bind, "Node", "is_multiplayer_authority", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Multiplayer_Authority;

   Get_Multiplayer_Bind : Runtime.Method_Cache;

   function Get_Multiplayer (Self : Godot.Node.Node) return Godot.MultiplayerAPI.MultiplayerAPI'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Multiplayer_Bind, "Node", "get_multiplayer", 406750475,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.MultiplayerAPI.MultiplayerAPI'Class (Runtime.Wrap (Result, Godot.MultiplayerAPI.MultiplayerAPI'Tag,
         Owned => True));
   end Get_Multiplayer;

   Rpc_Config_Bind : Runtime.Method_Cache;

   procedure Rpc_Config
     (Self   : Godot.Node.Node;
      Method : Godot.StringName;
      Config : Godot.Variant) is
   begin
      Runtime.Call (Rpc_Config_Bind, "Node", "rpc_config", 3776071444, Runtime.Not_Null (Godot.Handle (Self)),
         [Method.Value.Native'Address, Config.Value.Native'Address], System.Null_Address);
   end Rpc_Config;

   Get_Node_Rpc_Config_Bind : Runtime.Method_Cache;

   function Get_Node_Rpc_Config (Self : Godot.Node.Node) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Node_Rpc_Config_Bind, "Node", "get_node_rpc_config", 1214101251,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Node_Rpc_Config;

   Set_Editor_Description_Bind : Runtime.Method_Cache;

   procedure Set_Editor_Description (Self : Godot.Node.Node; Editor_Description : Godot.GString) is
   begin
      Runtime.Call (Set_Editor_Description_Bind, "Node", "set_editor_description", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Editor_Description.Value.Native'Address], System.Null_Address);
   end Set_Editor_Description;

   Get_Editor_Description_Bind : Runtime.Method_Cache;

   function Get_Editor_Description (Self : Godot.Node.Node) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Editor_Description_Bind, "Node", "get_editor_description", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Editor_Description;

   Set_Unique_Name_In_Owner_Bind : Runtime.Method_Cache;

   procedure Set_Unique_Name_In_Owner (Self : Godot.Node.Node; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Unique_Name_In_Owner_Bind, "Node", "set_unique_name_in_owner", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Unique_Name_In_Owner;

   Is_Unique_Name_In_Owner_Bind : Runtime.Method_Cache;

   function Is_Unique_Name_In_Owner (Self : Godot.Node.Node) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Unique_Name_In_Owner_Bind, "Node", "is_unique_name_in_owner", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Unique_Name_In_Owner;

   Atr_Bind : Runtime.Method_Cache;

   function Atr
     (Self    : Godot.Node.Node;
      Message : Godot.GString;
      Context : Godot.StringName := "") return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Atr_Bind, "Node", "atr", 3344478075, Runtime.Not_Null (Godot.Handle (Self)),
         [Message.Value.Native'Address, Context.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Atr;

   Atr_N_Bind : Runtime.Method_Cache;

   function Atr_N
     (Self           : Godot.Node.Node;
      Message        : Godot.GString;
      Plural_Message : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := "") return Godot.GString is
      N_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (N);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Atr_N_Bind, "Node", "atr_n", 259354841, Runtime.Not_Null (Godot.Handle (Self)),
         [Message.Value.Native'Address, Plural_Message.Value.Native'Address, N_Argument'Address,
         Context.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Atr_N;

   Rpc_Bind : Runtime.Method_Cache;

   function Rpc
     (Self      : Godot.Node.Node;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Global_Scope.Error is
      Variants : constant Godot.Variant_Array := Godot.Variant_Array'[Godot.To_Variant (Method)] & Arguments;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Vararg (Rpc_Bind, "Node", "rpc", 4047867050, Runtime.Not_Null (Godot.Handle (Self)),
         Godot.Addresses (Variants), Result.Value.Native'Address);
      return Godot.Global_Scope.Error'Enum_Val (Godot.To_Integer (Result));
   end Rpc;

   procedure Rpc
     (Self      : Godot.Node.Node;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Rpc (Self => Self, Method => Method,
        Arguments => Arguments);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Node.rpc: " & Status_Of_Call'Image;
      end if;
   end Rpc;

   Rpc_Id_Bind : Runtime.Method_Cache;

   function Rpc_Id
     (Self      : Godot.Node.Node;
      Peer_Id   : Long_Long_Integer;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Global_Scope.Error is
      Variants : constant Godot.Variant_Array :=
        Godot.Variant_Array'[Godot.To_Variant (Long_Long_Integer (Interfaces.Integer_64 (Peer_Id))),
        Godot.To_Variant (Method)] & Arguments;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Vararg (Rpc_Id_Bind, "Node", "rpc_id", 361499283, Runtime.Not_Null (Godot.Handle (Self)),
         Godot.Addresses (Variants), Result.Value.Native'Address);
      return Godot.Global_Scope.Error'Enum_Val (Godot.To_Integer (Result));
   end Rpc_Id;

   procedure Rpc_Id
     (Self      : Godot.Node.Node;
      Peer_Id   : Long_Long_Integer;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Rpc_Id (Self => Self, Peer_Id => Peer_Id, Method => Method,
        Arguments => Arguments);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Node.rpc_id: " & Status_Of_Call'Image;
      end if;
   end Rpc_Id;

   Update_Configuration_Warnings_Bind : Runtime.Method_Cache;

   procedure Update_Configuration_Warnings (Self : Godot.Node.Node) is
   begin
      Runtime.Call (Update_Configuration_Warnings_Bind, "Node", "update_configuration_warnings", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Update_Configuration_Warnings;

   Call_Deferred_Thread_Group_Bind : Runtime.Method_Cache;

   function Call_Deferred_Thread_Group
     (Self      : Godot.Node.Node;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant is
      Variants : constant Godot.Variant_Array := Godot.Variant_Array'[Godot.To_Variant (Method)] & Arguments;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Vararg (Call_Deferred_Thread_Group_Bind, "Node", "call_deferred_thread_group", 3400424181,
         Runtime.Not_Null (Godot.Handle (Self)), Godot.Addresses (Variants), Result.Value.Native'Address);
      return Result;
   end Call_Deferred_Thread_Group;

   Set_Deferred_Thread_Group_Bind : Runtime.Method_Cache;

   procedure Set_Deferred_Thread_Group
     (Self     : Godot.Node.Node;
      Property : Godot.StringName;
      Value    : Godot.Variant) is
   begin
      Runtime.Call (Set_Deferred_Thread_Group_Bind, "Node", "set_deferred_thread_group", 3776071444,
         Runtime.Not_Null (Godot.Handle (Self)), [Property.Value.Native'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Set_Deferred_Thread_Group;

   Notify_Deferred_Thread_Group_Bind : Runtime.Method_Cache;

   procedure Notify_Deferred_Thread_Group (Self : Godot.Node.Node; What : Integer) is
      What_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (What);
   begin
      Runtime.Call (Notify_Deferred_Thread_Group_Bind, "Node", "notify_deferred_thread_group", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [What_Argument'Address], System.Null_Address);
   end Notify_Deferred_Thread_Group;

   Call_Thread_Safe_Bind : Runtime.Method_Cache;

   function Call_Thread_Safe
     (Self      : Godot.Node.Node;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant is
      Variants : constant Godot.Variant_Array := Godot.Variant_Array'[Godot.To_Variant (Method)] & Arguments;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Vararg (Call_Thread_Safe_Bind, "Node", "call_thread_safe", 3400424181,
         Runtime.Not_Null (Godot.Handle (Self)), Godot.Addresses (Variants), Result.Value.Native'Address);
      return Result;
   end Call_Thread_Safe;

   Set_Thread_Safe_Bind : Runtime.Method_Cache;

   procedure Set_Thread_Safe
     (Self     : Godot.Node.Node;
      Property : Godot.StringName;
      Value    : Godot.Variant) is
   begin
      Runtime.Call (Set_Thread_Safe_Bind, "Node", "set_thread_safe", 3776071444,
         Runtime.Not_Null (Godot.Handle (Self)), [Property.Value.Native'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Set_Thread_Safe;

   Notify_Thread_Safe_Bind : Runtime.Method_Cache;

   procedure Notify_Thread_Safe (Self : Godot.Node.Node; What : Integer) is
      What_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (What);
   begin
      Runtime.Call (Notify_Thread_Safe_Bind, "Node", "notify_thread_safe", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [What_Argument'Address], System.Null_Address);
   end Notify_Thread_Safe;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "Node", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Node", Godot.Node.Node'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Node;
