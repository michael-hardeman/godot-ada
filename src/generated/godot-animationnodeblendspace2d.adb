--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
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
         Class := Registry.New_Class (Name, "AnimationNodeBlendSpace2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Child_Nodes /= null then
            Registry.Add_Virtual (Class, "_get_child_nodes", Get_Child_Nodes_Thunk'Unrestricted_Access);
         end if;
         if Get_Parameter_List /= null then
            Registry.Add_Virtual (Class, "_get_parameter_list", Get_Parameter_List_Thunk'Unrestricted_Access);
         end if;
         if Get_Child_By_Name /= null then
            Registry.Add_Virtual (Class, "_get_child_by_name", Get_Child_By_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Parameter_Default_Value /= null then
            Registry.Add_Virtual (Class, "_get_parameter_default_value",
              Get_Parameter_Default_Value_Thunk'Unrestricted_Access);
         end if;
         if Is_Parameter_Read_Only /= null then
            Registry.Add_Virtual (Class, "_is_parameter_read_only", Is_Parameter_Read_Only_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Get_Caption /= null then
            Registry.Add_Virtual (Class, "_get_caption", Get_Caption_Thunk'Unrestricted_Access);
         end if;
         if Has_Filter /= null then
            Registry.Add_Virtual (Class, "_has_filter", Has_Filter_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("AnimationNodeBlendSpace2D",
        Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AnimationNodeBlendSpace2D;
