--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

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
      return XRFaceTracker'Class (Runtime.Construct_Object ("XRFaceTracker", XRFaceTracker'Tag));
   end Create;

   Get_Blend_Shape_Bind : Runtime.Method_Cache;

   function Get_Blend_Shape
     (Self        : Godot.XRFaceTracker.XRFaceTracker;
      Blend_Shape : Godot.XRFaceTracker.BlendShapeEntry) return Float is
      Blend_Shape_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.XRFaceTracker.BlendShapeEntry'Enum_Rep (Blend_Shape);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Blend_Shape_Bind, "XRFaceTracker", "get_blend_shape", 330010046,
         Runtime.Not_Null (Godot.Handle (Self)), [Blend_Shape_Argument'Address], Result'Address);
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
      Runtime.Call (Set_Blend_Shape_Bind, "XRFaceTracker", "set_blend_shape", 2352588791,
         Runtime.Not_Null (Godot.Handle (Self)), [Blend_Shape_Argument'Address, Weight_Argument'Address],
         System.Null_Address);
   end Set_Blend_Shape;

   Get_Blend_Shapes_Bind : Runtime.Method_Cache;

   function Get_Blend_Shapes (Self : Godot.XRFaceTracker.XRFaceTracker) return Godot.PackedFloat32Array is
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Get_Blend_Shapes_Bind, "XRFaceTracker", "get_blend_shapes", 675695659,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Blend_Shapes;

   Set_Blend_Shapes_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Shapes (Self : Godot.XRFaceTracker.XRFaceTracker; Weights : Godot.PackedFloat32Array) is
   begin
      Runtime.Call (Set_Blend_Shapes_Bind, "XRFaceTracker", "set_blend_shapes", 2899603908,
         Runtime.Not_Null (Godot.Handle (Self)), [Weights.Value.Native'Address], System.Null_Address);
   end Set_Blend_Shapes;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("XRFaceTracker", Godot.XRFaceTracker.XRFaceTracker'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.XRFaceTracker;
