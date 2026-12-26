--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.XRVRS is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.XRVRS.XRVRS do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return XRVRS'Class is
   begin
      return XRVRS'Class (Runtime.Construct_Object ("XRVRS", XRVRS'Tag, Counted => False));
   end Create;

   Get_Vrs_Min_Radius_Bind : Runtime.Method_Cache;

   function Get_Vrs_Min_Radius (Self : Godot.XRVRS.XRVRS) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Vrs_Min_Radius_Bind, "XRVRS", "get_vrs_min_radius", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Vrs_Min_Radius;

   Set_Vrs_Min_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Vrs_Min_Radius (Self : Godot.XRVRS.XRVRS; Radius : Float) is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Vrs_Min_Radius_Bind, "XRVRS", "set_vrs_min_radius", 373806689, Godot.Handle (Self),
         [Radius_Argument'Address], System.Null_Address);
   end Set_Vrs_Min_Radius;

   Get_Vrs_Strength_Bind : Runtime.Method_Cache;

   function Get_Vrs_Strength (Self : Godot.XRVRS.XRVRS) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Vrs_Strength_Bind, "XRVRS", "get_vrs_strength", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Vrs_Strength;

   Set_Vrs_Strength_Bind : Runtime.Method_Cache;

   procedure Set_Vrs_Strength (Self : Godot.XRVRS.XRVRS; Strength : Float) is
      Strength_Argument : aliased constant Long_Float := Long_Float (Strength);
   begin
      Runtime.Call (Set_Vrs_Strength_Bind, "XRVRS", "set_vrs_strength", 373806689, Godot.Handle (Self),
         [Strength_Argument'Address], System.Null_Address);
   end Set_Vrs_Strength;

   Get_Vrs_Render_Region_Bind : Runtime.Method_Cache;

   function Get_Vrs_Render_Region (Self : Godot.XRVRS.XRVRS) return Godot.Rect2i is
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call (Get_Vrs_Render_Region_Bind, "XRVRS", "get_vrs_render_region", 410525958, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Vrs_Render_Region;

   Set_Vrs_Render_Region_Bind : Runtime.Method_Cache;

   procedure Set_Vrs_Render_Region (Self : Godot.XRVRS.XRVRS; Render_Region : Godot.Rect2i) is
      Render_Region_Argument : aliased constant Godot.Rect2i := Render_Region;
   begin
      Runtime.Call (Set_Vrs_Render_Region_Bind, "XRVRS", "set_vrs_render_region", 1763793166, Godot.Handle (Self),
         [Render_Region_Argument'Address], System.Null_Address);
   end Set_Vrs_Render_Region;

   Make_Vrs_Texture_Bind : Runtime.Method_Cache;

   function Make_Vrs_Texture
     (Self        : Godot.XRVRS.XRVRS;
      Target_Size : Godot.Vector2;
      Eye_Foci    : Godot.PackedVector2Array) return Godot.RID is
      Target_Size_Argument : aliased constant Godot.Vector2 := Target_Size;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Make_Vrs_Texture_Bind, "XRVRS", "make_vrs_texture", 3647044786, Godot.Handle (Self),
         [Target_Size_Argument'Address, Eye_Foci.Value.Native'Address], Result'Address);
      return Result;
   end Make_Vrs_Texture;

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
         Class := Registry.New_Class (Name, "XRVRS", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("XRVRS", Godot.XRVRS.XRVRS'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.XRVRS;
