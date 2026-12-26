--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PackedScene;
with Godot.Runtime;
with Interfaces;
with System;

package body Godot.SceneState is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SceneState.SceneState do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Get_Path_Bind : Runtime.Method_Cache;

   function Get_Path (Self : Godot.SceneState.SceneState) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Path_Bind, "SceneState", "get_path", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Path;

   Get_Base_Scene_State_Bind : Runtime.Method_Cache;

   function Get_Base_Scene_State (Self : Godot.SceneState.SceneState) return Godot.SceneState.SceneState'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Base_Scene_State_Bind, "SceneState", "get_base_scene_state", 3479783971,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.SceneState.SceneState'Class (Runtime.Wrap (Result, Godot.SceneState.SceneState'Tag, Owned => True));
   end Get_Base_Scene_State;

   Get_Node_Count_Bind : Runtime.Method_Cache;

   function Get_Node_Count (Self : Godot.SceneState.SceneState) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Node_Count_Bind, "SceneState", "get_node_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Node_Count;

   Get_Node_Type_Bind : Runtime.Method_Cache;

   function Get_Node_Type (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.StringName is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Node_Type_Bind, "SceneState", "get_node_type", 659327637,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Node_Type;

   Get_Node_Name_Bind : Runtime.Method_Cache;

   function Get_Node_Name (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.StringName is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Node_Name_Bind, "SceneState", "get_node_name", 659327637,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Node_Name;

   Get_Node_Path_Bind : Runtime.Method_Cache;

   function Get_Node_Path
     (Self       : Godot.SceneState.SceneState;
      Idx        : Integer;
      For_Parent : Boolean := False) return Godot.NodePath is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      For_Parent_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (For_Parent);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Node_Path_Bind, "SceneState", "get_node_path", 2272487792,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, For_Parent_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Node_Path;

   Get_Node_Owner_Path_Bind : Runtime.Method_Cache;

   function Get_Node_Owner_Path (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.NodePath is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Node_Owner_Path_Bind, "SceneState", "get_node_owner_path", 408788394,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Node_Owner_Path;

   Is_Node_Instance_Placeholder_Bind : Runtime.Method_Cache;

   function Is_Node_Instance_Placeholder (Self : Godot.SceneState.SceneState; Idx : Integer) return Boolean is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Node_Instance_Placeholder_Bind, "SceneState", "is_node_instance_placeholder", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Node_Instance_Placeholder;

   Get_Node_Instance_Placeholder_Bind : Runtime.Method_Cache;

   function Get_Node_Instance_Placeholder (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Node_Instance_Placeholder_Bind, "SceneState", "get_node_instance_placeholder", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Node_Instance_Placeholder;

   Get_Node_Instance_Bind : Runtime.Method_Cache;

   function Get_Node_Instance
     (Self : Godot.SceneState.SceneState;
      Idx  : Integer) return Godot.PackedScene.PackedScene'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Node_Instance_Bind, "SceneState", "get_node_instance", 511017218,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Godot.PackedScene.PackedScene'Class (Runtime.Wrap (Result, Godot.PackedScene.PackedScene'Tag,
         Owned => True));
   end Get_Node_Instance;

   Get_Node_Groups_Bind : Runtime.Method_Cache;

   function Get_Node_Groups (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.PackedStringArray is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Node_Groups_Bind, "SceneState", "get_node_groups", 647634434,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Node_Groups;

   Get_Node_Index_Bind : Runtime.Method_Cache;

   function Get_Node_Index (Self : Godot.SceneState.SceneState; Idx : Integer) return Integer is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Node_Index_Bind, "SceneState", "get_node_index", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Node_Index;

   Get_Node_Property_Count_Bind : Runtime.Method_Cache;

   function Get_Node_Property_Count (Self : Godot.SceneState.SceneState; Idx : Integer) return Integer is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Node_Property_Count_Bind, "SceneState", "get_node_property_count", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Node_Property_Count;

   Get_Node_Property_Name_Bind : Runtime.Method_Cache;

   function Get_Node_Property_Name
     (Self     : Godot.SceneState.SceneState;
      Idx      : Integer;
      Prop_Idx : Integer) return Godot.StringName is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Prop_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Prop_Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Node_Property_Name_Bind, "SceneState", "get_node_property_name", 351665558,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Prop_Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Node_Property_Name;

   Get_Node_Property_Value_Bind : Runtime.Method_Cache;

   function Get_Node_Property_Value
     (Self     : Godot.SceneState.SceneState;
      Idx      : Integer;
      Prop_Idx : Integer) return Godot.Variant is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Prop_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Prop_Idx);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Node_Property_Value_Bind, "SceneState", "get_node_property_value", 678354945,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Prop_Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Node_Property_Value;

   Get_Connection_Count_Bind : Runtime.Method_Cache;

   function Get_Connection_Count (Self : Godot.SceneState.SceneState) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Connection_Count_Bind, "SceneState", "get_connection_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Connection_Count;

   Get_Connection_Source_Bind : Runtime.Method_Cache;

   function Get_Connection_Source (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.NodePath is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Connection_Source_Bind, "SceneState", "get_connection_source", 408788394,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Connection_Source;

   Get_Connection_Signal_Bind : Runtime.Method_Cache;

   function Get_Connection_Signal (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.StringName is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Connection_Signal_Bind, "SceneState", "get_connection_signal", 659327637,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Connection_Signal;

   Get_Connection_Target_Bind : Runtime.Method_Cache;

   function Get_Connection_Target (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.NodePath is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Connection_Target_Bind, "SceneState", "get_connection_target", 408788394,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Connection_Target;

   Get_Connection_Method_Bind : Runtime.Method_Cache;

   function Get_Connection_Method (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.StringName is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Connection_Method_Bind, "SceneState", "get_connection_method", 659327637,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Connection_Method;

   Get_Connection_Flags_Bind : Runtime.Method_Cache;

   function Get_Connection_Flags (Self : Godot.SceneState.SceneState; Idx : Integer) return Integer is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Connection_Flags_Bind, "SceneState", "get_connection_flags", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Connection_Flags;

   Get_Connection_Binds_Bind : Runtime.Method_Cache;

   function Get_Connection_Binds (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.GArray is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Connection_Binds_Bind, "SceneState", "get_connection_binds", 663333327,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Connection_Binds;

   Get_Connection_Unbinds_Bind : Runtime.Method_Cache;

   function Get_Connection_Unbinds (Self : Godot.SceneState.SceneState; Idx : Integer) return Integer is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Connection_Unbinds_Bind, "SceneState", "get_connection_unbinds", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Connection_Unbinds;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("SceneState", Godot.SceneState.SceneState'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.SceneState;
