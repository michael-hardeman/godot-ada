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

package body Godot.Shape2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Shape2D.Shape2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Custom_Solver_Bias_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Solver_Bias (Self : Godot.Shape2D.Shape2D; Bias : Float) is
      Bias_Argument : aliased constant Long_Float := Long_Float (Bias);
   begin
      Runtime.Call (Set_Custom_Solver_Bias_Bind, "Shape2D", "set_custom_solver_bias", 373806689, Godot.Handle (Self),
         [Bias_Argument'Address], System.Null_Address);
   end Set_Custom_Solver_Bias;

   Get_Custom_Solver_Bias_Bind : Runtime.Method_Cache;

   function Get_Custom_Solver_Bias (Self : Godot.Shape2D.Shape2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Custom_Solver_Bias_Bind, "Shape2D", "get_custom_solver_bias", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Custom_Solver_Bias;

   Collide_Bind : Runtime.Method_Cache;

   function Collide
     (Self        : Godot.Shape2D.Shape2D;
      Local_Xform : Godot.Transform2D;
      With_Shape  : Godot.Shape2D.Shape2D'Class;
      Shape_Xform : Godot.Transform2D) return Boolean is
      Local_Xform_Argument : aliased constant Godot.Transform2D := Local_Xform;
      With_Shape_Argument : aliased constant System.Address := Godot.Handle (With_Shape);
      Shape_Xform_Argument : aliased constant Godot.Transform2D := Shape_Xform;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Collide_Bind, "Shape2D", "collide", 3709843132, Godot.Handle (Self),
         [Local_Xform_Argument'Address, With_Shape_Argument'Address, Shape_Xform_Argument'Address], Result'Address);
      return Result /= 0;
   end Collide;

   Collide_With_Motion_Bind : Runtime.Method_Cache;

   function Collide_With_Motion
     (Self         : Godot.Shape2D.Shape2D;
      Local_Xform  : Godot.Transform2D;
      Local_Motion : Godot.Vector2;
      With_Shape   : Godot.Shape2D.Shape2D'Class;
      Shape_Xform  : Godot.Transform2D;
      Shape_Motion : Godot.Vector2) return Boolean is
      Local_Xform_Argument : aliased constant Godot.Transform2D := Local_Xform;
      Local_Motion_Argument : aliased constant Godot.Vector2 := Local_Motion;
      With_Shape_Argument : aliased constant System.Address := Godot.Handle (With_Shape);
      Shape_Xform_Argument : aliased constant Godot.Transform2D := Shape_Xform;
      Shape_Motion_Argument : aliased constant Godot.Vector2 := Shape_Motion;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Collide_With_Motion_Bind, "Shape2D", "collide_with_motion", 2869556801, Godot.Handle (Self),
         [Local_Xform_Argument'Address, Local_Motion_Argument'Address, With_Shape_Argument'Address,
         Shape_Xform_Argument'Address, Shape_Motion_Argument'Address], Result'Address);
      return Result /= 0;
   end Collide_With_Motion;

   Collide_And_Get_Contacts_Bind : Runtime.Method_Cache;

   function Collide_And_Get_Contacts
     (Self        : Godot.Shape2D.Shape2D;
      Local_Xform : Godot.Transform2D;
      With_Shape  : Godot.Shape2D.Shape2D'Class;
      Shape_Xform : Godot.Transform2D) return Godot.PackedVector2Array is
      Local_Xform_Argument : aliased constant Godot.Transform2D := Local_Xform;
      With_Shape_Argument : aliased constant System.Address := Godot.Handle (With_Shape);
      Shape_Xform_Argument : aliased constant Godot.Transform2D := Shape_Xform;
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Collide_And_Get_Contacts_Bind, "Shape2D", "collide_and_get_contacts", 3056932662,
         Godot.Handle (Self), [Local_Xform_Argument'Address, With_Shape_Argument'Address,
         Shape_Xform_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Collide_And_Get_Contacts;

   Collide_With_Motion_And_Get_Contacts_Bind : Runtime.Method_Cache;

   function Collide_With_Motion_And_Get_Contacts
     (Self         : Godot.Shape2D.Shape2D;
      Local_Xform  : Godot.Transform2D;
      Local_Motion : Godot.Vector2;
      With_Shape   : Godot.Shape2D.Shape2D'Class;
      Shape_Xform  : Godot.Transform2D;
      Shape_Motion : Godot.Vector2) return Godot.PackedVector2Array is
      Local_Xform_Argument : aliased constant Godot.Transform2D := Local_Xform;
      Local_Motion_Argument : aliased constant Godot.Vector2 := Local_Motion;
      With_Shape_Argument : aliased constant System.Address := Godot.Handle (With_Shape);
      Shape_Xform_Argument : aliased constant Godot.Transform2D := Shape_Xform;
      Shape_Motion_Argument : aliased constant Godot.Vector2 := Shape_Motion;
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Collide_With_Motion_And_Get_Contacts_Bind, "Shape2D", "collide_with_motion_and_get_contacts",
         3620351573, Godot.Handle (Self), [Local_Xform_Argument'Address, Local_Motion_Argument'Address,
         With_Shape_Argument'Address, Shape_Xform_Argument'Address, Shape_Motion_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Collide_With_Motion_And_Get_Contacts;

   Draw_Bind : Runtime.Method_Cache;

   procedure Draw
     (Self        : Godot.Shape2D.Shape2D;
      Canvas_Item : Godot.RID;
      Color_Value : Godot.Color) is
      Canvas_Item_Argument : aliased constant Godot.RID := Canvas_Item;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Draw_Bind, "Shape2D", "draw", 2948539648, Godot.Handle (Self), [Canvas_Item_Argument'Address,
         Color_Value_Argument'Address], System.Null_Address);
   end Draw;

   Get_Rect_Bind : Runtime.Method_Cache;

   function Get_Rect (Self : Godot.Shape2D.Shape2D) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Rect_Bind, "Shape2D", "get_rect", 1639390495, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result;
   end Get_Rect;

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
         Class := Registry.New_Class (Name, "Shape2D", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("Shape2D", Godot.Shape2D.Shape2D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.Shape2D;
