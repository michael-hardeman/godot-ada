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

package body Godot.VisualShaderNodeFrame is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return VisualShaderNodeFrame'Class is
   begin
      return VisualShaderNodeFrame'Class (Runtime.Construct_Object ("VisualShaderNodeFrame", VisualShaderNodeFrame'Tag,
        Counted => True));
   end Create;

   Set_Title_Bind : Runtime.Method_Cache;

   procedure Set_Title (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame; Title : Godot.GString) is
   begin
      Runtime.Call (Set_Title_Bind, "VisualShaderNodeFrame", "set_title", 83702148, Godot.Handle (Self),
         [Title.Value.Native'Address], System.Null_Address);
   end Set_Title;

   Get_Title_Bind : Runtime.Method_Cache;

   function Get_Title (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Title_Bind, "VisualShaderNodeFrame", "get_title", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Title;

   Set_Tint_Color_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Tint_Color_Enabled (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Tint_Color_Enabled_Bind, "VisualShaderNodeFrame", "set_tint_color_enabled", 2586408642,
         Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Tint_Color_Enabled;

   Is_Tint_Color_Enabled_Bind : Runtime.Method_Cache;

   function Is_Tint_Color_Enabled (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Tint_Color_Enabled_Bind, "VisualShaderNodeFrame", "is_tint_color_enabled", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Tint_Color_Enabled;

   Set_Tint_Color_Bind : Runtime.Method_Cache;

   procedure Set_Tint_Color (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Tint_Color_Bind, "VisualShaderNodeFrame", "set_tint_color", 2920490490, Godot.Handle (Self),
         [Color_Value_Argument'Address], System.Null_Address);
   end Set_Tint_Color;

   Get_Tint_Color_Bind : Runtime.Method_Cache;

   function Get_Tint_Color (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Tint_Color_Bind, "VisualShaderNodeFrame", "get_tint_color", 3444240500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Tint_Color;

   Set_Autoshrink_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Autoshrink_Enabled (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Autoshrink_Enabled_Bind, "VisualShaderNodeFrame", "set_autoshrink_enabled", 2586408642,
         Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Autoshrink_Enabled;

   Is_Autoshrink_Enabled_Bind : Runtime.Method_Cache;

   function Is_Autoshrink_Enabled (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Autoshrink_Enabled_Bind, "VisualShaderNodeFrame", "is_autoshrink_enabled", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Autoshrink_Enabled;

   Add_Attached_Node_Bind : Runtime.Method_Cache;

   procedure Add_Attached_Node (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame; Node : Integer) is
      Node_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Node);
   begin
      Runtime.Call (Add_Attached_Node_Bind, "VisualShaderNodeFrame", "add_attached_node", 1286410249,
         Godot.Handle (Self), [Node_Argument'Address], System.Null_Address);
   end Add_Attached_Node;

   Remove_Attached_Node_Bind : Runtime.Method_Cache;

   procedure Remove_Attached_Node (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame; Node : Integer) is
      Node_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Node);
   begin
      Runtime.Call (Remove_Attached_Node_Bind, "VisualShaderNodeFrame", "remove_attached_node", 1286410249,
         Godot.Handle (Self), [Node_Argument'Address], System.Null_Address);
   end Remove_Attached_Node;

   Set_Attached_Nodes_Bind : Runtime.Method_Cache;

   procedure Set_Attached_Nodes
     (Self           : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame;
      Attached_Nodes : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Attached_Nodes_Bind, "VisualShaderNodeFrame", "set_attached_nodes", 3614634198,
         Godot.Handle (Self), [Attached_Nodes.Value.Native'Address], System.Null_Address);
   end Set_Attached_Nodes;

   Get_Attached_Nodes_Bind : Runtime.Method_Cache;

   function Get_Attached_Nodes
     (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Attached_Nodes_Bind, "VisualShaderNodeFrame", "get_attached_nodes", 1930428628,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Attached_Nodes;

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
         Class := Registry.New_Class (Name, "VisualShaderNodeFrame", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("VisualShaderNodeFrame", Godot.VisualShaderNodeFrame.VisualShaderNodeFrame'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.VisualShaderNodeFrame;
