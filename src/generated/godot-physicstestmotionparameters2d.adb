--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.PhysicsTestMotionParameters2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicsTestMotionParameters2D'Class is
   begin
      return PhysicsTestMotionParameters2D'Class (Runtime.Construct_Object ("PhysicsTestMotionParameters2D",
        PhysicsTestMotionParameters2D'Tag, Counted => True));
   end Create;

   Get_From_Bind : Runtime.Method_Cache;

   function Get_From
     (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Get_From_Bind, "PhysicsTestMotionParameters2D", "get_from", 3814499831, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_From;

   Set_From_Bind : Runtime.Method_Cache;

   procedure Set_From
     (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D;
      From : Godot.Transform2D) is
      From_Argument : aliased constant Godot.Transform2D := From;
   begin
      Runtime.Call (Set_From_Bind, "PhysicsTestMotionParameters2D", "set_from", 2761652528, Godot.Handle (Self),
         [From_Argument'Address], System.Null_Address);
   end Set_From;

   Get_Motion_Bind : Runtime.Method_Cache;

   function Get_Motion
     (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Motion_Bind, "PhysicsTestMotionParameters2D", "get_motion", 3341600327, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Motion;

   Set_Motion_Bind : Runtime.Method_Cache;

   procedure Set_Motion
     (Self   : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D;
      Motion : Godot.Vector2) is
      Motion_Argument : aliased constant Godot.Vector2 := Motion;
   begin
      Runtime.Call (Set_Motion_Bind, "PhysicsTestMotionParameters2D", "set_motion", 743155724, Godot.Handle (Self),
         [Motion_Argument'Address], System.Null_Address);
   end Set_Motion;

   Get_Margin_Bind : Runtime.Method_Cache;

   function Get_Margin (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Margin_Bind, "PhysicsTestMotionParameters2D", "get_margin", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Margin;

   Set_Margin_Bind : Runtime.Method_Cache;

   procedure Set_Margin (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D; Margin : Float) is
      Margin_Argument : aliased constant Long_Float := Long_Float (Margin);
   begin
      Runtime.Call (Set_Margin_Bind, "PhysicsTestMotionParameters2D", "set_margin", 373806689, Godot.Handle (Self),
         [Margin_Argument'Address], System.Null_Address);
   end Set_Margin;

   Is_Collide_Separation_Ray_Enabled_Bind : Runtime.Method_Cache;

   function Is_Collide_Separation_Ray_Enabled
     (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Collide_Separation_Ray_Enabled_Bind, "PhysicsTestMotionParameters2D",
         "is_collide_separation_ray_enabled", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Collide_Separation_Ray_Enabled;

   Set_Collide_Separation_Ray_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Collide_Separation_Ray_Enabled
     (Self    : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Collide_Separation_Ray_Enabled_Bind, "PhysicsTestMotionParameters2D",
         "set_collide_separation_ray_enabled", 2586408642, Godot.Handle (Self), [Enabled_Argument'Address],
         System.Null_Address);
   end Set_Collide_Separation_Ray_Enabled;

   Get_Exclude_Bodies_Bind : Runtime.Method_Cache;

   function Get_Exclude_Bodies
     (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Exclude_Bodies_Bind, "PhysicsTestMotionParameters2D", "get_exclude_bodies", 3995934104,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Exclude_Bodies;

   Set_Exclude_Bodies_Bind : Runtime.Method_Cache;

   procedure Set_Exclude_Bodies
     (Self         : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D;
      Exclude_List : Godot.GArray) is
   begin
      Runtime.Call (Set_Exclude_Bodies_Bind, "PhysicsTestMotionParameters2D", "set_exclude_bodies", 381264803,
         Godot.Handle (Self), [Exclude_List.Value.Native'Address], System.Null_Address);
   end Set_Exclude_Bodies;

   Get_Exclude_Objects_Bind : Runtime.Method_Cache;

   function Get_Exclude_Objects
     (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Exclude_Objects_Bind, "PhysicsTestMotionParameters2D", "get_exclude_objects", 3995934104,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Exclude_Objects;

   Set_Exclude_Objects_Bind : Runtime.Method_Cache;

   procedure Set_Exclude_Objects
     (Self         : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D;
      Exclude_List : Godot.GArray) is
   begin
      Runtime.Call (Set_Exclude_Objects_Bind, "PhysicsTestMotionParameters2D", "set_exclude_objects", 381264803,
         Godot.Handle (Self), [Exclude_List.Value.Native'Address], System.Null_Address);
   end Set_Exclude_Objects;

   Is_Recovery_As_Collision_Enabled_Bind : Runtime.Method_Cache;

   function Is_Recovery_As_Collision_Enabled
     (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Recovery_As_Collision_Enabled_Bind, "PhysicsTestMotionParameters2D",
         "is_recovery_as_collision_enabled", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Recovery_As_Collision_Enabled;

   Set_Recovery_As_Collision_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Recovery_As_Collision_Enabled
     (Self    : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Recovery_As_Collision_Enabled_Bind, "PhysicsTestMotionParameters2D",
         "set_recovery_as_collision_enabled", 2586408642, Godot.Handle (Self), [Enabled_Argument'Address],
         System.Null_Address);
   end Set_Recovery_As_Collision_Enabled;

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
         Class := Registry.New_Class (Name, "PhysicsTestMotionParameters2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsTestMotionParameters2D",
        Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PhysicsTestMotionParameters2D;
