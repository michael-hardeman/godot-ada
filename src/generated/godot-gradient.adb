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

package body Godot.Gradient is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Gradient.Gradient do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Gradient'Class is
   begin
      return Gradient'Class (Runtime.Construct_Object ("Gradient", Gradient'Tag, Counted => True));
   end Create;

   Add_Point_Bind : Runtime.Method_Cache;

   procedure Add_Point
     (Self        : Godot.Gradient.Gradient;
      Offset      : Float;
      Color_Value : Godot.Color) is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Add_Point_Bind, "Gradient", "add_point", 3629403827, Godot.Handle (Self),
         [Offset_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Add_Point;

   Remove_Point_Bind : Runtime.Method_Cache;

   procedure Remove_Point (Self : Godot.Gradient.Gradient; Point : Integer) is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
   begin
      Runtime.Call (Remove_Point_Bind, "Gradient", "remove_point", 1286410249, Godot.Handle (Self),
         [Point_Argument'Address], System.Null_Address);
   end Remove_Point;

   Set_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Offset
     (Self   : Godot.Gradient.Gradient;
      Point  : Integer;
      Offset : Float) is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
   begin
      Runtime.Call (Set_Offset_Bind, "Gradient", "set_offset", 1602489585, Godot.Handle (Self),
         [Point_Argument'Address, Offset_Argument'Address], System.Null_Address);
   end Set_Offset;

   Get_Offset_Bind : Runtime.Method_Cache;

   function Get_Offset (Self : Godot.Gradient.Gradient; Point : Integer) return Float is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Offset_Bind, "Gradient", "get_offset", 4025615559, Godot.Handle (Self),
         [Point_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Offset;

   Reverse_Value_Bind : Runtime.Method_Cache;

   procedure Reverse_Value (Self : Godot.Gradient.Gradient) is
   begin
      Runtime.Call (Reverse_Value_Bind, "Gradient", "reverse", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Reverse_Value;

   Set_Color_Bind : Runtime.Method_Cache;

   procedure Set_Color
     (Self        : Godot.Gradient.Gradient;
      Point       : Integer;
      Color_Value : Godot.Color) is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Color_Bind, "Gradient", "set_color", 2878471219, Godot.Handle (Self), [Point_Argument'Address,
         Color_Value_Argument'Address], System.Null_Address);
   end Set_Color;

   Get_Color_Bind : Runtime.Method_Cache;

   function Get_Color (Self : Godot.Gradient.Gradient; Point : Integer) return Godot.Color is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Color_Bind, "Gradient", "get_color", 2624840992, Godot.Handle (Self),
         [Point_Argument'Address], Result'Address);
      return Result;
   end Get_Color;

   Sample_Bind : Runtime.Method_Cache;

   function Sample (Self : Godot.Gradient.Gradient; Offset : Float) return Godot.Color is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Sample_Bind, "Gradient", "sample", 1250405064, Godot.Handle (Self), [Offset_Argument'Address],
         Result'Address);
      return Result;
   end Sample;

   Get_Point_Count_Bind : Runtime.Method_Cache;

   function Get_Point_Count (Self : Godot.Gradient.Gradient) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Point_Count_Bind, "Gradient", "get_point_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Point_Count;

   Set_Offsets_Bind : Runtime.Method_Cache;

   procedure Set_Offsets (Self : Godot.Gradient.Gradient; Offsets : Godot.PackedFloat32Array) is
   begin
      Runtime.Call (Set_Offsets_Bind, "Gradient", "set_offsets", 2899603908, Godot.Handle (Self),
         [Offsets.Value.Native'Address], System.Null_Address);
   end Set_Offsets;

   Get_Offsets_Bind : Runtime.Method_Cache;

   function Get_Offsets (Self : Godot.Gradient.Gradient) return Godot.PackedFloat32Array is
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Get_Offsets_Bind, "Gradient", "get_offsets", 675695659, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Offsets;

   Set_Colors_Bind : Runtime.Method_Cache;

   procedure Set_Colors (Self : Godot.Gradient.Gradient; Colors : Godot.PackedColorArray) is
   begin
      Runtime.Call (Set_Colors_Bind, "Gradient", "set_colors", 3546319833, Godot.Handle (Self),
         [Colors.Value.Native'Address], System.Null_Address);
   end Set_Colors;

   Get_Colors_Bind : Runtime.Method_Cache;

   function Get_Colors (Self : Godot.Gradient.Gradient) return Godot.PackedColorArray is
      Result : aliased Godot.PackedColorArray;
   begin
      Runtime.Call (Get_Colors_Bind, "Gradient", "get_colors", 1392750486, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Colors;

   Set_Interpolation_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Interpolation_Mode
     (Self               : Godot.Gradient.Gradient;
      Interpolation_Mode : Godot.Gradient.InterpolationMode) is
      Interpolation_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Gradient.InterpolationMode'Enum_Rep (Interpolation_Mode);
   begin
      Runtime.Call (Set_Interpolation_Mode_Bind, "Gradient", "set_interpolation_mode", 1971444490,
         Godot.Handle (Self), [Interpolation_Mode_Argument'Address], System.Null_Address);
   end Set_Interpolation_Mode;

   Get_Interpolation_Mode_Bind : Runtime.Method_Cache;

   function Get_Interpolation_Mode (Self : Godot.Gradient.Gradient) return Godot.Gradient.InterpolationMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Interpolation_Mode_Bind, "Gradient", "get_interpolation_mode", 3674172981,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Gradient.InterpolationMode'Enum_Val (Result);
   end Get_Interpolation_Mode;

   Set_Interpolation_Color_Space_Bind : Runtime.Method_Cache;

   procedure Set_Interpolation_Color_Space
     (Self                      : Godot.Gradient.Gradient;
      Interpolation_Color_Space : Godot.Gradient.ColorSpace) is
      Interpolation_Color_Space_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Gradient.ColorSpace'Enum_Rep (Interpolation_Color_Space);
   begin
      Runtime.Call (Set_Interpolation_Color_Space_Bind, "Gradient", "set_interpolation_color_space", 3685995981,
         Godot.Handle (Self), [Interpolation_Color_Space_Argument'Address], System.Null_Address);
   end Set_Interpolation_Color_Space;

   Get_Interpolation_Color_Space_Bind : Runtime.Method_Cache;

   function Get_Interpolation_Color_Space (Self : Godot.Gradient.Gradient) return Godot.Gradient.ColorSpace is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Interpolation_Color_Space_Bind, "Gradient", "get_interpolation_color_space", 1538296000,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Gradient.ColorSpace'Enum_Val (Result);
   end Get_Interpolation_Color_Space;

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
         Class := Registry.New_Class (Name, "Gradient", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("Gradient", Godot.Gradient.Gradient'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.Gradient;
