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
with Godot.Virtuals.StyleBox;

package body Godot.StyleBoxFlat is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.StyleBoxFlat.StyleBoxFlat do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return StyleBoxFlat'Class is
   begin
      return StyleBoxFlat'Class (Runtime.Construct_Object ("StyleBoxFlat", StyleBoxFlat'Tag));
   end Create;

   Set_Bg_Color_Bind : Runtime.Method_Cache;

   procedure Set_Bg_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Bg_Color_Bind, "StyleBoxFlat", "set_bg_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Bg_Color;

   Get_Bg_Color_Bind : Runtime.Method_Cache;

   function Get_Bg_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Bg_Color_Bind, "StyleBoxFlat", "get_bg_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Bg_Color;

   Set_Border_Color_Bind : Runtime.Method_Cache;

   procedure Set_Border_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Border_Color_Bind, "StyleBoxFlat", "set_border_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Border_Color;

   Get_Border_Color_Bind : Runtime.Method_Cache;

   function Get_Border_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Border_Color_Bind, "StyleBoxFlat", "get_border_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Border_Color;

   Set_Border_Width_All_Bind : Runtime.Method_Cache;

   procedure Set_Border_Width_All (Self : Godot.StyleBoxFlat.StyleBoxFlat; Width : Integer) is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
   begin
      Runtime.Call (Set_Border_Width_All_Bind, "StyleBoxFlat", "set_border_width_all", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Width_Argument'Address], System.Null_Address);
   end Set_Border_Width_All;

   Get_Border_Width_Min_Bind : Runtime.Method_Cache;

   function Get_Border_Width_Min (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Border_Width_Min_Bind, "StyleBoxFlat", "get_border_width_min", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Border_Width_Min;

   Set_Border_Width_Bind : Runtime.Method_Cache;

   procedure Set_Border_Width
     (Self   : Godot.StyleBoxFlat.StyleBoxFlat;
      Margin : Godot.Global_Scope.Side;
      Width  : Integer) is
      Margin_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Margin);
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
   begin
      Runtime.Call (Set_Border_Width_Bind, "StyleBoxFlat", "set_border_width", 437707142,
         Runtime.Not_Null (Godot.Handle (Self)), [Margin_Argument'Address, Width_Argument'Address],
         System.Null_Address);
   end Set_Border_Width;

   Get_Border_Width_Bind : Runtime.Method_Cache;

   function Get_Border_Width
     (Self   : Godot.StyleBoxFlat.StyleBoxFlat;
      Margin : Godot.Global_Scope.Side) return Integer is
      Margin_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Margin);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Border_Width_Bind, "StyleBoxFlat", "get_border_width", 1983885014,
         Runtime.Not_Null (Godot.Handle (Self)), [Margin_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Border_Width;

   Set_Border_Blend_Bind : Runtime.Method_Cache;

   procedure Set_Border_Blend (Self : Godot.StyleBoxFlat.StyleBoxFlat; Blend : Boolean) is
      Blend_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Blend);
   begin
      Runtime.Call (Set_Border_Blend_Bind, "StyleBoxFlat", "set_border_blend", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Blend_Argument'Address], System.Null_Address);
   end Set_Border_Blend;

   Get_Border_Blend_Bind : Runtime.Method_Cache;

   function Get_Border_Blend (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Border_Blend_Bind, "StyleBoxFlat", "get_border_blend", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Border_Blend;

   Set_Corner_Radius_All_Bind : Runtime.Method_Cache;

   procedure Set_Corner_Radius_All (Self : Godot.StyleBoxFlat.StyleBoxFlat; Radius : Integer) is
      Radius_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Radius);
   begin
      Runtime.Call (Set_Corner_Radius_All_Bind, "StyleBoxFlat", "set_corner_radius_all", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Radius_Argument'Address], System.Null_Address);
   end Set_Corner_Radius_All;

   Set_Corner_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Corner_Radius
     (Self         : Godot.StyleBoxFlat.StyleBoxFlat;
      Corner_Value : Godot.Global_Scope.Corner;
      Radius       : Integer) is
      Corner_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.Corner'Enum_Rep (Corner_Value);
      Radius_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Radius);
   begin
      Runtime.Call (Set_Corner_Radius_Bind, "StyleBoxFlat", "set_corner_radius", 2696158768,
         Runtime.Not_Null (Godot.Handle (Self)), [Corner_Value_Argument'Address, Radius_Argument'Address],
         System.Null_Address);
   end Set_Corner_Radius;

   Get_Corner_Radius_Bind : Runtime.Method_Cache;

   function Get_Corner_Radius
     (Self         : Godot.StyleBoxFlat.StyleBoxFlat;
      Corner_Value : Godot.Global_Scope.Corner) return Integer is
      Corner_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.Corner'Enum_Rep (Corner_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Corner_Radius_Bind, "StyleBoxFlat", "get_corner_radius", 3982397690,
         Runtime.Not_Null (Godot.Handle (Self)), [Corner_Value_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Corner_Radius;

   Set_Expand_Margin_Bind : Runtime.Method_Cache;

   procedure Set_Expand_Margin
     (Self   : Godot.StyleBoxFlat.StyleBoxFlat;
      Margin : Godot.Global_Scope.Side;
      Size   : Float) is
      Margin_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Margin);
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
   begin
      Runtime.Call (Set_Expand_Margin_Bind, "StyleBoxFlat", "set_expand_margin", 4290182280,
         Runtime.Not_Null (Godot.Handle (Self)), [Margin_Argument'Address, Size_Argument'Address], System.Null_Address);
   end Set_Expand_Margin;

   Set_Expand_Margin_All_Bind : Runtime.Method_Cache;

   procedure Set_Expand_Margin_All (Self : Godot.StyleBoxFlat.StyleBoxFlat; Size : Float) is
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
   begin
      Runtime.Call (Set_Expand_Margin_All_Bind, "StyleBoxFlat", "set_expand_margin_all", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Expand_Margin_All;

   Get_Expand_Margin_Bind : Runtime.Method_Cache;

   function Get_Expand_Margin (Self : Godot.StyleBoxFlat.StyleBoxFlat; Margin : Godot.Global_Scope.Side) return Float is
      Margin_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Margin);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Expand_Margin_Bind, "StyleBoxFlat", "get_expand_margin", 2869120046,
         Runtime.Not_Null (Godot.Handle (Self)), [Margin_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Expand_Margin;

   Set_Draw_Center_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Center (Self : Godot.StyleBoxFlat.StyleBoxFlat; Draw_Center : Boolean) is
      Draw_Center_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Draw_Center);
   begin
      Runtime.Call (Set_Draw_Center_Bind, "StyleBoxFlat", "set_draw_center", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Draw_Center_Argument'Address], System.Null_Address);
   end Set_Draw_Center;

   Is_Draw_Center_Enabled_Bind : Runtime.Method_Cache;

   function Is_Draw_Center_Enabled (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Draw_Center_Enabled_Bind, "StyleBoxFlat", "is_draw_center_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Draw_Center_Enabled;

   Set_Skew_Bind : Runtime.Method_Cache;

   procedure Set_Skew (Self : Godot.StyleBoxFlat.StyleBoxFlat; Skew : Godot.Vector2) is
      Skew_Argument : aliased constant Godot.Vector2 := Skew;
   begin
      Runtime.Call (Set_Skew_Bind, "StyleBoxFlat", "set_skew", 743155724, Runtime.Not_Null (Godot.Handle (Self)),
         [Skew_Argument'Address], System.Null_Address);
   end Set_Skew;

   Get_Skew_Bind : Runtime.Method_Cache;

   function Get_Skew (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Skew_Bind, "StyleBoxFlat", "get_skew", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Skew;

   Set_Shadow_Color_Bind : Runtime.Method_Cache;

   procedure Set_Shadow_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Shadow_Color_Bind, "StyleBoxFlat", "set_shadow_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Shadow_Color;

   Get_Shadow_Color_Bind : Runtime.Method_Cache;

   function Get_Shadow_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Shadow_Color_Bind, "StyleBoxFlat", "get_shadow_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Shadow_Color;

   Set_Shadow_Size_Bind : Runtime.Method_Cache;

   procedure Set_Shadow_Size (Self : Godot.StyleBoxFlat.StyleBoxFlat; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Shadow_Size_Bind, "StyleBoxFlat", "set_shadow_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Shadow_Size;

   Get_Shadow_Size_Bind : Runtime.Method_Cache;

   function Get_Shadow_Size (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Shadow_Size_Bind, "StyleBoxFlat", "get_shadow_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Shadow_Size;

   Set_Shadow_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Shadow_Offset (Self : Godot.StyleBoxFlat.StyleBoxFlat; Offset : Godot.Vector2) is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
   begin
      Runtime.Call (Set_Shadow_Offset_Bind, "StyleBoxFlat", "set_shadow_offset", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address], System.Null_Address);
   end Set_Shadow_Offset;

   Get_Shadow_Offset_Bind : Runtime.Method_Cache;

   function Get_Shadow_Offset (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Shadow_Offset_Bind, "StyleBoxFlat", "get_shadow_offset", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Shadow_Offset;

   Set_Anti_Aliased_Bind : Runtime.Method_Cache;

   procedure Set_Anti_Aliased (Self : Godot.StyleBoxFlat.StyleBoxFlat; Anti_Aliased : Boolean) is
      Anti_Aliased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Anti_Aliased);
   begin
      Runtime.Call (Set_Anti_Aliased_Bind, "StyleBoxFlat", "set_anti_aliased", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Anti_Aliased_Argument'Address], System.Null_Address);
   end Set_Anti_Aliased;

   Is_Anti_Aliased_Bind : Runtime.Method_Cache;

   function Is_Anti_Aliased (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Anti_Aliased_Bind, "StyleBoxFlat", "is_anti_aliased", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Anti_Aliased;

   Set_Aa_Size_Bind : Runtime.Method_Cache;

   procedure Set_Aa_Size (Self : Godot.StyleBoxFlat.StyleBoxFlat; Size : Float) is
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
   begin
      Runtime.Call (Set_Aa_Size_Bind, "StyleBoxFlat", "set_aa_size", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Aa_Size;

   Get_Aa_Size_Bind : Runtime.Method_Cache;

   function Get_Aa_Size (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Aa_Size_Bind, "StyleBoxFlat", "get_aa_size", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Aa_Size;

   Set_Corner_Detail_Bind : Runtime.Method_Cache;

   procedure Set_Corner_Detail (Self : Godot.StyleBoxFlat.StyleBoxFlat; Detail : Integer) is
      Detail_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Detail);
   begin
      Runtime.Call (Set_Corner_Detail_Bind, "StyleBoxFlat", "set_corner_detail", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Detail_Argument'Address], System.Null_Address);
   end Set_Corner_Detail;

   Get_Corner_Detail_Bind : Runtime.Method_Cache;

   function Get_Corner_Detail (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Corner_Detail_Bind, "StyleBoxFlat", "get_corner_detail", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Corner_Detail;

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
      Draw_Callback :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2) := Draw;
      procedure Draw_Thunk
        is new Godot.Virtuals.StyleBox.Draw
          (Extended, Draw_Callback);
      Get_Draw_Rect_Callback :
        access function
          (Self : in out Extended;
           Rect : Godot.Rect2)
          return Godot.Rect2 := Get_Draw_Rect;
      procedure Get_Draw_Rect_Thunk
        is new Godot.Virtuals.StyleBox.Get_Draw_Rect
          (Extended, Get_Draw_Rect_Callback);
      Get_Minimum_Size_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := Get_Minimum_Size;
      procedure Get_Minimum_Size_Thunk
        is new Godot.Virtuals.StyleBox.Get_Minimum_Size
          (Extended, Get_Minimum_Size_Callback);
      Test_Mask_Callback :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2;
           Rect  : Godot.Rect2)
          return Boolean := Test_Mask;
      procedure Test_Mask_Thunk
        is new Godot.Virtuals.StyleBox.Test_Mask
          (Extended, Test_Mask_Callback);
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
         Class := Registry.New_Class (Name, "StyleBoxFlat", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Draw /= null then
            Registry.Add_Virtual (Class, "_draw", Draw_Thunk'Unrestricted_Access);
         end if;
         if Get_Draw_Rect /= null then
            Registry.Add_Virtual (Class, "_get_draw_rect", Get_Draw_Rect_Thunk'Unrestricted_Access);
         end if;
         if Get_Minimum_Size /= null then
            Registry.Add_Virtual (Class, "_get_minimum_size", Get_Minimum_Size_Thunk'Unrestricted_Access);
         end if;
         if Test_Mask /= null then
            Registry.Add_Virtual (Class, "_test_mask", Test_Mask_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("StyleBoxFlat", Godot.StyleBoxFlat.StyleBoxFlat'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.StyleBoxFlat;
