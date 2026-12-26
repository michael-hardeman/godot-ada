--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.PhysicsDirectSpaceState3DExtension is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Intersect_Ray (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      From_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 1);
      To_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
      Collision_Mask_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Collide_With_Bodies_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 4);
      Collide_With_Areas_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 5);
      Hit_From_Inside_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 6);
      Hit_Back_Faces_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 7);
      Pick_Ray_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 8);
      R_Result_Value : System.Address with Import, Address => Registry.Argument (Arguments, 9);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, From_Value, To_Value,
           Interfaces.Unsigned_32 (Collision_Mask_Value), Collide_With_Bodies_Value /= 0,
           Collide_With_Areas_Value /= 0, Hit_From_Inside_Value /= 0, Hit_Back_Faces_Value /= 0, Pick_Ray_Value /= 0,
           R_Result_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Intersect_Ray;

   procedure Intersect_Point (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Position_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 1);
      Collision_Mask_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Collide_With_Bodies_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
      Collide_With_Areas_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 4);
      R_Results_Value : System.Address with Import, Address => Registry.Argument (Arguments, 5);
      Max_Results_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 6);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, Position_Value, Interfaces.Unsigned_32 (Collision_Mask_Value),
           Collide_With_Bodies_Value /= 0, Collide_With_Areas_Value /= 0, R_Results_Value, Integer (Max_Results_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Intersect_Point;

   procedure Intersect_Shape (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shape_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Transform_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 2);
      Motion_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 3);
      Margin_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 4);
      Collision_Mask_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 5);
      Collide_With_Bodies_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 6);
      Collide_With_Areas_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 7);
      R_Result_Count_Value : System.Address with Import, Address => Registry.Argument (Arguments, 8);
      Max_Results_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 9);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, Shape_Rid_Value, Transform_Value, Motion_Value,
           Float (Margin_Value), Interfaces.Unsigned_32 (Collision_Mask_Value), Collide_With_Bodies_Value /= 0,
           Collide_With_Areas_Value /= 0, R_Result_Count_Value, Integer (Max_Results_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Intersect_Shape;

   procedure Cast_Motion (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shape_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Transform_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 2);
      Motion_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 3);
      Margin_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 4);
      Collision_Mask_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 5);
      Collide_With_Bodies_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 6);
      Collide_With_Areas_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 7);
      R_Closest_Safe_Value : System.Address with Import, Address => Registry.Argument (Arguments, 8);
      R_Closest_Unsafe_Value : System.Address with Import, Address => Registry.Argument (Arguments, 9);
      R_Info_Value : System.Address with Import, Address => Registry.Argument (Arguments, 10);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Shape_Rid_Value, Transform_Value, Motion_Value,
           Float (Margin_Value), Interfaces.Unsigned_32 (Collision_Mask_Value), Collide_With_Bodies_Value /= 0,
           Collide_With_Areas_Value /= 0, R_Closest_Safe_Value, R_Closest_Unsafe_Value, R_Info_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Cast_Motion;

   procedure Collide_Shape (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shape_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Transform_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 2);
      Motion_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 3);
      Margin_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 4);
      Collision_Mask_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 5);
      Collide_With_Bodies_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 6);
      Collide_With_Areas_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 7);
      R_Results_Value : System.Address with Import, Address => Registry.Argument (Arguments, 8);
      Max_Results_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 9);
      R_Result_Count_Value : System.Address with Import, Address => Registry.Argument (Arguments, 10);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Shape_Rid_Value, Transform_Value, Motion_Value,
           Float (Margin_Value), Interfaces.Unsigned_32 (Collision_Mask_Value), Collide_With_Bodies_Value /= 0,
           Collide_With_Areas_Value /= 0, R_Results_Value, Integer (Max_Results_Value), R_Result_Count_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Collide_Shape;

   procedure Rest_Info (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shape_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Transform_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 2);
      Motion_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 3);
      Margin_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 4);
      Collision_Mask_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 5);
      Collide_With_Bodies_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 6);
      Collide_With_Areas_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 7);
      R_Rest_Info_Value : System.Address with Import, Address => Registry.Argument (Arguments, 8);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Shape_Rid_Value, Transform_Value, Motion_Value,
           Float (Margin_Value), Interfaces.Unsigned_32 (Collision_Mask_Value), Collide_With_Bodies_Value /= 0,
           Collide_With_Areas_Value /= 0, R_Rest_Info_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Rest_Info;

   procedure Get_Closest_Point_To_Object_Volume (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Object_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Point_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self, Object_Value, Point_Value);
      begin
         Stored := Value;
      end;
   end Get_Closest_Point_To_Object_Volume;

end Godot.Virtuals.PhysicsDirectSpaceState3DExtension;
