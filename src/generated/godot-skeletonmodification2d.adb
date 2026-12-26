--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.SkeletonModificationStack2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;
with Godot.Virtuals.SkeletonModification2D;

package body Godot.SkeletonModification2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SkeletonModification2D.SkeletonModification2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SkeletonModification2D'Class is
   begin
      return SkeletonModification2D'Class (Runtime.Construct_Object ("SkeletonModification2D",
        SkeletonModification2D'Tag, Counted => True));
   end Create;

   Set_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Enabled (Self : Godot.SkeletonModification2D.SkeletonModification2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Enabled_Bind, "SkeletonModification2D", "set_enabled", 2586408642, Godot.Handle (Self),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Enabled;

   Get_Enabled_Bind : Runtime.Method_Cache;

   function Get_Enabled (Self : Godot.SkeletonModification2D.SkeletonModification2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Enabled_Bind, "SkeletonModification2D", "get_enabled", 2240911060, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Enabled;

   Get_Modification_Stack_Bind : Runtime.Method_Cache;

   function Get_Modification_Stack
     (Self : Godot.SkeletonModification2D.SkeletonModification2D)
     return Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Modification_Stack_Bind, "SkeletonModification2D", "get_modification_stack", 2137761694,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class (Runtime.Wrap (Result,
         Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Tag, Counted => True, Owned => True));
   end Get_Modification_Stack;

   Set_Is_Setup_Bind : Runtime.Method_Cache;

   procedure Set_Is_Setup (Self : Godot.SkeletonModification2D.SkeletonModification2D; Is_Setup : Boolean) is
      Is_Setup_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Setup);
   begin
      Runtime.Call (Set_Is_Setup_Bind, "SkeletonModification2D", "set_is_setup", 2586408642, Godot.Handle (Self),
         [Is_Setup_Argument'Address], System.Null_Address);
   end Set_Is_Setup;

   Get_Is_Setup_Bind : Runtime.Method_Cache;

   function Get_Is_Setup (Self : Godot.SkeletonModification2D.SkeletonModification2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Is_Setup_Bind, "SkeletonModification2D", "get_is_setup", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Is_Setup;

   Set_Execution_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Execution_Mode
     (Self           : Godot.SkeletonModification2D.SkeletonModification2D;
      Execution_Mode : Integer) is
      Execution_Mode_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Execution_Mode);
   begin
      Runtime.Call (Set_Execution_Mode_Bind, "SkeletonModification2D", "set_execution_mode", 1286410249,
         Godot.Handle (Self), [Execution_Mode_Argument'Address], System.Null_Address);
   end Set_Execution_Mode;

   Get_Execution_Mode_Bind : Runtime.Method_Cache;

   function Get_Execution_Mode (Self : Godot.SkeletonModification2D.SkeletonModification2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Execution_Mode_Bind, "SkeletonModification2D", "get_execution_mode", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Execution_Mode;

   Clamp_Angle_Bind : Runtime.Method_Cache;

   function Clamp_Angle
     (Self   : Godot.SkeletonModification2D.SkeletonModification2D;
      Angle  : Float;
      Min    : Float;
      Max    : Float;
      Invert : Boolean) return Float is
      Angle_Argument : aliased constant Long_Float := Long_Float (Angle);
      Min_Argument : aliased constant Long_Float := Long_Float (Min);
      Max_Argument : aliased constant Long_Float := Long_Float (Max);
      Invert_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Invert);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Clamp_Angle_Bind, "SkeletonModification2D", "clamp_angle", 1229502682, Godot.Handle (Self),
         [Angle_Argument'Address, Min_Argument'Address, Max_Argument'Address, Invert_Argument'Address], Result'Address);
      return Float (Result);
   end Clamp_Angle;

   Set_Editor_Draw_Gizmo_Bind : Runtime.Method_Cache;

   procedure Set_Editor_Draw_Gizmo (Self : Godot.SkeletonModification2D.SkeletonModification2D; Draw_Gizmo : Boolean) is
      Draw_Gizmo_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Draw_Gizmo);
   begin
      Runtime.Call (Set_Editor_Draw_Gizmo_Bind, "SkeletonModification2D", "set_editor_draw_gizmo", 2586408642,
         Godot.Handle (Self), [Draw_Gizmo_Argument'Address], System.Null_Address);
   end Set_Editor_Draw_Gizmo;

   Get_Editor_Draw_Gizmo_Bind : Runtime.Method_Cache;

   function Get_Editor_Draw_Gizmo (Self : Godot.SkeletonModification2D.SkeletonModification2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Editor_Draw_Gizmo_Bind, "SkeletonModification2D", "get_editor_draw_gizmo", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Editor_Draw_Gizmo;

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
      Execute_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Execute;
      procedure Execute_Thunk
        is new Godot.Virtuals.SkeletonModification2D.Execute
          (Extended, Execute_Callback);
      Setup_Modification_Callback :
        access procedure
          (Self               : in out Extended;
           Modification_Stack : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class) :=
             Setup_Modification;
      procedure Setup_Modification_Thunk
        is new Godot.Virtuals.SkeletonModification2D.Setup_Modification
          (Extended, Setup_Modification_Callback);
      Draw_Editor_Gizmo_Callback :
        access procedure
          (Self : in out Extended) := Draw_Editor_Gizmo;
      procedure Draw_Editor_Gizmo_Thunk
        is new Godot.Virtuals.SkeletonModification2D.Draw_Editor_Gizmo
          (Extended, Draw_Editor_Gizmo_Callback);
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
         Class := Registry.New_Class (Name, "SkeletonModification2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Execute /= null then
            Registry.Add_Virtual (Class, "_execute", Execute_Thunk'Unrestricted_Access);
         end if;
         if Setup_Modification /= null then
            Registry.Add_Virtual (Class, "_setup_modification", Setup_Modification_Thunk'Unrestricted_Access);
         end if;
         if Draw_Editor_Gizmo /= null then
            Registry.Add_Virtual (Class, "_draw_editor_gizmo", Draw_Editor_Gizmo_Thunk'Unrestricted_Access);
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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("SkeletonModification2D", Godot.SkeletonModification2D.SkeletonModification2D'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.SkeletonModification2D;
