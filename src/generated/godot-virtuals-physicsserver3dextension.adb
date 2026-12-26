--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.PhysicsServer3DExtension is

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

   procedure Sphere_Shape_Create (Instance, Arguments, Result : System.Address) is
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
   end Sphere_Shape_Create;

   procedure Box_Shape_Create (Instance, Arguments, Result : System.Address) is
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
   end Box_Shape_Create;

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

   procedure Cylinder_Shape_Create (Instance, Arguments, Result : System.Address) is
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
   end Cylinder_Shape_Create;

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

   procedure Heightmap_Shape_Create (Instance, Arguments, Result : System.Address) is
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
   end Heightmap_Shape_Create;

   procedure Custom_Shape_Create (Instance, Arguments, Result : System.Address) is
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
   end Custom_Shape_Create;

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

   procedure Shape_Set_Margin (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shape_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Margin_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shape_Value, Float (Margin_Value));
   end Shape_Set_Margin;

   procedure Shape_Get_Margin (Instance, Arguments, Result : System.Address) is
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
   end Shape_Get_Margin;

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
         Value  : constant Godot.PhysicsServer3D.ShapeType := Callback (Self, Shape_Value);
      begin
         Stored := Godot.PhysicsServer3D.ShapeType'Enum_Rep (Value);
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
      Callback (Self, Space_Value, Godot.PhysicsServer3D.SpaceParameter'Enum_Val (Param_Value), Float (Value_Value));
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
           Godot.PhysicsServer3D.SpaceParameter'Enum_Val (Param_Value));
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
         Value  : constant Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class := Callback (Self,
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
      Transform_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 3);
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
      Transform_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 3);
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
         Stored : Godot.Transform3D with Import, Address => Result;
         Value  : constant Godot.Transform3D := Callback (Self, Area_Value, Integer (Shape_Idx_Value));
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

   procedure Area_Set_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Godot.PhysicsServer3D.AreaParameter'Enum_Val (Param_Value),
        Godot.Variant_At (Registry.Argument (Arguments, 3)));
   end Area_Set_Param;

   procedure Area_Set_Transform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Transform_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 2);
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
      Godot.Store (Result, Callback (Self, Area_Value, Godot.PhysicsServer3D.AreaParameter'Enum_Val (Param_Value)));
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
         Stored : Godot.Transform3D with Import, Address => Result;
         Value  : constant Godot.Transform3D := Callback (Self, Area_Value);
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

   procedure Area_Set_Ray_Pickable (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Area_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Enable_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Area_Value, Enable_Value /= 0);
   end Area_Set_Ray_Pickable;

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
      Callback (Self, Body_Value_Value, Godot.PhysicsServer3D.BodyMode'Enum_Val (Mode_Value));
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
         Value  : constant Godot.PhysicsServer3D.BodyMode := Callback (Self, Body_Value_Value);
      begin
         Stored := Godot.PhysicsServer3D.BodyMode'Enum_Rep (Value);
      end;
   end Body_Get_Mode;

   procedure Body_Add_Shape (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shape_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
      Transform_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 3);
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
      Transform_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Integer (Shape_Idx_Value), Transform_Value);
   end Body_Set_Shape_Transform;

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
         Stored : Godot.Transform3D with Import, Address => Result;
         Value  : constant Godot.Transform3D := Callback (Self, Body_Value_Value, Integer (Shape_Idx_Value));
      begin
         Stored := Value;
      end;
   end Body_Get_Shape_Transform;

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

   procedure Body_Set_Enable_Continuous_Collision_Detection (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Enable_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Enable_Value /= 0);
   end Body_Set_Enable_Continuous_Collision_Detection;

   procedure Body_Is_Continuous_Collision_Detection_Enabled (Instance, Arguments, Result : System.Address) is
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
   end Body_Is_Continuous_Collision_Detection_Enabled;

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

   procedure Body_Set_User_Flags (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Interfaces.Unsigned_32 (Flags_Value));
   end Body_Set_User_Flags;

   procedure Body_Get_User_Flags (Instance, Arguments, Result : System.Address) is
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
   end Body_Get_User_Flags;

   procedure Body_Set_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Godot.PhysicsServer3D.BodyParameter'Enum_Val (Param_Value),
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
        Godot.PhysicsServer3D.BodyParameter'Enum_Val (Param_Value)));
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
      Callback (Self, Body_Value_Value, Godot.PhysicsServer3D.BodyState'Enum_Val (State_Value),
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
      Godot.Store (Result, Callback (Self, Body_Value_Value, Godot.PhysicsServer3D.BodyState'Enum_Val (State_Value)));
   end Body_Get_State;

   procedure Body_Apply_Central_Impulse (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Impulse_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Impulse_Value);
   end Body_Apply_Central_Impulse;

   procedure Body_Apply_Impulse (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Impulse_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
      Position_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Impulse_Value, Position_Value);
   end Body_Apply_Impulse;

   procedure Body_Apply_Torque_Impulse (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Impulse_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Impulse_Value);
   end Body_Apply_Torque_Impulse;

   procedure Body_Apply_Central_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Force_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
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
      Force_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
      Position_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 3);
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
      Torque_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Torque_Value);
   end Body_Apply_Torque;

   procedure Body_Add_Constant_Central_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Force_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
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
      Force_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
      Position_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 3);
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
      Torque_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Torque_Value);
   end Body_Add_Constant_Torque;

   procedure Body_Set_Constant_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Force_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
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
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self, Body_Value_Value);
      begin
         Stored := Value;
      end;
   end Body_Get_Constant_Force;

   procedure Body_Set_Constant_Torque (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Torque_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Torque_Value);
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
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self, Body_Value_Value);
      begin
         Stored := Value;
      end;
   end Body_Get_Constant_Torque;

   procedure Body_Set_Axis_Velocity (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Axis_Velocity_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Axis_Velocity_Value);
   end Body_Set_Axis_Velocity;

   procedure Body_Set_Axis_Lock (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Axis_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Lock_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Godot.PhysicsServer3D.BodyAxis'Enum_Val (Axis_Value), Lock_Value /= 0);
   end Body_Set_Axis_Lock;

   procedure Body_Is_Axis_Locked (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Axis_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Body_Value_Value,
           Godot.PhysicsServer3D.BodyAxis'Enum_Val (Axis_Value));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Body_Is_Axis_Locked;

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

   procedure Body_Set_Ray_Pickable (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Enable_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Enable_Value /= 0);
   end Body_Set_Ray_Pickable;

   procedure Body_Test_Motion (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      From_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 2);
      Motion_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 3);
      Margin_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 4);
      Max_Collisions_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 5);
      Collide_Separation_Ray_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 6);
      Recovery_As_Collision_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 7);
      R_Result_Value : System.Address with Import, Address => Registry.Argument (Arguments, 8);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Body_Value_Value, From_Value, Motion_Value, Float (Margin_Value),
           Integer (Max_Collisions_Value), Collide_Separation_Ray_Value /= 0, Recovery_As_Collision_Value /= 0,
           R_Result_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Body_Test_Motion;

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
         Value  : constant Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Class := Callback (Self,
           Body_Value_Value);
      begin
         Stored := Godot.Handle (Value);
      end;
   end Body_Get_Direct_State;

   procedure Soft_Body_Create (Instance, Arguments, Result : System.Address) is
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
   end Soft_Body_Create;

   procedure Soft_Body_Update_Rendering_Server (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Rendering_Server_Handler_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value,
        Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler'Class (Runtime.Wrap
        (Rendering_Server_Handler_Value,
        Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler'Tag, Counted => False,
        Owned => False)));
   end Soft_Body_Update_Rendering_Server;

   procedure Soft_Body_Set_Space (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Space_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Space_Value);
   end Soft_Body_Set_Space;

   procedure Soft_Body_Get_Space (Instance, Arguments, Result : System.Address) is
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
   end Soft_Body_Get_Space;

   procedure Soft_Body_Set_Ray_Pickable (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Enable_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Enable_Value /= 0);
   end Soft_Body_Set_Ray_Pickable;

   procedure Soft_Body_Set_Collision_Layer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Layer_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Interfaces.Unsigned_32 (Layer_Value));
   end Soft_Body_Set_Collision_Layer;

   procedure Soft_Body_Get_Collision_Layer (Instance, Arguments, Result : System.Address) is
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
   end Soft_Body_Get_Collision_Layer;

   procedure Soft_Body_Set_Collision_Mask (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Mask_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Interfaces.Unsigned_32 (Mask_Value));
   end Soft_Body_Set_Collision_Mask;

   procedure Soft_Body_Get_Collision_Mask (Instance, Arguments, Result : System.Address) is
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
   end Soft_Body_Get_Collision_Mask;

   procedure Soft_Body_Add_Collision_Exception (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Body_B_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Body_B_Value);
   end Soft_Body_Add_Collision_Exception;

   procedure Soft_Body_Remove_Collision_Exception (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Body_B_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Body_B_Value);
   end Soft_Body_Remove_Collision_Exception;

   procedure Soft_Body_Get_Collision_Exceptions (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Body_Value_Value));
   end Soft_Body_Get_Collision_Exceptions;

   procedure Soft_Body_Set_State (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      State_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Godot.PhysicsServer3D.BodyState'Enum_Val (State_Value),
        Godot.Variant_At (Registry.Argument (Arguments, 3)));
   end Soft_Body_Set_State;

   procedure Soft_Body_Get_State (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      State_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Body_Value_Value, Godot.PhysicsServer3D.BodyState'Enum_Val (State_Value)));
   end Soft_Body_Get_State;

   procedure Soft_Body_Set_Transform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Transform_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Transform_Value);
   end Soft_Body_Set_Transform;

   procedure Soft_Body_Set_Simulation_Precision (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Simulation_Precision_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Integer (Simulation_Precision_Value));
   end Soft_Body_Set_Simulation_Precision;

   procedure Soft_Body_Get_Simulation_Precision (Instance, Arguments, Result : System.Address) is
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
   end Soft_Body_Get_Simulation_Precision;

   procedure Soft_Body_Set_Total_Mass (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Total_Mass_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Float (Total_Mass_Value));
   end Soft_Body_Set_Total_Mass;

   procedure Soft_Body_Get_Total_Mass (Instance, Arguments, Result : System.Address) is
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
   end Soft_Body_Get_Total_Mass;

   procedure Soft_Body_Set_Linear_Stiffness (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Linear_Stiffness_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Float (Linear_Stiffness_Value));
   end Soft_Body_Set_Linear_Stiffness;

   procedure Soft_Body_Get_Linear_Stiffness (Instance, Arguments, Result : System.Address) is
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
   end Soft_Body_Get_Linear_Stiffness;

   procedure Soft_Body_Set_Shrinking_Factor (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Shrinking_Factor_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Float (Shrinking_Factor_Value));
   end Soft_Body_Set_Shrinking_Factor;

   procedure Soft_Body_Get_Shrinking_Factor (Instance, Arguments, Result : System.Address) is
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
   end Soft_Body_Get_Shrinking_Factor;

   procedure Soft_Body_Set_Pressure_Coefficient (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Pressure_Coefficient_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Float (Pressure_Coefficient_Value));
   end Soft_Body_Set_Pressure_Coefficient;

   procedure Soft_Body_Get_Pressure_Coefficient (Instance, Arguments, Result : System.Address) is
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
   end Soft_Body_Get_Pressure_Coefficient;

   procedure Soft_Body_Set_Damping_Coefficient (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Damping_Coefficient_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Float (Damping_Coefficient_Value));
   end Soft_Body_Set_Damping_Coefficient;

   procedure Soft_Body_Get_Damping_Coefficient (Instance, Arguments, Result : System.Address) is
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
   end Soft_Body_Get_Damping_Coefficient;

   procedure Soft_Body_Set_Drag_Coefficient (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Drag_Coefficient_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Float (Drag_Coefficient_Value));
   end Soft_Body_Set_Drag_Coefficient;

   procedure Soft_Body_Get_Drag_Coefficient (Instance, Arguments, Result : System.Address) is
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
   end Soft_Body_Get_Drag_Coefficient;

   procedure Soft_Body_Set_Mesh (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Mesh_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Mesh_Value);
   end Soft_Body_Set_Mesh;

   procedure Soft_Body_Get_Bounds (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.AABB with Import, Address => Result;
         Value  : constant Godot.AABB := Callback (Self, Body_Value_Value);
      begin
         Stored := Value;
      end;
   end Soft_Body_Get_Bounds;

   procedure Soft_Body_Move_Point (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Point_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Global_Position_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Integer (Point_Index_Value), Global_Position_Value);
   end Soft_Body_Move_Point;

   procedure Soft_Body_Get_Point_Global_Position (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Point_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self, Body_Value_Value, Integer (Point_Index_Value));
      begin
         Stored := Value;
      end;
   end Soft_Body_Get_Point_Global_Position;

   procedure Soft_Body_Remove_All_Pinned_Points (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value);
   end Soft_Body_Remove_All_Pinned_Points;

   procedure Soft_Body_Pin_Point (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Point_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Pin_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Integer (Point_Index_Value), Pin_Value /= 0);
   end Soft_Body_Pin_Point;

   procedure Soft_Body_Is_Point_Pinned (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Point_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Body_Value_Value, Integer (Point_Index_Value));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Soft_Body_Is_Point_Pinned;

   procedure Soft_Body_Apply_Point_Impulse (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Point_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Impulse_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Integer (Point_Index_Value), Impulse_Value);
   end Soft_Body_Apply_Point_Impulse;

   procedure Soft_Body_Apply_Point_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Point_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Force_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Integer (Point_Index_Value), Force_Value);
   end Soft_Body_Apply_Point_Force;

   procedure Soft_Body_Apply_Central_Impulse (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Impulse_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Impulse_Value);
   end Soft_Body_Apply_Central_Impulse;

   procedure Soft_Body_Apply_Central_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Body_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Force_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Body_Value_Value, Force_Value);
   end Soft_Body_Apply_Central_Force;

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

   procedure Joint_Make_Pin (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Body_A_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
      Local_A_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 3);
      Body_B_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 4);
      Local_B_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Body_A_Value, Local_A_Value, Body_B_Value, Local_B_Value);
   end Joint_Make_Pin;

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
      Callback (Self, Joint_Value, Godot.PhysicsServer3D.PinJointParam'Enum_Val (Param_Value), Float (Value_Value));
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
           Godot.PhysicsServer3D.PinJointParam'Enum_Val (Param_Value));
      begin
         Stored := Long_Float (Value);
      end;
   end Pin_Joint_Get_Param;

   procedure Pin_Joint_Set_Local_A (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Local_A_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Local_A_Value);
   end Pin_Joint_Set_Local_A;

   procedure Pin_Joint_Get_Local_A (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self, Joint_Value);
      begin
         Stored := Value;
      end;
   end Pin_Joint_Get_Local_A;

   procedure Pin_Joint_Set_Local_B (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Local_B_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Local_B_Value);
   end Pin_Joint_Set_Local_B;

   procedure Pin_Joint_Get_Local_B (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self, Joint_Value);
      begin
         Stored := Value;
      end;
   end Pin_Joint_Get_Local_B;

   procedure Joint_Make_Hinge (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Body_A_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
      Hinge_A_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 3);
      Body_B_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 4);
      Hinge_B_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Body_A_Value, Hinge_A_Value, Body_B_Value, Hinge_B_Value);
   end Joint_Make_Hinge;

   procedure Joint_Make_Hinge_Simple (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Body_A_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
      Pivot_A_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 3);
      Axis_A_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 4);
      Body_B_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 5);
      Pivot_B_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 6);
      Axis_B_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 7);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Body_A_Value, Pivot_A_Value, Axis_A_Value, Body_B_Value, Pivot_B_Value,
        Axis_B_Value);
   end Joint_Make_Hinge_Simple;

   procedure Hinge_Joint_Set_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Value_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Godot.PhysicsServer3D.HingeJointParam'Enum_Val (Param_Value), Float (Value_Value));
   end Hinge_Joint_Set_Param;

   procedure Hinge_Joint_Get_Param (Instance, Arguments, Result : System.Address) is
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
           Godot.PhysicsServer3D.HingeJointParam'Enum_Val (Param_Value));
      begin
         Stored := Long_Float (Value);
      end;
   end Hinge_Joint_Get_Param;

   procedure Hinge_Joint_Set_Flag (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Flag_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Enabled_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Godot.PhysicsServer3D.HingeJointFlag'Enum_Val (Flag_Value), Enabled_Value /= 0);
   end Hinge_Joint_Set_Flag;

   procedure Hinge_Joint_Get_Flag (Instance, Arguments, Result : System.Address) is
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
           Godot.PhysicsServer3D.HingeJointFlag'Enum_Val (Flag_Value));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Hinge_Joint_Get_Flag;

   procedure Joint_Make_Slider (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Body_A_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
      Local_Ref_A_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 3);
      Body_B_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 4);
      Local_Ref_B_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Body_A_Value, Local_Ref_A_Value, Body_B_Value, Local_Ref_B_Value);
   end Joint_Make_Slider;

   procedure Slider_Joint_Set_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Value_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Godot.PhysicsServer3D.SliderJointParam'Enum_Val (Param_Value), Float (Value_Value));
   end Slider_Joint_Set_Param;

   procedure Slider_Joint_Get_Param (Instance, Arguments, Result : System.Address) is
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
           Godot.PhysicsServer3D.SliderJointParam'Enum_Val (Param_Value));
      begin
         Stored := Long_Float (Value);
      end;
   end Slider_Joint_Get_Param;

   procedure Joint_Make_Cone_Twist (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Body_A_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
      Local_Ref_A_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 3);
      Body_B_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 4);
      Local_Ref_B_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Body_A_Value, Local_Ref_A_Value, Body_B_Value, Local_Ref_B_Value);
   end Joint_Make_Cone_Twist;

   procedure Cone_Twist_Joint_Set_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Value_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Godot.PhysicsServer3D.ConeTwistJointParam'Enum_Val (Param_Value),
        Float (Value_Value));
   end Cone_Twist_Joint_Set_Param;

   procedure Cone_Twist_Joint_Get_Param (Instance, Arguments, Result : System.Address) is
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
           Godot.PhysicsServer3D.ConeTwistJointParam'Enum_Val (Param_Value));
      begin
         Stored := Long_Float (Value);
      end;
   end Cone_Twist_Joint_Get_Param;

   procedure Joint_Make_Generic_6dof (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Body_A_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
      Local_Ref_A_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 3);
      Body_B_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 4);
      Local_Ref_B_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Body_A_Value, Local_Ref_A_Value, Body_B_Value, Local_Ref_B_Value);
   end Joint_Make_Generic_6dof;

   procedure Generic_6dof_Joint_Set_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Axis_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Value_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Godot.Vector3_Axis'Enum_Val (Axis_Value),
        Godot.PhysicsServer3D.G6DOFJointAxisParam'Enum_Val (Param_Value), Float (Value_Value));
   end Generic_6dof_Joint_Set_Param;

   procedure Generic_6dof_Joint_Get_Param (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Axis_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Param_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self, Joint_Value, Godot.Vector3_Axis'Enum_Val (Axis_Value),
           Godot.PhysicsServer3D.G6DOFJointAxisParam'Enum_Val (Param_Value));
      begin
         Stored := Long_Float (Value);
      end;
   end Generic_6dof_Joint_Get_Param;

   procedure Generic_6dof_Joint_Set_Flag (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Axis_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Flag_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Enable_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Godot.Vector3_Axis'Enum_Val (Axis_Value),
        Godot.PhysicsServer3D.G6DOFJointAxisFlag'Enum_Val (Flag_Value), Enable_Value /= 0);
   end Generic_6dof_Joint_Set_Flag;

   procedure Generic_6dof_Joint_Get_Flag (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Axis_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Flag_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Joint_Value, Godot.Vector3_Axis'Enum_Val (Axis_Value),
           Godot.PhysicsServer3D.G6DOFJointAxisFlag'Enum_Val (Flag_Value));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Generic_6dof_Joint_Get_Flag;

   procedure Generic_6dof_Joint_Set_Angular_Target_Rotation (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Target_Rotation_Value : Godot.Quaternion with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Target_Rotation_Value);
   end Generic_6dof_Joint_Set_Angular_Target_Rotation;

   procedure Generic_6dof_Joint_Get_Angular_Target_Rotation (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Quaternion with Import, Address => Result;
         Value  : constant Godot.Quaternion := Callback (Self, Joint_Value);
      begin
         Stored := Value;
      end;
   end Generic_6dof_Joint_Get_Angular_Target_Rotation;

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
         Value  : constant Godot.PhysicsServer3D.JointType := Callback (Self, Joint_Value);
      begin
         Stored := Godot.PhysicsServer3D.JointType'Enum_Rep (Value);
      end;
   end Joint_Get_Type;

   procedure Joint_Set_Solver_Priority (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Priority_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Joint_Value, Integer (Priority_Value));
   end Joint_Set_Solver_Priority;

   procedure Joint_Get_Solver_Priority (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Joint_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, Joint_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Joint_Get_Solver_Priority;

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
         Value  : constant Integer := Callback (Self, Godot.PhysicsServer3D.ProcessInfo'Enum_Val (Process_Info_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Process_Info;

end Godot.Virtuals.PhysicsServer3DExtension;
