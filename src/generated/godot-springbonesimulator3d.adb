--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Curve;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.Skeleton3D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;
with Godot.Virtuals.SkeletonModifier3D;

package body Godot.SpringBoneSimulator3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SpringBoneSimulator3D'Class is
   begin
      return SpringBoneSimulator3D'Class (Runtime.Construct_Object ("SpringBoneSimulator3D",
        SpringBoneSimulator3D'Tag));
   end Create;

   Set_Root_Bone_Name_Bind : Runtime.Method_Cache;

   procedure Set_Root_Bone_Name
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Bone_Name : Godot.GString) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Root_Bone_Name_Bind, "SpringBoneSimulator3D", "set_root_bone_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Name.Value.Native'Address],
         System.Null_Address);
   end Set_Root_Bone_Name;

   Get_Root_Bone_Name_Bind : Runtime.Method_Cache;

   function Get_Root_Bone_Name
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Root_Bone_Name_Bind, "SpringBoneSimulator3D", "get_root_bone_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Root_Bone_Name;

   Set_Root_Bone_Bind : Runtime.Method_Cache;

   procedure Set_Root_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Bone  : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
   begin
      Runtime.Call (Set_Root_Bone_Bind, "SpringBoneSimulator3D", "set_root_bone", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Argument'Address], System.Null_Address);
   end Set_Root_Bone;

   Get_Root_Bone_Bind : Runtime.Method_Cache;

   function Get_Root_Bone (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Root_Bone_Bind, "SpringBoneSimulator3D", "get_root_bone", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Root_Bone;

   Set_End_Bone_Name_Bind : Runtime.Method_Cache;

   procedure Set_End_Bone_Name
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Bone_Name : Godot.GString) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_End_Bone_Name_Bind, "SpringBoneSimulator3D", "set_end_bone_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Name.Value.Native'Address],
         System.Null_Address);
   end Set_End_Bone_Name;

   Get_End_Bone_Name_Bind : Runtime.Method_Cache;

   function Get_End_Bone_Name
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_End_Bone_Name_Bind, "SpringBoneSimulator3D", "get_end_bone_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_End_Bone_Name;

   Set_End_Bone_Bind : Runtime.Method_Cache;

   procedure Set_End_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Bone  : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
   begin
      Runtime.Call (Set_End_Bone_Bind, "SpringBoneSimulator3D", "set_end_bone", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Argument'Address], System.Null_Address);
   end Set_End_Bone;

   Get_End_Bone_Bind : Runtime.Method_Cache;

   function Get_End_Bone (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_End_Bone_Bind, "SpringBoneSimulator3D", "get_end_bone", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_End_Bone;

   Set_Extend_End_Bone_Bind : Runtime.Method_Cache;

   procedure Set_Extend_End_Bone
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Extend_End_Bone_Bind, "SpringBoneSimulator3D", "set_extend_end_bone", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Extend_End_Bone;

   Is_End_Bone_Extended_Bind : Runtime.Method_Cache;

   function Is_End_Bone_Extended
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_End_Bone_Extended_Bind, "SpringBoneSimulator3D", "is_end_bone_extended", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_End_Bone_Extended;

   Set_End_Bone_Direction_Bind : Runtime.Method_Cache;

   procedure Set_End_Bone_Direction
     (Self           : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index          : Integer;
      Bone_Direction : Godot.SkeletonModifier3D.BoneDirection) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Bone_Direction_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.SkeletonModifier3D.BoneDirection'Enum_Rep (Bone_Direction);
   begin
      Runtime.Call (Set_End_Bone_Direction_Bind, "SpringBoneSimulator3D", "set_end_bone_direction", 2838484201,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Direction_Argument'Address],
         System.Null_Address);
   end Set_End_Bone_Direction;

   Get_End_Bone_Direction_Bind : Runtime.Method_Cache;

   function Get_End_Bone_Direction
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.SkeletonModifier3D.BoneDirection is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_End_Bone_Direction_Bind, "SpringBoneSimulator3D", "get_end_bone_direction", 1843036459,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.SkeletonModifier3D.BoneDirection'Enum_Val (Result);
   end Get_End_Bone_Direction;

   Set_End_Bone_Length_Bind : Runtime.Method_Cache;

   procedure Set_End_Bone_Length
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Length : Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Length_Argument : aliased constant Long_Float := Long_Float (Length);
   begin
      Runtime.Call (Set_End_Bone_Length_Bind, "SpringBoneSimulator3D", "set_end_bone_length", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Length_Argument'Address],
         System.Null_Address);
   end Set_End_Bone_Length;

   Get_End_Bone_Length_Bind : Runtime.Method_Cache;

   function Get_End_Bone_Length
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_End_Bone_Length_Bind, "SpringBoneSimulator3D", "get_end_bone_length", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Float (Result);
   end Get_End_Bone_Length;

   Set_Center_From_Bind : Runtime.Method_Cache;

   procedure Set_Center_From
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Center_From : Godot.SpringBoneSimulator3D.CenterFrom) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Center_From_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.SpringBoneSimulator3D.CenterFrom'Enum_Rep (Center_From);
   begin
      Runtime.Call (Set_Center_From_Bind, "SpringBoneSimulator3D", "set_center_from", 2551505749,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Center_From_Argument'Address],
         System.Null_Address);
   end Set_Center_From;

   Get_Center_From_Bind : Runtime.Method_Cache;

   function Get_Center_From
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.SpringBoneSimulator3D.CenterFrom is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Center_From_Bind, "SpringBoneSimulator3D", "get_center_from", 2721930813,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.SpringBoneSimulator3D.CenterFrom'Enum_Val (Result);
   end Get_Center_From;

   Set_Center_Node_Bind : Runtime.Method_Cache;

   procedure Set_Center_Node
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Node_Path : Godot.NodePath) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Center_Node_Bind, "SpringBoneSimulator3D", "set_center_node", 2761262315,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Node_Path.Value.Native'Address],
         System.Null_Address);
   end Set_Center_Node;

   Get_Center_Node_Bind : Runtime.Method_Cache;

   function Get_Center_Node
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.NodePath is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Center_Node_Bind, "SpringBoneSimulator3D", "get_center_node", 408788394,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Center_Node;

   Set_Center_Bone_Name_Bind : Runtime.Method_Cache;

   procedure Set_Center_Bone_Name
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Bone_Name : Godot.GString) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Center_Bone_Name_Bind, "SpringBoneSimulator3D", "set_center_bone_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Name.Value.Native'Address],
         System.Null_Address);
   end Set_Center_Bone_Name;

   Get_Center_Bone_Name_Bind : Runtime.Method_Cache;

   function Get_Center_Bone_Name
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Center_Bone_Name_Bind, "SpringBoneSimulator3D", "get_center_bone_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Center_Bone_Name;

   Set_Center_Bone_Bind : Runtime.Method_Cache;

   procedure Set_Center_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Bone  : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
   begin
      Runtime.Call (Set_Center_Bone_Bind, "SpringBoneSimulator3D", "set_center_bone", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Argument'Address], System.Null_Address);
   end Set_Center_Bone;

   Get_Center_Bone_Bind : Runtime.Method_Cache;

   function Get_Center_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Center_Bone_Bind, "SpringBoneSimulator3D", "get_center_bone", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Center_Bone;

   Set_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Radius
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Radius : Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Radius_Bind, "SpringBoneSimulator3D", "set_radius", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Radius_Argument'Address],
         System.Null_Address);
   end Set_Radius;

   Get_Radius_Bind : Runtime.Method_Cache;

   function Get_Radius (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Radius_Bind, "SpringBoneSimulator3D", "get_radius", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Radius;

   Set_Rotation_Axis_Bind : Runtime.Method_Cache;

   procedure Set_Rotation_Axis
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Axis  : Godot.SkeletonModifier3D.RotationAxis) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Axis_Argument : aliased constant Interfaces.Integer_64 := Godot.SkeletonModifier3D.RotationAxis'Enum_Rep (Axis);
   begin
      Runtime.Call (Set_Rotation_Axis_Bind, "SpringBoneSimulator3D", "set_rotation_axis", 1539703856,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Axis_Argument'Address], System.Null_Address);
   end Set_Rotation_Axis;

   Get_Rotation_Axis_Bind : Runtime.Method_Cache;

   function Get_Rotation_Axis
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.SkeletonModifier3D.RotationAxis is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Rotation_Axis_Bind, "SpringBoneSimulator3D", "get_rotation_axis", 2844851118,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.SkeletonModifier3D.RotationAxis'Enum_Val (Result);
   end Get_Rotation_Axis;

   Set_Rotation_Axis_Vector_Bind : Runtime.Method_Cache;

   procedure Set_Rotation_Axis_Vector
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Vector : Godot.Vector3) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Vector_Argument : aliased constant Godot.Vector3 := Vector;
   begin
      Runtime.Call (Set_Rotation_Axis_Vector_Bind, "SpringBoneSimulator3D", "set_rotation_axis_vector", 1530502735,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Vector_Argument'Address],
         System.Null_Address);
   end Set_Rotation_Axis_Vector;

   Get_Rotation_Axis_Vector_Bind : Runtime.Method_Cache;

   function Get_Rotation_Axis_Vector
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Vector3 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Rotation_Axis_Vector_Bind, "SpringBoneSimulator3D", "get_rotation_axis_vector", 711720468,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result;
   end Get_Rotation_Axis_Vector;

   Set_Radius_Damping_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Radius_Damping_Curve
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Curve_Value_Argument : aliased constant System.Address := Godot.Handle (Curve_Value);
   begin
      Runtime.Call (Set_Radius_Damping_Curve_Bind, "SpringBoneSimulator3D", "set_radius_damping_curve", 1447180063,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Curve_Value_Argument'Address],
         System.Null_Address);
   end Set_Radius_Damping_Curve;

   Get_Radius_Damping_Curve_Bind : Runtime.Method_Cache;

   function Get_Radius_Damping_Curve
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Curve.Curve'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Radius_Damping_Curve_Bind, "SpringBoneSimulator3D", "get_radius_damping_curve", 747537754,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.Curve.Curve'Class (Runtime.Wrap (Result, Godot.Curve.Curve'Tag, Owned => True));
   end Get_Radius_Damping_Curve;

   Set_Stiffness_Bind : Runtime.Method_Cache;

   procedure Set_Stiffness
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Stiffness : Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Stiffness_Argument : aliased constant Long_Float := Long_Float (Stiffness);
   begin
      Runtime.Call (Set_Stiffness_Bind, "SpringBoneSimulator3D", "set_stiffness", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Stiffness_Argument'Address],
         System.Null_Address);
   end Set_Stiffness;

   Get_Stiffness_Bind : Runtime.Method_Cache;

   function Get_Stiffness (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Stiffness_Bind, "SpringBoneSimulator3D", "get_stiffness", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Stiffness;

   Set_Stiffness_Damping_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Stiffness_Damping_Curve
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Curve_Value_Argument : aliased constant System.Address := Godot.Handle (Curve_Value);
   begin
      Runtime.Call (Set_Stiffness_Damping_Curve_Bind, "SpringBoneSimulator3D", "set_stiffness_damping_curve",
         1447180063, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Curve_Value_Argument'Address],
         System.Null_Address);
   end Set_Stiffness_Damping_Curve;

   Get_Stiffness_Damping_Curve_Bind : Runtime.Method_Cache;

   function Get_Stiffness_Damping_Curve
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Curve.Curve'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Stiffness_Damping_Curve_Bind, "SpringBoneSimulator3D", "get_stiffness_damping_curve",
         747537754, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.Curve.Curve'Class (Runtime.Wrap (Result, Godot.Curve.Curve'Tag, Owned => True));
   end Get_Stiffness_Damping_Curve;

   Set_Drag_Bind : Runtime.Method_Cache;

   procedure Set_Drag
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Drag  : Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Drag_Argument : aliased constant Long_Float := Long_Float (Drag);
   begin
      Runtime.Call (Set_Drag_Bind, "SpringBoneSimulator3D", "set_drag", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Drag_Argument'Address], System.Null_Address);
   end Set_Drag;

   Get_Drag_Bind : Runtime.Method_Cache;

   function Get_Drag (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Drag_Bind, "SpringBoneSimulator3D", "get_drag", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Drag;

   Set_Drag_Damping_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Drag_Damping_Curve
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Curve_Value_Argument : aliased constant System.Address := Godot.Handle (Curve_Value);
   begin
      Runtime.Call (Set_Drag_Damping_Curve_Bind, "SpringBoneSimulator3D", "set_drag_damping_curve", 1447180063,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Curve_Value_Argument'Address],
         System.Null_Address);
   end Set_Drag_Damping_Curve;

   Get_Drag_Damping_Curve_Bind : Runtime.Method_Cache;

   function Get_Drag_Damping_Curve
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Curve.Curve'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Drag_Damping_Curve_Bind, "SpringBoneSimulator3D", "get_drag_damping_curve", 747537754,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.Curve.Curve'Class (Runtime.Wrap (Result, Godot.Curve.Curve'Tag, Owned => True));
   end Get_Drag_Damping_Curve;

   Set_Gravity_Bind : Runtime.Method_Cache;

   procedure Set_Gravity
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Gravity : Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Gravity_Argument : aliased constant Long_Float := Long_Float (Gravity);
   begin
      Runtime.Call (Set_Gravity_Bind, "SpringBoneSimulator3D", "set_gravity", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Gravity_Argument'Address],
         System.Null_Address);
   end Set_Gravity;

   Get_Gravity_Bind : Runtime.Method_Cache;

   function Get_Gravity (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Gravity_Bind, "SpringBoneSimulator3D", "get_gravity", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Gravity;

   Set_Gravity_Damping_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Gravity_Damping_Curve
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Curve_Value_Argument : aliased constant System.Address := Godot.Handle (Curve_Value);
   begin
      Runtime.Call (Set_Gravity_Damping_Curve_Bind, "SpringBoneSimulator3D", "set_gravity_damping_curve", 1447180063,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Curve_Value_Argument'Address],
         System.Null_Address);
   end Set_Gravity_Damping_Curve;

   Get_Gravity_Damping_Curve_Bind : Runtime.Method_Cache;

   function Get_Gravity_Damping_Curve
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Curve.Curve'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Gravity_Damping_Curve_Bind, "SpringBoneSimulator3D", "get_gravity_damping_curve", 747537754,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.Curve.Curve'Class (Runtime.Wrap (Result, Godot.Curve.Curve'Tag, Owned => True));
   end Get_Gravity_Damping_Curve;

   Set_Gravity_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Gravity_Direction
     (Self              : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index             : Integer;
      Gravity_Direction : Godot.Vector3) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Gravity_Direction_Argument : aliased constant Godot.Vector3 := Gravity_Direction;
   begin
      Runtime.Call (Set_Gravity_Direction_Bind, "SpringBoneSimulator3D", "set_gravity_direction", 1530502735,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Gravity_Direction_Argument'Address],
         System.Null_Address);
   end Set_Gravity_Direction;

   Get_Gravity_Direction_Bind : Runtime.Method_Cache;

   function Get_Gravity_Direction
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Vector3 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Gravity_Direction_Bind, "SpringBoneSimulator3D", "get_gravity_direction", 711720468,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result;
   end Get_Gravity_Direction;

   Set_Setting_Count_Bind : Runtime.Method_Cache;

   procedure Set_Setting_Count (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Setting_Count_Bind, "SpringBoneSimulator3D", "set_setting_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Count_Argument'Address], System.Null_Address);
   end Set_Setting_Count;

   Get_Setting_Count_Bind : Runtime.Method_Cache;

   function Get_Setting_Count (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Setting_Count_Bind, "SpringBoneSimulator3D", "get_setting_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Setting_Count;

   Clear_Settings_Bind : Runtime.Method_Cache;

   procedure Clear_Settings (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D) is
   begin
      Runtime.Call (Clear_Settings_Bind, "SpringBoneSimulator3D", "clear_settings", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Settings;

   Set_Individual_Config_Bind : Runtime.Method_Cache;

   procedure Set_Individual_Config
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Individual_Config_Bind, "SpringBoneSimulator3D", "set_individual_config", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Individual_Config;

   Is_Config_Individual_Bind : Runtime.Method_Cache;

   function Is_Config_Individual
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Config_Individual_Bind, "SpringBoneSimulator3D", "is_config_individual", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Config_Individual;

   Get_Joint_Bone_Name_Bind : Runtime.Method_Cache;

   function Get_Joint_Bone_Name
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Joint_Bone_Name_Bind, "SpringBoneSimulator3D", "get_joint_bone_name", 1391810591,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Joint_Bone_Name;

   Get_Joint_Bone_Bind : Runtime.Method_Cache;

   function Get_Joint_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Joint_Bone_Bind, "SpringBoneSimulator3D", "get_joint_bone", 3175239445,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Joint_Bone;

   Set_Joint_Rotation_Axis_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Rotation_Axis
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer;
      Axis  : Godot.SkeletonModifier3D.RotationAxis) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Axis_Argument : aliased constant Interfaces.Integer_64 := Godot.SkeletonModifier3D.RotationAxis'Enum_Rep (Axis);
   begin
      Runtime.Call (Set_Joint_Rotation_Axis_Bind, "SpringBoneSimulator3D", "set_joint_rotation_axis", 1391134969,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address,
         Axis_Argument'Address], System.Null_Address);
   end Set_Joint_Rotation_Axis;

   Get_Joint_Rotation_Axis_Bind : Runtime.Method_Cache;

   function Get_Joint_Rotation_Axis
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Godot.SkeletonModifier3D.RotationAxis is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Joint_Rotation_Axis_Bind, "SpringBoneSimulator3D", "get_joint_rotation_axis", 3312594080,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address], Result'Address);
      return Godot.SkeletonModifier3D.RotationAxis'Enum_Val (Result);
   end Get_Joint_Rotation_Axis;

   Set_Joint_Rotation_Axis_Vector_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Rotation_Axis_Vector
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Joint  : Integer;
      Vector : Godot.Vector3) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Vector_Argument : aliased constant Godot.Vector3 := Vector;
   begin
      Runtime.Call (Set_Joint_Rotation_Axis_Vector_Bind, "SpringBoneSimulator3D", "set_joint_rotation_axis_vector",
         2866752138, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address,
         Vector_Argument'Address], System.Null_Address);
   end Set_Joint_Rotation_Axis_Vector;

   Get_Joint_Rotation_Axis_Vector_Bind : Runtime.Method_Cache;

   function Get_Joint_Rotation_Axis_Vector
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Godot.Vector3 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Joint_Rotation_Axis_Vector_Bind, "SpringBoneSimulator3D", "get_joint_rotation_axis_vector",
         1592972041, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address],
         Result'Address);
      return Result;
   end Get_Joint_Rotation_Axis_Vector;

   Set_Joint_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Radius
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Joint  : Integer;
      Radius : Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Joint_Radius_Bind, "SpringBoneSimulator3D", "set_joint_radius", 3506521499,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address,
         Radius_Argument'Address], System.Null_Address);
   end Set_Joint_Radius;

   Get_Joint_Radius_Bind : Runtime.Method_Cache;

   function Get_Joint_Radius
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Joint_Radius_Bind, "SpringBoneSimulator3D", "get_joint_radius", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Joint_Radius;

   Set_Joint_Stiffness_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Stiffness
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Joint     : Integer;
      Stiffness : Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Stiffness_Argument : aliased constant Long_Float := Long_Float (Stiffness);
   begin
      Runtime.Call (Set_Joint_Stiffness_Bind, "SpringBoneSimulator3D", "set_joint_stiffness", 3506521499,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address,
         Stiffness_Argument'Address], System.Null_Address);
   end Set_Joint_Stiffness;

   Get_Joint_Stiffness_Bind : Runtime.Method_Cache;

   function Get_Joint_Stiffness
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Joint_Stiffness_Bind, "SpringBoneSimulator3D", "get_joint_stiffness", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Joint_Stiffness;

   Set_Joint_Drag_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Drag
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer;
      Drag  : Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Drag_Argument : aliased constant Long_Float := Long_Float (Drag);
   begin
      Runtime.Call (Set_Joint_Drag_Bind, "SpringBoneSimulator3D", "set_joint_drag", 3506521499,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address,
         Drag_Argument'Address], System.Null_Address);
   end Set_Joint_Drag;

   Get_Joint_Drag_Bind : Runtime.Method_Cache;

   function Get_Joint_Drag
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Joint_Drag_Bind, "SpringBoneSimulator3D", "get_joint_drag", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Joint_Drag;

   Set_Joint_Gravity_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Gravity
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Joint   : Integer;
      Gravity : Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Gravity_Argument : aliased constant Long_Float := Long_Float (Gravity);
   begin
      Runtime.Call (Set_Joint_Gravity_Bind, "SpringBoneSimulator3D", "set_joint_gravity", 3506521499,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address,
         Gravity_Argument'Address], System.Null_Address);
   end Set_Joint_Gravity;

   Get_Joint_Gravity_Bind : Runtime.Method_Cache;

   function Get_Joint_Gravity
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Joint_Gravity_Bind, "SpringBoneSimulator3D", "get_joint_gravity", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Joint_Gravity;

   Set_Joint_Gravity_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Gravity_Direction
     (Self              : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index             : Integer;
      Joint             : Integer;
      Gravity_Direction : Godot.Vector3) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Gravity_Direction_Argument : aliased constant Godot.Vector3 := Gravity_Direction;
   begin
      Runtime.Call (Set_Joint_Gravity_Direction_Bind, "SpringBoneSimulator3D", "set_joint_gravity_direction",
         2866752138, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address,
         Gravity_Direction_Argument'Address], System.Null_Address);
   end Set_Joint_Gravity_Direction;

   Get_Joint_Gravity_Direction_Bind : Runtime.Method_Cache;

   function Get_Joint_Gravity_Direction
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Godot.Vector3 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Joint_Gravity_Direction_Bind, "SpringBoneSimulator3D", "get_joint_gravity_direction",
         1592972041, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address],
         Result'Address);
      return Result;
   end Get_Joint_Gravity_Direction;

   Get_Joint_Count_Bind : Runtime.Method_Cache;

   function Get_Joint_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Joint_Count_Bind, "SpringBoneSimulator3D", "get_joint_count", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Joint_Count;

   Set_Enable_All_Child_Collisions_Bind : Runtime.Method_Cache;

   procedure Set_Enable_All_Child_Collisions
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Enable_All_Child_Collisions_Bind, "SpringBoneSimulator3D", "set_enable_all_child_collisions",
         300928843, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Enable_All_Child_Collisions;

   Are_All_Child_Collisions_Enabled_Bind : Runtime.Method_Cache;

   function Are_All_Child_Collisions_Enabled
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Are_All_Child_Collisions_Enabled_Bind, "SpringBoneSimulator3D",
         "are_all_child_collisions_enabled", 1116898809, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Are_All_Child_Collisions_Enabled;

   Set_Exclude_Collision_Path_Bind : Runtime.Method_Cache;

   procedure Set_Exclude_Collision_Path
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Collision : Integer;
      Node_Path : Godot.NodePath) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Collision_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision);
   begin
      Runtime.Call (Set_Exclude_Collision_Path_Bind, "SpringBoneSimulator3D", "set_exclude_collision_path", 132481804,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Collision_Argument'Address,
         Node_Path.Value.Native'Address], System.Null_Address);
   end Set_Exclude_Collision_Path;

   Get_Exclude_Collision_Path_Bind : Runtime.Method_Cache;

   function Get_Exclude_Collision_Path
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Collision : Integer) return Godot.NodePath is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Collision_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Exclude_Collision_Path_Bind, "SpringBoneSimulator3D", "get_exclude_collision_path", 464924783,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Collision_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Exclude_Collision_Path;

   Set_Exclude_Collision_Count_Bind : Runtime.Method_Cache;

   procedure Set_Exclude_Collision_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Count : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Exclude_Collision_Count_Bind, "SpringBoneSimulator3D", "set_exclude_collision_count",
         3937882851, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Count_Argument'Address],
         System.Null_Address);
   end Set_Exclude_Collision_Count;

   Get_Exclude_Collision_Count_Bind : Runtime.Method_Cache;

   function Get_Exclude_Collision_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Exclude_Collision_Count_Bind, "SpringBoneSimulator3D", "get_exclude_collision_count",
         923996154, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Exclude_Collision_Count;

   Clear_Exclude_Collisions_Bind : Runtime.Method_Cache;

   procedure Clear_Exclude_Collisions (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Clear_Exclude_Collisions_Bind, "SpringBoneSimulator3D", "clear_exclude_collisions", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], System.Null_Address);
   end Clear_Exclude_Collisions;

   Set_Collision_Path_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Path
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Collision : Integer;
      Node_Path : Godot.NodePath) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Collision_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision);
   begin
      Runtime.Call (Set_Collision_Path_Bind, "SpringBoneSimulator3D", "set_collision_path", 132481804,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Collision_Argument'Address,
         Node_Path.Value.Native'Address], System.Null_Address);
   end Set_Collision_Path;

   Get_Collision_Path_Bind : Runtime.Method_Cache;

   function Get_Collision_Path
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Collision : Integer) return Godot.NodePath is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Collision_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Collision_Path_Bind, "SpringBoneSimulator3D", "get_collision_path", 464924783,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Collision_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Collision_Path;

   Set_Collision_Count_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Count : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Collision_Count_Bind, "SpringBoneSimulator3D", "set_collision_count", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Count_Argument'Address], System.Null_Address);
   end Set_Collision_Count;

   Get_Collision_Count_Bind : Runtime.Method_Cache;

   function Get_Collision_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Count_Bind, "SpringBoneSimulator3D", "get_collision_count", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Collision_Count;

   Clear_Collisions_Bind : Runtime.Method_Cache;

   procedure Clear_Collisions (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Clear_Collisions_Bind, "SpringBoneSimulator3D", "clear_collisions", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], System.Null_Address);
   end Clear_Collisions;

   Set_External_Force_Bind : Runtime.Method_Cache;

   procedure Set_External_Force (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Force : Godot.Vector3) is
      Force_Argument : aliased constant Godot.Vector3 := Force;
   begin
      Runtime.Call (Set_External_Force_Bind, "SpringBoneSimulator3D", "set_external_force", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Argument'Address], System.Null_Address);
   end Set_External_Force;

   Get_External_Force_Bind : Runtime.Method_Cache;

   function Get_External_Force (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_External_Force_Bind, "SpringBoneSimulator3D", "get_external_force", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_External_Force;

   Set_Mutable_Bone_Axes_Bind : Runtime.Method_Cache;

   procedure Set_Mutable_Bone_Axes (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Mutable_Bone_Axes_Bind, "SpringBoneSimulator3D", "set_mutable_bone_axes", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Mutable_Bone_Axes;

   Are_Bone_Axes_Mutable_Bind : Runtime.Method_Cache;

   function Are_Bone_Axes_Mutable (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Are_Bone_Axes_Mutable_Bind, "SpringBoneSimulator3D", "are_bone_axes_mutable", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Are_Bone_Axes_Mutable;

   Reset_Bind : Runtime.Method_Cache;

   procedure Reset (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D) is
   begin
      Runtime.Call (Reset_Bind, "SpringBoneSimulator3D", "reset", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reset;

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
      Process_Modification_With_Delta_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process_Modification_With_Delta;
      procedure Process_Modification_With_Delta_Thunk
        is new Godot.Virtuals.SkeletonModifier3D.Process_Modification_With_Delta
          (Extended, Process_Modification_With_Delta_Callback);
      Process_Modification_Callback :
        access procedure
          (Self : in out Extended) := Process_Modification;
      procedure Process_Modification_Thunk
        is new Godot.Virtuals.SkeletonModifier3D.Process_Modification
          (Extended, Process_Modification_Callback);
      Skeleton_Changed_Callback :
        access procedure
          (Self         : in out Extended;
           Old_Skeleton : Godot.Skeleton3D.Skeleton3D'Class;
           New_Skeleton : Godot.Skeleton3D.Skeleton3D'Class) := Skeleton_Changed;
      procedure Skeleton_Changed_Thunk
        is new Godot.Virtuals.SkeletonModifier3D.Skeleton_Changed
          (Extended, Skeleton_Changed_Callback);
      Validate_Bone_Names_Callback :
        access procedure
          (Self : in out Extended) := Validate_Bone_Names;
      procedure Validate_Bone_Names_Thunk
        is new Godot.Virtuals.SkeletonModifier3D.Validate_Bone_Names
          (Extended, Validate_Bone_Names_Callback);
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "SpringBoneSimulator3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Process_Modification_With_Delta /= null then
            Registry.Add_Virtual (Class, "_process_modification_with_delta",
              Process_Modification_With_Delta_Thunk'Unrestricted_Access);
         end if;
         if Process_Modification /= null then
            Registry.Add_Virtual (Class, "_process_modification", Process_Modification_Thunk'Unrestricted_Access);
         end if;
         if Skeleton_Changed /= null then
            Registry.Add_Virtual (Class, "_skeleton_changed", Skeleton_Changed_Thunk'Unrestricted_Access);
         end if;
         if Validate_Bone_Names /= null then
            Registry.Add_Virtual (Class, "_validate_bone_names", Validate_Bone_Names_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("SpringBoneSimulator3D", Godot.SpringBoneSimulator3D.SpringBoneSimulator3D'Tag,
        Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.SpringBoneSimulator3D;
