--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.AnimationNode;
with Godot.Virtuals.Resource;

package body Godot.AnimationNodeBlendSpace2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AnimationNodeBlendSpace2D'Class is
   begin
      return AnimationNodeBlendSpace2D'Class (Runtime.Construct_Object ("AnimationNodeBlendSpace2D",
        AnimationNodeBlendSpace2D'Tag));
   end Create;

   Add_Blend_Point_Bind : Runtime.Method_Cache;

   procedure Add_Blend_Point
     (Self     : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Node     : Godot.AnimationRootNode.AnimationRootNode'Class;
      Pos      : Godot.Vector2;
      At_Index : Integer := -1;
      Name     : Godot.StringName := "") is
      Node_Argument : aliased constant System.Address := Godot.Handle (Node);
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      At_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Index);
   begin
      Runtime.Call (Add_Blend_Point_Bind, "AnimationNodeBlendSpace2D", "add_blend_point", 768750458,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Argument'Address, Pos_Argument'Address,
         At_Index_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Add_Blend_Point;

   Set_Blend_Point_Position_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Point_Position
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer;
      Pos   : Godot.Vector2) is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
   begin
      Runtime.Call (Set_Blend_Point_Position_Bind, "AnimationNodeBlendSpace2D", "set_blend_point_position", 163021252,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address, Pos_Argument'Address], System.Null_Address);
   end Set_Blend_Point_Position;

   Get_Blend_Point_Position_Bind : Runtime.Method_Cache;

   function Get_Blend_Point_Position
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer) return Godot.Vector2 is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Blend_Point_Position_Bind, "AnimationNodeBlendSpace2D", "get_blend_point_position",
         2299179447, Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address], Result'Address);
      return Result;
   end Get_Blend_Point_Position;

   Set_Blend_Point_Node_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Point_Node
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer;
      Node  : Godot.AnimationRootNode.AnimationRootNode'Class) is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
      Node_Argument : aliased constant System.Address := Godot.Handle (Node);
   begin
      Runtime.Call (Set_Blend_Point_Node_Bind, "AnimationNodeBlendSpace2D", "set_blend_point_node", 4240341528,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address, Node_Argument'Address], System.Null_Address);
   end Set_Blend_Point_Node;

   Get_Blend_Point_Node_Bind : Runtime.Method_Cache;

   function Get_Blend_Point_Node
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer) return Godot.AnimationRootNode.AnimationRootNode'Class is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Blend_Point_Node_Bind, "AnimationNodeBlendSpace2D", "get_blend_point_node", 665599029,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address], Result'Address);
      return Godot.AnimationRootNode.AnimationRootNode'Class (Runtime.Wrap (Result,
         Godot.AnimationRootNode.AnimationRootNode'Tag, Owned => True));
   end Get_Blend_Point_Node;

   Set_Blend_Point_Name_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Point_Name
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer;
      Name  : Godot.StringName) is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
   begin
      Runtime.Call (Set_Blend_Point_Name_Bind, "AnimationNodeBlendSpace2D", "set_blend_point_name", 3780747571,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address, Name.Value.Native'Address],
         System.Null_Address);
   end Set_Blend_Point_Name;

   Get_Blend_Point_Name_Bind : Runtime.Method_Cache;

   function Get_Blend_Point_Name
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer) return Godot.StringName is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Blend_Point_Name_Bind, "AnimationNodeBlendSpace2D", "get_blend_point_name", 659327637,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Blend_Point_Name;

   Find_Blend_Point_By_Name_Bind : Runtime.Method_Cache;

   function Find_Blend_Point_By_Name
     (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Name : Godot.StringName) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Find_Blend_Point_By_Name_Bind, "AnimationNodeBlendSpace2D", "find_blend_point_by_name",
         2458036349, Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Find_Blend_Point_By_Name;

   Remove_Blend_Point_Bind : Runtime.Method_Cache;

   procedure Remove_Blend_Point (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Point : Integer) is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
   begin
      Runtime.Call (Remove_Blend_Point_Bind, "AnimationNodeBlendSpace2D", "remove_blend_point", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address], System.Null_Address);
   end Remove_Blend_Point;

   Get_Blend_Point_Count_Bind : Runtime.Method_Cache;

   function Get_Blend_Point_Count (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Blend_Point_Count_Bind, "AnimationNodeBlendSpace2D", "get_blend_point_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Blend_Point_Count;

   Reorder_Blend_Point_Bind : Runtime.Method_Cache;

   procedure Reorder_Blend_Point
     (Self       : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      From_Index : Integer;
      To_Index   : Integer) is
      From_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Index);
      To_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Index);
   begin
      Runtime.Call (Reorder_Blend_Point_Bind, "AnimationNodeBlendSpace2D", "reorder_blend_point", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Index_Argument'Address, To_Index_Argument'Address],
         System.Null_Address);
   end Reorder_Blend_Point;

   Add_Triangle_Bind : Runtime.Method_Cache;

   procedure Add_Triangle
     (Self     : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      X        : Integer;
      Y        : Integer;
      Z        : Integer;
      At_Index : Integer := -1) is
      X_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (X);
      Y_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Y);
      Z_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Z);
      At_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Index);
   begin
      Runtime.Call (Add_Triangle_Bind, "AnimationNodeBlendSpace2D", "add_triangle", 753017335,
         Runtime.Not_Null (Godot.Handle (Self)), [X_Argument'Address, Y_Argument'Address, Z_Argument'Address,
         At_Index_Argument'Address], System.Null_Address);
   end Add_Triangle;

   Get_Triangle_Point_Bind : Runtime.Method_Cache;

   function Get_Triangle_Point
     (Self     : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Triangle : Integer;
      Point    : Integer) return Integer is
      Triangle_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Triangle);
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Triangle_Point_Bind, "AnimationNodeBlendSpace2D", "get_triangle_point", 50157827,
         Runtime.Not_Null (Godot.Handle (Self)), [Triangle_Argument'Address, Point_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Triangle_Point;

   Remove_Triangle_Bind : Runtime.Method_Cache;

   procedure Remove_Triangle (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Triangle : Integer) is
      Triangle_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Triangle);
   begin
      Runtime.Call (Remove_Triangle_Bind, "AnimationNodeBlendSpace2D", "remove_triangle", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Triangle_Argument'Address], System.Null_Address);
   end Remove_Triangle;

   Get_Triangle_Count_Bind : Runtime.Method_Cache;

   function Get_Triangle_Count (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Triangle_Count_Bind, "AnimationNodeBlendSpace2D", "get_triangle_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Triangle_Count;

   Set_Min_Space_Bind : Runtime.Method_Cache;

   procedure Set_Min_Space
     (Self      : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Min_Space : Godot.Vector2) is
      Min_Space_Argument : aliased constant Godot.Vector2 := Min_Space;
   begin
      Runtime.Call (Set_Min_Space_Bind, "AnimationNodeBlendSpace2D", "set_min_space", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Min_Space_Argument'Address], System.Null_Address);
   end Set_Min_Space;

   Get_Min_Space_Bind : Runtime.Method_Cache;

   function Get_Min_Space (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Min_Space_Bind, "AnimationNodeBlendSpace2D", "get_min_space", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Min_Space;

   Set_Max_Space_Bind : Runtime.Method_Cache;

   procedure Set_Max_Space
     (Self      : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Max_Space : Godot.Vector2) is
      Max_Space_Argument : aliased constant Godot.Vector2 := Max_Space;
   begin
      Runtime.Call (Set_Max_Space_Bind, "AnimationNodeBlendSpace2D", "set_max_space", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Space_Argument'Address], System.Null_Address);
   end Set_Max_Space;

   Get_Max_Space_Bind : Runtime.Method_Cache;

   function Get_Max_Space (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Max_Space_Bind, "AnimationNodeBlendSpace2D", "get_max_space", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Max_Space;

   Set_Snap_Bind : Runtime.Method_Cache;

   procedure Set_Snap (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Snap : Godot.Vector2) is
      Snap_Argument : aliased constant Godot.Vector2 := Snap;
   begin
      Runtime.Call (Set_Snap_Bind, "AnimationNodeBlendSpace2D", "set_snap", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Snap_Argument'Address], System.Null_Address);
   end Set_Snap;

   Get_Snap_Bind : Runtime.Method_Cache;

   function Get_Snap (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Snap_Bind, "AnimationNodeBlendSpace2D", "get_snap", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Snap;

   Set_X_Label_Bind : Runtime.Method_Cache;

   procedure Set_X_Label (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Text : Godot.GString) is
   begin
      Runtime.Call (Set_X_Label_Bind, "AnimationNodeBlendSpace2D", "set_x_label", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Text.Value.Native'Address], System.Null_Address);
   end Set_X_Label;

   Get_X_Label_Bind : Runtime.Method_Cache;

   function Get_X_Label (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_X_Label_Bind, "AnimationNodeBlendSpace2D", "get_x_label", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_X_Label;

   Set_Y_Label_Bind : Runtime.Method_Cache;

   procedure Set_Y_Label (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Text : Godot.GString) is
   begin
      Runtime.Call (Set_Y_Label_Bind, "AnimationNodeBlendSpace2D", "set_y_label", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Text.Value.Native'Address], System.Null_Address);
   end Set_Y_Label;

   Get_Y_Label_Bind : Runtime.Method_Cache;

   function Get_Y_Label (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Y_Label_Bind, "AnimationNodeBlendSpace2D", "get_y_label", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Y_Label;

   Set_Auto_Triangles_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Triangles (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Auto_Triangles_Bind, "AnimationNodeBlendSpace2D", "set_auto_triangles", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Auto_Triangles;

   Get_Auto_Triangles_Bind : Runtime.Method_Cache;

   function Get_Auto_Triangles (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Auto_Triangles_Bind, "AnimationNodeBlendSpace2D", "get_auto_triangles", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Auto_Triangles;

   Set_Blend_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Mode
     (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Mode : Godot.AnimationNodeBlendSpace2D.BlendMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AnimationNodeBlendSpace2D.BlendMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Blend_Mode_Bind, "AnimationNodeBlendSpace2D", "set_blend_mode", 81193520,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Blend_Mode;

   Get_Blend_Mode_Bind : Runtime.Method_Cache;

   function Get_Blend_Mode
     (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D)
     return Godot.AnimationNodeBlendSpace2D.BlendMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Blend_Mode_Bind, "AnimationNodeBlendSpace2D", "get_blend_mode", 1398433632,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AnimationNodeBlendSpace2D.BlendMode'Enum_Val (Result);
   end Get_Blend_Mode;

   Set_Use_Sync_Bind : Runtime.Method_Cache;

   procedure Set_Use_Sync (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Sync_Bind, "AnimationNodeBlendSpace2D", "set_use_sync", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Sync;

   Is_Using_Sync_Bind : Runtime.Method_Cache;

   function Is_Using_Sync (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Sync_Bind, "AnimationNodeBlendSpace2D", "is_using_sync", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Sync;

   Set_Sync_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Sync_Mode
     (Self      : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Sync_Mode : Godot.AnimationNodeBlendSpace2D.SyncMode) is
      Sync_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AnimationNodeBlendSpace2D.SyncMode'Enum_Rep (Sync_Mode);
   begin
      Runtime.Call (Set_Sync_Mode_Bind, "AnimationNodeBlendSpace2D", "set_sync_mode", 2615784488,
         Runtime.Not_Null (Godot.Handle (Self)), [Sync_Mode_Argument'Address], System.Null_Address);
   end Set_Sync_Mode;

   Get_Sync_Mode_Bind : Runtime.Method_Cache;

   function Get_Sync_Mode
     (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D)
     return Godot.AnimationNodeBlendSpace2D.SyncMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sync_Mode_Bind, "AnimationNodeBlendSpace2D", "get_sync_mode", 242032665,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AnimationNodeBlendSpace2D.SyncMode'Enum_Val (Result);
   end Get_Sync_Mode;

   Set_Cyclic_Length_Bind : Runtime.Method_Cache;

   procedure Set_Cyclic_Length
     (Self   : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Length : Long_Float) is
      Length_Argument : aliased constant Long_Float := Length;
   begin
      Runtime.Call (Set_Cyclic_Length_Bind, "AnimationNodeBlendSpace2D", "set_cyclic_length", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Length_Argument'Address], System.Null_Address);
   end Set_Cyclic_Length;

   Get_Cyclic_Length_Bind : Runtime.Method_Cache;

   function Get_Cyclic_Length (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Cyclic_Length_Bind, "AnimationNodeBlendSpace2D", "get_cyclic_length", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Cyclic_Length;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Child_Nodes_Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := Get_Child_Nodes;
      procedure Get_Child_Nodes_Thunk
        is new Godot.Virtuals.AnimationNode.Get_Child_Nodes
          (Extended, Get_Child_Nodes_Callback);
      Get_Parameter_List_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Parameter_List;
      procedure Get_Parameter_List_Thunk
        is new Godot.Virtuals.AnimationNode.Get_Parameter_List
          (Extended, Get_Parameter_List_Callback);
      Get_Child_By_Name_Callback :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.AnimationNode.AnimationNode'Class := Get_Child_By_Name;
      procedure Get_Child_By_Name_Thunk
        is new Godot.Virtuals.AnimationNode.Get_Child_By_Name
          (Extended, Get_Child_By_Name_Callback);
      Get_Parameter_Default_Value_Callback :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Godot.Variant := Get_Parameter_Default_Value;
      procedure Get_Parameter_Default_Value_Thunk
        is new Godot.Virtuals.AnimationNode.Get_Parameter_Default_Value
          (Extended, Get_Parameter_Default_Value_Callback);
      Is_Parameter_Read_Only_Callback :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Boolean := Is_Parameter_Read_Only;
      procedure Is_Parameter_Read_Only_Thunk
        is new Godot.Virtuals.AnimationNode.Is_Parameter_Read_Only
          (Extended, Is_Parameter_Read_Only_Callback);
      Process_Callback :
        access function
          (Self                : in out Extended;
           Time                : Long_Float;
           Seek                : Boolean;
           Is_External_Seeking : Boolean;
           Test_Only           : Boolean)
          return Long_Float := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.AnimationNode.Process
          (Extended, Process_Callback);
      Get_Caption_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Caption;
      procedure Get_Caption_Thunk
        is new Godot.Virtuals.AnimationNode.Get_Caption
          (Extended, Get_Caption_Callback);
      Has_Filter_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Has_Filter;
      procedure Has_Filter_Thunk
        is new Godot.Virtuals.AnimationNode.Has_Filter
          (Extended, Has_Filter_Callback);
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
         if Get_Child_Nodes /= null then
            Shared.Add_Virtual ("_get_child_nodes", Get_Child_Nodes_Thunk'Unrestricted_Access);
         end if;
         if Get_Parameter_List /= null then
            Shared.Add_Virtual ("_get_parameter_list", Get_Parameter_List_Thunk'Unrestricted_Access);
         end if;
         if Get_Child_By_Name /= null then
            Shared.Add_Virtual ("_get_child_by_name", Get_Child_By_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Parameter_Default_Value /= null then
            Shared.Add_Virtual ("_get_parameter_default_value", Get_Parameter_Default_Value_Thunk'Unrestricted_Access);
         end if;
         if Is_Parameter_Read_Only /= null then
            Shared.Add_Virtual ("_is_parameter_read_only", Is_Parameter_Read_Only_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Shared.Add_Virtual ("_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Get_Caption /= null then
            Shared.Add_Virtual ("_get_caption", Get_Caption_Thunk'Unrestricted_Access);
         end if;
         if Has_Filter /= null then
            Shared.Add_Virtual ("_has_filter", Has_Filter_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("AnimationNodeBlendSpace2D",
        Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AnimationNodeBlendSpace2D;
