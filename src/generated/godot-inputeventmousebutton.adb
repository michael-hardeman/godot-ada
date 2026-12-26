--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.InputEventMouseButton is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.InputEventMouseButton.InputEventMouseButton do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return InputEventMouseButton'Class is
   begin
      return InputEventMouseButton'Class (Runtime.Construct_Object ("InputEventMouseButton",
        InputEventMouseButton'Tag));
   end Create;

   Set_Factor_Bind : Runtime.Method_Cache;

   procedure Set_Factor (Self : Godot.InputEventMouseButton.InputEventMouseButton; Factor : Float) is
      Factor_Argument : aliased constant Long_Float := Long_Float (Factor);
   begin
      Runtime.Call (Set_Factor_Bind, "InputEventMouseButton", "set_factor", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Factor_Argument'Address], System.Null_Address);
   end Set_Factor;

   Get_Factor_Bind : Runtime.Method_Cache;

   function Get_Factor (Self : Godot.InputEventMouseButton.InputEventMouseButton) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Factor_Bind, "InputEventMouseButton", "get_factor", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Factor;

   Set_Button_Index_Bind : Runtime.Method_Cache;

   procedure Set_Button_Index
     (Self         : Godot.InputEventMouseButton.InputEventMouseButton;
      Button_Index : Godot.Global_Scope.MouseButton) is
      Button_Index_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.MouseButton'Enum_Rep (Button_Index);
   begin
      Runtime.Call (Set_Button_Index_Bind, "InputEventMouseButton", "set_button_index", 3624991109,
         Runtime.Not_Null (Godot.Handle (Self)), [Button_Index_Argument'Address], System.Null_Address);
   end Set_Button_Index;

   Get_Button_Index_Bind : Runtime.Method_Cache;

   function Get_Button_Index
     (Self : Godot.InputEventMouseButton.InputEventMouseButton) return Godot.Global_Scope.MouseButton is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Button_Index_Bind, "InputEventMouseButton", "get_button_index", 1132662608,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.MouseButton'Enum_Val (Result);
   end Get_Button_Index;

   Set_Pressed_Bind : Runtime.Method_Cache;

   procedure Set_Pressed (Self : Godot.InputEventMouseButton.InputEventMouseButton; Pressed : Boolean) is
      Pressed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pressed);
   begin
      Runtime.Call (Set_Pressed_Bind, "InputEventMouseButton", "set_pressed", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Pressed_Argument'Address], System.Null_Address);
   end Set_Pressed;

   Set_Canceled_Bind : Runtime.Method_Cache;

   procedure Set_Canceled (Self : Godot.InputEventMouseButton.InputEventMouseButton; Canceled : Boolean) is
      Canceled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Canceled);
   begin
      Runtime.Call (Set_Canceled_Bind, "InputEventMouseButton", "set_canceled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Canceled_Argument'Address], System.Null_Address);
   end Set_Canceled;

   Set_Double_Click_Bind : Runtime.Method_Cache;

   procedure Set_Double_Click (Self : Godot.InputEventMouseButton.InputEventMouseButton; Double_Click : Boolean) is
      Double_Click_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Double_Click);
   begin
      Runtime.Call (Set_Double_Click_Bind, "InputEventMouseButton", "set_double_click", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Double_Click_Argument'Address], System.Null_Address);
   end Set_Double_Click;

   Is_Double_Click_Bind : Runtime.Method_Cache;

   function Is_Double_Click (Self : Godot.InputEventMouseButton.InputEventMouseButton) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Double_Click_Bind, "InputEventMouseButton", "is_double_click", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Double_Click;

   package body Extension is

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
         Shared.Start_Class;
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
      Runtime.Register_Class ("InputEventMouseButton", Godot.InputEventMouseButton.InputEventMouseButton'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.InputEventMouseButton;
