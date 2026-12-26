--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.PhysicsServer2DExtension is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure World_Boundary_Shape_Create (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end World_Boundary_Shape_Create;

   procedure Separation_Ray_Shape_Create (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Separation_Ray_Shape_Create;

   procedure Segment_Shape_Create (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Segment_Shape_Create;

   procedure Circle_Shape_Create (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Circle_Shape_Create;

   procedure Rectangle_Shape_Create (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Rectangle_Shape_Create;

   procedure Capsule_Shape_Create (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Capsule_Shape_Create;

   procedure Convex_Polygon_Shape_Create (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Convex_Polygon_Shape_Create;

   procedure Concave_Polygon_Shape_Create (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Concave_Polygon_Shape_Create;

   procedure Shape_Set_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shape_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shape_Value, Godot.Variant_At (Registry.Argument (Arguments, 2)));
   end Shape_Set_Data;

   procedure Shape_Set_Custom_Solver_Bias (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shape_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Bias_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shape_Value, Float (Bias_Value));
   end Shape_Set_Custom_Solver_Bias;

   procedure Shape_Get_Type (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shape_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.PhysicsServer2D.ShapeType := Callback (Self, Shape_Value);
      begin
         Stored := Godot.PhysicsServer2D.ShapeType'Enum_Rep (Value);
      end;
   end Shape_Get_Type;

   procedure Shape_Get_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shape_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Shape_Value));
   end Shape_Get_Data;

   procedure Shape_Get_Custom_Solver_Bias (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shape_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self, Shape_Value);
      begin
         Stored := Long_Float (Value);
      end;
   end Shape_Get_Custom_Solver_Bias;

   procedure Shape_Collide (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shape_A_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Xform_A_Value : Godot.Transform2D with Import, Address => Registry.Argument (Arguments, 2);
      Motion_A_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 3);
      Shape_B_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 4);
      Xform_B_Value : Godot.Transform2D with Import, Address => Registry.Argument (Arguments, 5);
      Motion_B_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 6);
      R_Results_Value : System.Address with Import, Address => Registry.Argument (Arguments, 7);
      Result_Max_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 8);
      R_Result_Count_Value : System.Address with Import, Address => Registry.Argument (Arguments, 9);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Shape_A_Value, Xform_A_Value, Motion_A_Value, Shape_B_Value,
           Xform_B_Value, Motion_B_Value, R_Results_Value, Integer (Result_Max_Value), R_Result_Count_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Shape_Collide;

   procedure Space_Create (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Space_Create;

   procedure Space_Set_Active (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Space_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Active_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Space_Value, Active_Value /= 0);
   end Space_Set_Active;

   procedure Space_Is_Active (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Space_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Space_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Space_Is_Active;

   procedure Space_Set_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Space_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Value_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Space_Value, Godot.PhysicsServer2D.SpaceParameter'Enum_Val (Param_Value), Float (Value_Value));
   end Space_Set_Param;

   procedure Space_Get_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Space_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self, Space_Value,
           Godot.PhysicsServer2D.SpaceParameter'Enum_Val (Param_Value));
      begin
         Stored := Long_Float (Value);
      end;
   end Space_Get_Param;

   procedure Space_Get_Direct_State (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Space_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Class := Callback (Self,
           Space_Value);
      begin
         Stored := Godot.Handle (Value);
      end;
   end Space_Get_Direct_State;

   procedure Space_Set_Debug_Contacts (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Space_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Max_Contacts_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Space_Value, Integer (Max_Contacts_Value));
   end Space_Set_Debug_Contacts;

   procedure Space_Get_Contacts (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Space_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Space_Value));
   end Space_Get_Contacts;

   procedure Space_Get_Contact_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Space_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, Space_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Space_Get_Contact_Count;

   procedure Area_Create (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Area_Create;

   procedure Area_Set_Space (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Space_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Space_Value);
   end Area_Set_Space;

   procedure Area_Get_Space (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self, Area_Value);
      begin
         Stored := Value;
      end;
   end Area_Get_Space;

   procedure Area_Add_Shape (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shape_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
      Transform_Value : Godot.Transform2D with Import, Address => Registry.Argument (Arguments, 3);
      Disabled_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Shape_Value, Transform_Value, Disabled_Value /= 0);
   end Area_Add_Shape;

   procedure Area_Set_Shape (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Shape_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Integer (Shape_Idx_Value), Shape_Value);
   end Area_Set_Shape;

   procedure Area_Set_Shape_Transform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Transform_Value : Godot.Transform2D with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Integer (Shape_Idx_Value), Transform_Value);
   end Area_Set_Shape_Transform;

   procedure Area_Set_Shape_Disabled (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Disabled_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Integer (Shape_Idx_Value), Disabled_Value /= 0);
   end Area_Set_Shape_Disabled;

   procedure Area_Get_Shape_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, Area_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Area_Get_Shape_Count;

   procedure Area_Get_Shape (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self, Area_Value, Integer (Shape_Idx_Value));
      begin
         Stored := Value;
      end;
   end Area_Get_Shape;

   procedure Area_Get_Shape_Transform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Transform2D with Import, Address => Result;
         Value  : constant Godot.Transform2D := Callback (Self, Area_Value, Integer (Shape_Idx_Value));
      begin
         Stored := Value;
      end;
   end Area_Get_Shape_Transform;

   procedure Area_Remove_Shape (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Integer (Shape_Idx_Value));
   end Area_Remove_Shape;

   procedure Area_Clear_Shapes (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value);
   end Area_Clear_Shapes;

   procedure Area_Attach_Object_Instance_Id (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Runtime.To_Unsigned_64 (Id_Value));
   end Area_Attach_Object_Instance_Id;

   procedure Area_Get_Object_Instance_Id (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Area_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Area_Get_Object_Instance_Id;

   procedure Area_Attach_Canvas_Instance_Id (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Runtime.To_Unsigned_64 (Id_Value));
   end Area_Attach_Canvas_Instance_Id;

   procedure Area_Get_Canvas_Instance_Id (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Area_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Area_Get_Canvas_Instance_Id;

   procedure Area_Set_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Godot.PhysicsServer2D.AreaParameter'Enum_Val (Param_Value),
        Godot.Variant_At (Registry.Argument (Arguments, 3)));
   end Area_Set_Param;

   procedure Area_Set_Transform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Transform_Value : Godot.Transform2D with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Transform_Value);
   end Area_Set_Transform;

   procedure Area_Get_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Area_Value, Godot.PhysicsServer2D.AreaParameter'Enum_Val (Param_Value)));
   end Area_Get_Param;

   procedure Area_Get_Transform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Transform2D with Import, Address => Result;
         Value  : constant Godot.Transform2D := Callback (Self, Area_Value);
      begin
         Stored := Value;
      end;
   end Area_Get_Transform;

   procedure Area_Set_Collision_Layer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Layer_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Interfaces.Unsigned_32 (Layer_Value));
   end Area_Set_Collision_Layer;

   procedure Area_Get_Collision_Layer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_32 := Callback (Self, Area_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Area_Get_Collision_Layer;

   procedure Area_Set_Collision_Mask (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Mask_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Interfaces.Unsigned_32 (Mask_Value));
   end Area_Set_Collision_Mask;

   procedure Area_Get_Collision_Mask (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_32 := Callback (Self, Area_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Area_Get_Collision_Mask;

   procedure Area_Set_Monitorable (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Monitorable_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Monitorable_Value /= 0);
   end Area_Set_Monitorable;

   procedure Area_Set_Pickable (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Pickable_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Pickable_Value /= 0);
   end Area_Set_Pickable;

   procedure Area_Set_Monitor_Callback (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Godot.Callable_At (Registry.Argument (Arguments, 2)));
   end Area_Set_Monitor_Callback;

   procedure Area_Set_Area_Monitor_Callback (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Godot.Callable_At (Registry.Argument (Arguments, 2)));
   end Area_Set_Area_Monitor_Callback;

   procedure Body_Create (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Body_Create;

   procedure Body_Set_Space (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Space_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Space_Value);
   end Body_Set_Space;

   procedure Body_Get_Space (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self, Body_Value_Value);
      begin
         Stored := Value;
      end;
   end Body_Get_Space;

   procedure Body_Set_Mode (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Mode_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Godot.PhysicsServer2D.BodyMode'Enum_Val (Mode_Value));
   end Body_Set_Mode;

   procedure Body_Get_Mode (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.PhysicsServer2D.BodyMode := Callback (Self, Body_Value_Value);
      begin
         Stored := Godot.PhysicsServer2D.BodyMode'Enum_Rep (Value);
      end;
   end Body_Get_Mode;

   procedure Body_Add_Shape (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shape_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
      Transform_Value : Godot.Transform2D with Import, Address => Registry.Argument (Arguments, 3);
      Disabled_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Shape_Value, Transform_Value, Disabled_Value /= 0);
   end Body_Add_Shape;

   procedure Body_Set_Shape (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Shape_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Integer (Shape_Idx_Value), Shape_Value);
   end Body_Set_Shape;

   procedure Body_Set_Shape_Transform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Transform_Value : Godot.Transform2D with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Integer (Shape_Idx_Value), Transform_Value);
   end Body_Set_Shape_Transform;

   procedure Body_Get_Shape_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, Body_Value_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Body_Get_Shape_Count;

   procedure Body_Get_Shape (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self, Body_Value_Value, Integer (Shape_Idx_Value));
      begin
         Stored := Value;
      end;
   end Body_Get_Shape;

   procedure Body_Get_Shape_Transform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Transform2D with Import, Address => Result;
         Value  : constant Godot.Transform2D := Callback (Self, Body_Value_Value, Integer (Shape_Idx_Value));
      begin
         Stored := Value;
      end;
   end Body_Get_Shape_Transform;

   procedure Body_Set_Shape_Disabled (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Disabled_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Integer (Shape_Idx_Value), Disabled_Value /= 0);
   end Body_Set_Shape_Disabled;

   procedure Body_Set_Shape_As_One_Way_Collision (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Enable_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
      Margin_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 4);
      Direction_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Integer (Shape_Idx_Value), Enable_Value /= 0, Float (Margin_Value),
        Direction_Value);
   end Body_Set_Shape_As_One_Way_Collision;

   procedure Body_Remove_Shape (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Integer (Shape_Idx_Value));
   end Body_Remove_Shape;

   procedure Body_Clear_Shapes (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value);
   end Body_Clear_Shapes;

   procedure Body_Attach_Object_Instance_Id (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Runtime.To_Unsigned_64 (Id_Value));
   end Body_Attach_Object_Instance_Id;

   procedure Body_Get_Object_Instance_Id (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Body_Value_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Body_Get_Object_Instance_Id;

   procedure Body_Attach_Canvas_Instance_Id (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Runtime.To_Unsigned_64 (Id_Value));
   end Body_Attach_Canvas_Instance_Id;

   procedure Body_Get_Canvas_Instance_Id (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Body_Value_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Body_Get_Canvas_Instance_Id;

   procedure Body_Set_Continuous_Collision_Detection_Mode (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Mode_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Godot.PhysicsServer2D.CCDMode'Enum_Val (Mode_Value));
   end Body_Set_Continuous_Collision_Detection_Mode;

   procedure Body_Get_Continuous_Collision_Detection_Mode (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.PhysicsServer2D.CCDMode := Callback (Self, Body_Value_Value);
      begin
         Stored := Godot.PhysicsServer2D.CCDMode'Enum_Rep (Value);
      end;
   end Body_Get_Continuous_Collision_Detection_Mode;

   procedure Body_Set_Collision_Layer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Layer_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Interfaces.Unsigned_32 (Layer_Value));
   end Body_Set_Collision_Layer;

   procedure Body_Get_Collision_Layer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_32 := Callback (Self, Body_Value_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Body_Get_Collision_Layer;

   procedure Body_Set_Collision_Mask (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Mask_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Interfaces.Unsigned_32 (Mask_Value));
   end Body_Set_Collision_Mask;

   procedure Body_Get_Collision_Mask (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_32 := Callback (Self, Body_Value_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Body_Get_Collision_Mask;

   procedure Body_Set_Collision_Priority (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Priority_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Float (Priority_Value));
   end Body_Set_Collision_Priority;

   procedure Body_Get_Collision_Priority (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self, Body_Value_Value);
      begin
         Stored := Long_Float (Value);
      end;
   end Body_Get_Collision_Priority;

   procedure Body_Set_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Godot.PhysicsServer2D.BodyParameter'Enum_Val (Param_Value),
        Godot.Variant_At (Registry.Argument (Arguments, 3)));
   end Body_Set_Param;

   procedure Body_Get_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Body_Value_Value,
        Godot.PhysicsServer2D.BodyParameter'Enum_Val (Param_Value)));
   end Body_Get_Param;

   procedure Body_Reset_Mass_Properties (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value);
   end Body_Reset_Mass_Properties;

   procedure Body_Set_State (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      State_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Godot.PhysicsServer2D.BodyState'Enum_Val (State_Value),
        Godot.Variant_At (Registry.Argument (Arguments, 3)));
   end Body_Set_State;

   procedure Body_Get_State (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      State_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Body_Value_Value, Godot.PhysicsServer2D.BodyState'Enum_Val (State_Value)));
   end Body_Get_State;

   procedure Body_Apply_Central_Impulse (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Impulse_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Impulse_Value);
   end Body_Apply_Central_Impulse;

   procedure Body_Apply_Torque_Impulse (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Impulse_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Float (Impulse_Value));
   end Body_Apply_Torque_Impulse;

   procedure Body_Apply_Impulse (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Impulse_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 2);
      Position_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Impulse_Value, Position_Value);
   end Body_Apply_Impulse;

   procedure Body_Apply_Central_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Force_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Force_Value);
   end Body_Apply_Central_Force;

   procedure Body_Apply_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Force_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 2);
      Position_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Force_Value, Position_Value);
   end Body_Apply_Force;

   procedure Body_Apply_Torque (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Torque_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Float (Torque_Value));
   end Body_Apply_Torque;

   procedure Body_Add_Constant_Central_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Force_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Force_Value);
   end Body_Add_Constant_Central_Force;

   procedure Body_Add_Constant_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Force_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 2);
      Position_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Force_Value, Position_Value);
   end Body_Add_Constant_Force;

   procedure Body_Add_Constant_Torque (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Torque_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Float (Torque_Value));
   end Body_Add_Constant_Torque;

   procedure Body_Set_Constant_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Force_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Force_Value);
   end Body_Set_Constant_Force;

   procedure Body_Get_Constant_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector2 with Import, Address => Result;
         Value  : constant Godot.Vector2 := Callback (Self, Body_Value_Value);
      begin
         Stored := Value;
      end;
   end Body_Get_Constant_Force;

   procedure Body_Set_Constant_Torque (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Torque_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Float (Torque_Value));
   end Body_Set_Constant_Torque;

   procedure Body_Get_Constant_Torque (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self, Body_Value_Value);
      begin
         Stored := Long_Float (Value);
      end;
   end Body_Get_Constant_Torque;

   procedure Body_Set_Axis_Velocity (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Axis_Velocity_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Axis_Velocity_Value);
   end Body_Set_Axis_Velocity;

   procedure Body_Add_Collision_Exception (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Excepted_Body_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Excepted_Body_Value);
   end Body_Add_Collision_Exception;

   procedure Body_Remove_Collision_Exception (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Excepted_Body_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Excepted_Body_Value);
   end Body_Remove_Collision_Exception;

   procedure Body_Get_Collision_Exceptions (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Body_Value_Value));
   end Body_Get_Collision_Exceptions;

   procedure Body_Set_Max_Contacts_Reported (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Amount_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Integer (Amount_Value));
   end Body_Set_Max_Contacts_Reported;

   procedure Body_Get_Max_Contacts_Reported (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, Body_Value_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Body_Get_Max_Contacts_Reported;

   procedure Body_Set_Contacts_Reported_Depth_Threshold (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Threshold_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Float (Threshold_Value));
   end Body_Set_Contacts_Reported_Depth_Threshold;

   procedure Body_Get_Contacts_Reported_Depth_Threshold (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self, Body_Value_Value);
      begin
         Stored := Long_Float (Value);
      end;
   end Body_Get_Contacts_Reported_Depth_Threshold;

   procedure Body_Set_Omit_Force_Integration (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Enable_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Enable_Value /= 0);
   end Body_Set_Omit_Force_Integration;

   procedure Body_Is_Omitting_Force_Integration (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Body_Value_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Body_Is_Omitting_Force_Integration;

   procedure Body_Set_State_Sync_Callback (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Godot.Callable_At (Registry.Argument (Arguments, 2)));
   end Body_Set_State_Sync_Callback;

   procedure Body_Set_Force_Integration_Callback (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Godot.Callable_At (Registry.Argument (Arguments, 2)),
        Godot.Variant_At (Registry.Argument (Arguments, 3)));
   end Body_Set_Force_Integration_Callback;

   procedure Body_Collide_Shape (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Body_Shape_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Shape_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 3);
      Shape_Xform_Value : Godot.Transform2D with Import, Address => Registry.Argument (Arguments, 4);
      Motion_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 5);
      R_Results_Value : System.Address with Import, Address => Registry.Argument (Arguments, 6);
      Result_Max_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 7);
      R_Result_Count_Value : System.Address with Import, Address => Registry.Argument (Arguments, 8);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Body_Value_Value, Integer (Body_Shape_Value), Shape_Value,
           Shape_Xform_Value, Motion_Value, R_Results_Value, Integer (Result_Max_Value), R_Result_Count_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Body_Collide_Shape;

   procedure Body_Set_Pickable (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Pickable_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Pickable_Value /= 0);
   end Body_Set_Pickable;

   procedure Body_Get_Direct_State (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D'Class := Callback (Self,
           Body_Value_Value);
      begin
         Stored := Godot.Handle (Value);
      end;
   end Body_Get_Direct_State;

   procedure Body_Test_Motion (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      From_Value : Godot.Transform2D with Import, Address => Registry.Argument (Arguments, 2);
      Motion_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 3);
      Margin_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 4);
      Collide_Separation_Ray_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 5);
      Recovery_As_Collision_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 6);
      R_Result_Value : System.Address with Import, Address => Registry.Argument (Arguments, 7);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Body_Value_Value, From_Value, Motion_Value, Float (Margin_Value),
           Collide_Separation_Ray_Value /= 0, Recovery_As_Collision_Value /= 0, R_Result_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Body_Test_Motion;

   procedure Joint_Create (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Joint_Create;

   procedure Joint_Clear (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value);
   end Joint_Clear;

   procedure Joint_Set_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Value_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Godot.PhysicsServer2D.JointParam'Enum_Val (Param_Value), Float (Value_Value));
   end Joint_Set_Param;

   procedure Joint_Get_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self, Joint_Value,
           Godot.PhysicsServer2D.JointParam'Enum_Val (Param_Value));
      begin
         Stored := Long_Float (Value);
      end;
   end Joint_Get_Param;

   procedure Joint_Disable_Collisions_Between_Bodies (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Disable_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Disable_Value /= 0);
   end Joint_Disable_Collisions_Between_Bodies;

   procedure Joint_Is_Disabled_Collisions_Between_Bodies (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Joint_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Joint_Is_Disabled_Collisions_Between_Bodies;

   procedure Joint_Make_Pin (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Anchor_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 2);
      Body_A_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 3);
      Body_B_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Anchor_Value, Body_A_Value, Body_B_Value);
   end Joint_Make_Pin;

   procedure Joint_Make_Groove (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      A_Groove_1_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 2);
      A_Groove_2_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 3);
      B_Anchor_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 4);
      Body_A_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 5);
      Body_B_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 6);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, A_Groove_1_Value, A_Groove_2_Value, B_Anchor_Value, Body_A_Value, Body_B_Value);
   end Joint_Make_Groove;

   procedure Joint_Make_Damped_Spring (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Anchor_A_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 2);
      Anchor_B_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 3);
      Body_A_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 4);
      Body_B_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Anchor_A_Value, Anchor_B_Value, Body_A_Value, Body_B_Value);
   end Joint_Make_Damped_Spring;

   procedure Pin_Joint_Set_Flag (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Flag_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Enabled_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Godot.PhysicsServer2D.PinJointFlag'Enum_Val (Flag_Value), Enabled_Value /= 0);
   end Pin_Joint_Set_Flag;

   procedure Pin_Joint_Get_Flag (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Flag_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Joint_Value,
           Godot.PhysicsServer2D.PinJointFlag'Enum_Val (Flag_Value));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Pin_Joint_Get_Flag;

   procedure Pin_Joint_Set_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Value_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Godot.PhysicsServer2D.PinJointParam'Enum_Val (Param_Value), Float (Value_Value));
   end Pin_Joint_Set_Param;

   procedure Pin_Joint_Get_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self, Joint_Value,
           Godot.PhysicsServer2D.PinJointParam'Enum_Val (Param_Value));
      begin
         Stored := Long_Float (Value);
      end;
   end Pin_Joint_Get_Param;

   procedure Damped_Spring_Joint_Set_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Value_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Godot.PhysicsServer2D.DampedSpringParam'Enum_Val (Param_Value), Float (Value_Value));
   end Damped_Spring_Joint_Set_Param;

   procedure Damped_Spring_Joint_Get_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self, Joint_Value,
           Godot.PhysicsServer2D.DampedSpringParam'Enum_Val (Param_Value));
      begin
         Stored := Long_Float (Value);
      end;
   end Damped_Spring_Joint_Get_Param;

   procedure Joint_Get_Type (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.PhysicsServer2D.JointType := Callback (Self, Joint_Value);
      begin
         Stored := Godot.PhysicsServer2D.JointType'Enum_Rep (Value);
      end;
   end Joint_Get_Type;

   procedure Free_Rid (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Rid_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Rid_Value_Value);
   end Free_Rid;

   procedure Set_Active (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Active_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Active_Value /= 0);
   end Set_Active;

   procedure Init (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Init;

   procedure Step (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Step_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Float (Step_Value));
   end Step;

   procedure Sync (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Sync;

   procedure Flush_Queries (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Flush_Queries;

   procedure End_Sync (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end End_Sync;

   procedure Finish (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Finish;

   procedure Is_Flushing_Queries (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Is_Flushing_Queries;

   procedure Get_Process_Info (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Process_Info_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, Godot.PhysicsServer2D.ProcessInfo'Enum_Val (Process_Info_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Process_Info;

end Godot.Virtuals.PhysicsServer2DExtension;
