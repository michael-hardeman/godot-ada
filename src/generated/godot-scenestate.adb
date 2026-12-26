--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PackedScene;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      Runtime.Call (Get_Path_Bind, "SceneState", "get_path", 201670096, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Path;

   Get_Base_Scene_State_Bind : Runtime.Method_Cache;

   function Get_Base_Scene_State (Self : Godot.SceneState.SceneState) return Godot.SceneState.SceneState'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Base_Scene_State_Bind, "SceneState", "get_base_scene_state", 3479783971, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.SceneState.SceneState'Class (Runtime.Wrap (Result, Godot.SceneState.SceneState'Tag,
         Counted => True, Owned => True));
   end Get_Base_Scene_State;

   Get_Node_Count_Bind : Runtime.Method_Cache;

   function Get_Node_Count (Self : Godot.SceneState.SceneState) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Node_Count_Bind, "SceneState", "get_node_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Node_Count;

   Get_Node_Type_Bind : Runtime.Method_Cache;

   function Get_Node_Type (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.StringName is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Node_Type_Bind, "SceneState", "get_node_type", 659327637, Godot.Handle (Self),
         [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Node_Type;

   Get_Node_Name_Bind : Runtime.Method_Cache;

   function Get_Node_Name (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.StringName is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Node_Name_Bind, "SceneState", "get_node_name", 659327637, Godot.Handle (Self),
         [Idx_Argument'Address], Result.Value.Native'Address);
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
      Runtime.Call (Get_Node_Path_Bind, "SceneState", "get_node_path", 2272487792, Godot.Handle (Self),
         [Idx_Argument'Address, For_Parent_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Node_Path;

   Get_Node_Owner_Path_Bind : Runtime.Method_Cache;

   function Get_Node_Owner_Path (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.NodePath is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Node_Owner_Path_Bind, "SceneState", "get_node_owner_path", 408788394, Godot.Handle (Self),
         [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Node_Owner_Path;

   Is_Node_Instance_Placeholder_Bind : Runtime.Method_Cache;

   function Is_Node_Instance_Placeholder (Self : Godot.SceneState.SceneState; Idx : Integer) return Boolean is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Node_Instance_Placeholder_Bind, "SceneState", "is_node_instance_placeholder", 1116898809,
         Godot.Handle (Self), [Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Node_Instance_Placeholder;

   Get_Node_Instance_Placeholder_Bind : Runtime.Method_Cache;

   function Get_Node_Instance_Placeholder (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Node_Instance_Placeholder_Bind, "SceneState", "get_node_instance_placeholder", 844755477,
         Godot.Handle (Self), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Node_Instance_Placeholder;

   Get_Node_Instance_Bind : Runtime.Method_Cache;

   function Get_Node_Instance
     (Self : Godot.SceneState.SceneState;
      Idx  : Integer) return Godot.PackedScene.PackedScene'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Node_Instance_Bind, "SceneState", "get_node_instance", 511017218, Godot.Handle (Self),
         [Idx_Argument'Address], Result'Address);
      return Godot.PackedScene.PackedScene'Class (Runtime.Wrap (Result, Godot.PackedScene.PackedScene'Tag,
         Counted => True, Owned => True));
   end Get_Node_Instance;

   Get_Node_Groups_Bind : Runtime.Method_Cache;

   function Get_Node_Groups (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.PackedStringArray is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Node_Groups_Bind, "SceneState", "get_node_groups", 647634434, Godot.Handle (Self),
         [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Node_Groups;

   Get_Node_Index_Bind : Runtime.Method_Cache;

   function Get_Node_Index (Self : Godot.SceneState.SceneState; Idx : Integer) return Integer is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Node_Index_Bind, "SceneState", "get_node_index", 923996154, Godot.Handle (Self),
         [Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Node_Index;

   Get_Node_Property_Count_Bind : Runtime.Method_Cache;

   function Get_Node_Property_Count (Self : Godot.SceneState.SceneState; Idx : Integer) return Integer is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Node_Property_Count_Bind, "SceneState", "get_node_property_count", 923996154,
         Godot.Handle (Self), [Idx_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Idx_Argument'Address, Prop_Idx_Argument'Address], Result.Value.Native'Address);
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
         Godot.Handle (Self), [Idx_Argument'Address, Prop_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Node_Property_Value;

   Get_Connection_Count_Bind : Runtime.Method_Cache;

   function Get_Connection_Count (Self : Godot.SceneState.SceneState) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Connection_Count_Bind, "SceneState", "get_connection_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Connection_Count;

   Get_Connection_Source_Bind : Runtime.Method_Cache;

   function Get_Connection_Source (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.NodePath is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Connection_Source_Bind, "SceneState", "get_connection_source", 408788394, Godot.Handle (Self),
         [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Connection_Source;

   Get_Connection_Signal_Bind : Runtime.Method_Cache;

   function Get_Connection_Signal (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.StringName is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Connection_Signal_Bind, "SceneState", "get_connection_signal", 659327637, Godot.Handle (Self),
         [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Connection_Signal;

   Get_Connection_Target_Bind : Runtime.Method_Cache;

   function Get_Connection_Target (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.NodePath is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Connection_Target_Bind, "SceneState", "get_connection_target", 408788394, Godot.Handle (Self),
         [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Connection_Target;

   Get_Connection_Method_Bind : Runtime.Method_Cache;

   function Get_Connection_Method (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.StringName is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Connection_Method_Bind, "SceneState", "get_connection_method", 659327637, Godot.Handle (Self),
         [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Connection_Method;

   Get_Connection_Flags_Bind : Runtime.Method_Cache;

   function Get_Connection_Flags (Self : Godot.SceneState.SceneState; Idx : Integer) return Integer is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Connection_Flags_Bind, "SceneState", "get_connection_flags", 923996154, Godot.Handle (Self),
         [Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Connection_Flags;

   Get_Connection_Binds_Bind : Runtime.Method_Cache;

   function Get_Connection_Binds (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.GArray is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Connection_Binds_Bind, "SceneState", "get_connection_binds", 663333327, Godot.Handle (Self),
         [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Connection_Binds;

   Get_Connection_Unbinds_Bind : Runtime.Method_Cache;

   function Get_Connection_Unbinds (Self : Godot.SceneState.SceneState; Idx : Integer) return Integer is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Connection_Unbinds_Bind, "SceneState", "get_connection_unbinds", 923996154,
         Godot.Handle (Self), [Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Connection_Unbinds;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "SceneState", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("SceneState", Godot.SceneState.SceneState'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.SceneState;
