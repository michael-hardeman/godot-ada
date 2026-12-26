--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.XRFaceTracker is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.XRFaceTracker.XRFaceTracker do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return XRFaceTracker'Class is
   begin
      return XRFaceTracker'Class (Runtime.Construct_Object ("XRFaceTracker", XRFaceTracker'Tag, Counted => True));
   end Create;

   Get_Blend_Shape_Bind : Runtime.Method_Cache;

   function Get_Blend_Shape
     (Self        : Godot.XRFaceTracker.XRFaceTracker;
      Blend_Shape : Godot.XRFaceTracker.BlendShapeEntry) return Float is
      Blend_Shape_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.XRFaceTracker.BlendShapeEntry'Enum_Rep (Blend_Shape);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Blend_Shape_Bind, "XRFaceTracker", "get_blend_shape", 330010046, Godot.Handle (Self),
         [Blend_Shape_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Blend_Shape;

   Set_Blend_Shape_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Shape
     (Self        : Godot.XRFaceTracker.XRFaceTracker;
      Blend_Shape : Godot.XRFaceTracker.BlendShapeEntry;
      Weight      : Float) is
      Blend_Shape_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.XRFaceTracker.BlendShapeEntry'Enum_Rep (Blend_Shape);
      Weight_Argument : aliased constant Long_Float := Long_Float (Weight);
   begin
      Runtime.Call (Set_Blend_Shape_Bind, "XRFaceTracker", "set_blend_shape", 2352588791, Godot.Handle (Self),
         [Blend_Shape_Argument'Address, Weight_Argument'Address], System.Null_Address);
   end Set_Blend_Shape;

   Get_Blend_Shapes_Bind : Runtime.Method_Cache;

   function Get_Blend_Shapes (Self : Godot.XRFaceTracker.XRFaceTracker) return Godot.PackedFloat32Array is
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Get_Blend_Shapes_Bind, "XRFaceTracker", "get_blend_shapes", 675695659, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Blend_Shapes;

   Set_Blend_Shapes_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Shapes (Self : Godot.XRFaceTracker.XRFaceTracker; Weights : Godot.PackedFloat32Array) is
   begin
      Runtime.Call (Set_Blend_Shapes_Bind, "XRFaceTracker", "set_blend_shapes", 2899603908, Godot.Handle (Self),
         [Weights.Value.Native'Address], System.Null_Address);
   end Set_Blend_Shapes;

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
         Class := Registry.New_Class (Name, "XRFaceTracker", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("XRFaceTracker", Godot.XRFaceTracker.XRFaceTracker'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.XRFaceTracker;
