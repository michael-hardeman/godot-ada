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

package body Godot.VisualShaderNode is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderNode.VisualShaderNode do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Get_Default_Input_Port_Bind : Runtime.Method_Cache;

   function Get_Default_Input_Port
     (Self       : Godot.VisualShaderNode.VisualShaderNode;
      Type_Value : Godot.VisualShaderNode.PortType) return Integer is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNode.PortType'Enum_Rep (Type_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Default_Input_Port_Bind, "VisualShaderNode", "get_default_input_port", 1894493699,
         Godot.Handle (Self), [Type_Value_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Default_Input_Port;

   Set_Output_Port_For_Preview_Bind : Runtime.Method_Cache;

   procedure Set_Output_Port_For_Preview (Self : Godot.VisualShaderNode.VisualShaderNode; Port : Integer) is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
   begin
      Runtime.Call (Set_Output_Port_For_Preview_Bind, "VisualShaderNode", "set_output_port_for_preview", 1286410249,
         Godot.Handle (Self), [Port_Argument'Address], System.Null_Address);
   end Set_Output_Port_For_Preview;

   Get_Output_Port_For_Preview_Bind : Runtime.Method_Cache;

   function Get_Output_Port_For_Preview (Self : Godot.VisualShaderNode.VisualShaderNode) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Output_Port_For_Preview_Bind, "VisualShaderNode", "get_output_port_for_preview", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Output_Port_For_Preview;

   Set_Input_Port_Default_Value_Bind : Runtime.Method_Cache;

   procedure Set_Input_Port_Default_Value
     (Self       : Godot.VisualShaderNode.VisualShaderNode;
      Port       : Integer;
      Value      : Godot.Variant;
      Prev_Value : Godot.Variant := Godot.NIL) is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
   begin
      Runtime.Call (Set_Input_Port_Default_Value_Bind, "VisualShaderNode", "set_input_port_default_value", 150923387,
         Godot.Handle (Self), [Port_Argument'Address, Value.Value.Native'Address, Prev_Value.Value.Native'Address],
         System.Null_Address);
   end Set_Input_Port_Default_Value;

   Get_Input_Port_Default_Value_Bind : Runtime.Method_Cache;

   function Get_Input_Port_Default_Value
     (Self : Godot.VisualShaderNode.VisualShaderNode;
      Port : Integer) return Godot.Variant is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Input_Port_Default_Value_Bind, "VisualShaderNode", "get_input_port_default_value", 4227898402,
         Godot.Handle (Self), [Port_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Input_Port_Default_Value;

   Remove_Input_Port_Default_Value_Bind : Runtime.Method_Cache;

   procedure Remove_Input_Port_Default_Value (Self : Godot.VisualShaderNode.VisualShaderNode; Port : Integer) is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
   begin
      Runtime.Call (Remove_Input_Port_Default_Value_Bind, "VisualShaderNode", "remove_input_port_default_value",
         1286410249, Godot.Handle (Self), [Port_Argument'Address], System.Null_Address);
   end Remove_Input_Port_Default_Value;

   Clear_Default_Input_Values_Bind : Runtime.Method_Cache;

   procedure Clear_Default_Input_Values (Self : Godot.VisualShaderNode.VisualShaderNode) is
   begin
      Runtime.Call (Clear_Default_Input_Values_Bind, "VisualShaderNode", "clear_default_input_values", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Default_Input_Values;

   Set_Default_Input_Values_Bind : Runtime.Method_Cache;

   procedure Set_Default_Input_Values (Self : Godot.VisualShaderNode.VisualShaderNode; Values : Godot.GArray) is
   begin
      Runtime.Call (Set_Default_Input_Values_Bind, "VisualShaderNode", "set_default_input_values", 381264803,
         Godot.Handle (Self), [Values.Value.Native'Address], System.Null_Address);
   end Set_Default_Input_Values;

   Get_Default_Input_Values_Bind : Runtime.Method_Cache;

   function Get_Default_Input_Values (Self : Godot.VisualShaderNode.VisualShaderNode) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Default_Input_Values_Bind, "VisualShaderNode", "get_default_input_values", 3995934104,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Default_Input_Values;

   Set_Frame_Bind : Runtime.Method_Cache;

   procedure Set_Frame (Self : Godot.VisualShaderNode.VisualShaderNode; Frame : Integer) is
      Frame_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frame);
   begin
      Runtime.Call (Set_Frame_Bind, "VisualShaderNode", "set_frame", 1286410249, Godot.Handle (Self),
         [Frame_Argument'Address], System.Null_Address);
   end Set_Frame;

   Get_Frame_Bind : Runtime.Method_Cache;

   function Get_Frame (Self : Godot.VisualShaderNode.VisualShaderNode) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Frame_Bind, "VisualShaderNode", "get_frame", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Frame;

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
         Class := Registry.New_Class (Name, "VisualShaderNode", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("VisualShaderNode", Godot.VisualShaderNode.VisualShaderNode'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.VisualShaderNode;
