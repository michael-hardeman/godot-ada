--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.MobileVRInterface is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MobileVRInterface.MobileVRInterface do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return MobileVRInterface'Class is
   begin
      return MobileVRInterface'Class (Runtime.Construct_Object ("MobileVRInterface", MobileVRInterface'Tag,
        Counted => True));
   end Create;

   Set_Eye_Height_Bind : Runtime.Method_Cache;

   procedure Set_Eye_Height (Self : Godot.MobileVRInterface.MobileVRInterface; Eye_Height : Long_Float) is
      Eye_Height_Argument : aliased constant Long_Float := Eye_Height;
   begin
      Runtime.Call (Set_Eye_Height_Bind, "MobileVRInterface", "set_eye_height", 373806689, Godot.Handle (Self),
         [Eye_Height_Argument'Address], System.Null_Address);
   end Set_Eye_Height;

   Get_Eye_Height_Bind : Runtime.Method_Cache;

   function Get_Eye_Height (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Eye_Height_Bind, "MobileVRInterface", "get_eye_height", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Eye_Height;

   Set_Iod_Bind : Runtime.Method_Cache;

   procedure Set_Iod (Self : Godot.MobileVRInterface.MobileVRInterface; Iod : Long_Float) is
      Iod_Argument : aliased constant Long_Float := Iod;
   begin
      Runtime.Call (Set_Iod_Bind, "MobileVRInterface", "set_iod", 373806689, Godot.Handle (Self),
         [Iod_Argument'Address], System.Null_Address);
   end Set_Iod;

   Get_Iod_Bind : Runtime.Method_Cache;

   function Get_Iod (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Iod_Bind, "MobileVRInterface", "get_iod", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Iod;

   Set_Display_Width_Bind : Runtime.Method_Cache;

   procedure Set_Display_Width (Self : Godot.MobileVRInterface.MobileVRInterface; Display_Width : Long_Float) is
      Display_Width_Argument : aliased constant Long_Float := Display_Width;
   begin
      Runtime.Call (Set_Display_Width_Bind, "MobileVRInterface", "set_display_width", 373806689, Godot.Handle (Self),
         [Display_Width_Argument'Address], System.Null_Address);
   end Set_Display_Width;

   Get_Display_Width_Bind : Runtime.Method_Cache;

   function Get_Display_Width (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Display_Width_Bind, "MobileVRInterface", "get_display_width", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Display_Width;

   Set_Display_To_Lens_Bind : Runtime.Method_Cache;

   procedure Set_Display_To_Lens (Self : Godot.MobileVRInterface.MobileVRInterface; Display_To_Lens : Long_Float) is
      Display_To_Lens_Argument : aliased constant Long_Float := Display_To_Lens;
   begin
      Runtime.Call (Set_Display_To_Lens_Bind, "MobileVRInterface", "set_display_to_lens", 373806689,
         Godot.Handle (Self), [Display_To_Lens_Argument'Address], System.Null_Address);
   end Set_Display_To_Lens;

   Get_Display_To_Lens_Bind : Runtime.Method_Cache;

   function Get_Display_To_Lens (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Display_To_Lens_Bind, "MobileVRInterface", "get_display_to_lens", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Display_To_Lens;

   Set_Offset_Rect_Bind : Runtime.Method_Cache;

   procedure Set_Offset_Rect (Self : Godot.MobileVRInterface.MobileVRInterface; Offset_Rect : Godot.Rect2) is
      Offset_Rect_Argument : aliased constant Godot.Rect2 := Offset_Rect;
   begin
      Runtime.Call (Set_Offset_Rect_Bind, "MobileVRInterface", "set_offset_rect", 2046264180, Godot.Handle (Self),
         [Offset_Rect_Argument'Address], System.Null_Address);
   end Set_Offset_Rect;

   Get_Offset_Rect_Bind : Runtime.Method_Cache;

   function Get_Offset_Rect (Self : Godot.MobileVRInterface.MobileVRInterface) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Offset_Rect_Bind, "MobileVRInterface", "get_offset_rect", 1639390495, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Offset_Rect;

   Set_Oversample_Bind : Runtime.Method_Cache;

   procedure Set_Oversample (Self : Godot.MobileVRInterface.MobileVRInterface; Oversample : Long_Float) is
      Oversample_Argument : aliased constant Long_Float := Oversample;
   begin
      Runtime.Call (Set_Oversample_Bind, "MobileVRInterface", "set_oversample", 373806689, Godot.Handle (Self),
         [Oversample_Argument'Address], System.Null_Address);
   end Set_Oversample;

   Get_Oversample_Bind : Runtime.Method_Cache;

   function Get_Oversample (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Oversample_Bind, "MobileVRInterface", "get_oversample", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Oversample;

   Set_K_1_Bind : Runtime.Method_Cache;

   procedure Set_K_1 (Self : Godot.MobileVRInterface.MobileVRInterface; K : Long_Float) is
      K_Argument : aliased constant Long_Float := K;
   begin
      Runtime.Call (Set_K_1_Bind, "MobileVRInterface", "set_k1", 373806689, Godot.Handle (Self), [K_Argument'Address],
         System.Null_Address);
   end Set_K_1;

   Get_K_1_Bind : Runtime.Method_Cache;

   function Get_K_1 (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_K_1_Bind, "MobileVRInterface", "get_k1", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_K_1;

   Set_K_2_Bind : Runtime.Method_Cache;

   procedure Set_K_2 (Self : Godot.MobileVRInterface.MobileVRInterface; K : Long_Float) is
      K_Argument : aliased constant Long_Float := K;
   begin
      Runtime.Call (Set_K_2_Bind, "MobileVRInterface", "set_k2", 373806689, Godot.Handle (Self), [K_Argument'Address],
         System.Null_Address);
   end Set_K_2;

   Get_K_2_Bind : Runtime.Method_Cache;

   function Get_K_2 (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_K_2_Bind, "MobileVRInterface", "get_k2", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_K_2;

   Get_Vrs_Min_Radius_Bind : Runtime.Method_Cache;

   function Get_Vrs_Min_Radius (Self : Godot.MobileVRInterface.MobileVRInterface) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Vrs_Min_Radius_Bind, "MobileVRInterface", "get_vrs_min_radius", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Vrs_Min_Radius;

   Set_Vrs_Min_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Vrs_Min_Radius (Self : Godot.MobileVRInterface.MobileVRInterface; Radius : Float) is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Vrs_Min_Radius_Bind, "MobileVRInterface", "set_vrs_min_radius", 373806689,
         Godot.Handle (Self), [Radius_Argument'Address], System.Null_Address);
   end Set_Vrs_Min_Radius;

   Get_Vrs_Strength_Bind : Runtime.Method_Cache;

   function Get_Vrs_Strength (Self : Godot.MobileVRInterface.MobileVRInterface) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Vrs_Strength_Bind, "MobileVRInterface", "get_vrs_strength", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Vrs_Strength;

   Set_Vrs_Strength_Bind : Runtime.Method_Cache;

   procedure Set_Vrs_Strength (Self : Godot.MobileVRInterface.MobileVRInterface; Strength : Float) is
      Strength_Argument : aliased constant Long_Float := Long_Float (Strength);
   begin
      Runtime.Call (Set_Vrs_Strength_Bind, "MobileVRInterface", "set_vrs_strength", 373806689, Godot.Handle (Self),
         [Strength_Argument'Address], System.Null_Address);
   end Set_Vrs_Strength;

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
         Class := Registry.New_Class (Name, "MobileVRInterface", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("MobileVRInterface", Godot.MobileVRInterface.MobileVRInterface'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.MobileVRInterface;
