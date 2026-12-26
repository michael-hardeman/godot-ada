--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.Shape2D;
with Godot.Viewport;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.CollisionObject2D;
with Godot.Virtuals.Node;

package body Godot.CollisionObject2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CollisionObject2D.CollisionObject2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Get_Rid_Bind : Runtime.Method_Cache;

   function Get_Rid (Self : Godot.CollisionObject2D.CollisionObject2D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Rid_Bind, "CollisionObject2D", "get_rid", 2944877500, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Rid;

   Set_Collision_Layer_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Layer (Self : Godot.CollisionObject2D.CollisionObject2D; Layer : Interfaces.Unsigned_32) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Set_Collision_Layer_Bind, "CollisionObject2D", "set_collision_layer", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], System.Null_Address);
   end Set_Collision_Layer;

   Get_Collision_Layer_Bind : Runtime.Method_Cache;

   function Get_Collision_Layer (Self : Godot.CollisionObject2D.CollisionObject2D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Layer_Bind, "CollisionObject2D", "get_collision_layer", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Collision_Layer;

   Set_Collision_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Mask (Self : Godot.CollisionObject2D.CollisionObject2D; Mask : Interfaces.Unsigned_32) is
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Set_Collision_Mask_Bind, "CollisionObject2D", "set_collision_mask", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Mask_Argument'Address], System.Null_Address);
   end Set_Collision_Mask;

   Get_Collision_Mask_Bind : Runtime.Method_Cache;

   function Get_Collision_Mask (Self : Godot.CollisionObject2D.CollisionObject2D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Mask_Bind, "CollisionObject2D", "get_collision_mask", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Collision_Mask;

   Set_Collision_Layer_Value_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Layer_Value
     (Self         : Godot.CollisionObject2D.CollisionObject2D;
      Layer_Number : Integer;
      Value        : Boolean) is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Value);
   begin
      Runtime.Call (Set_Collision_Layer_Value_Bind, "CollisionObject2D", "set_collision_layer_value", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Set_Collision_Layer_Value;

   Get_Collision_Layer_Value_Bind : Runtime.Method_Cache;

   function Get_Collision_Layer_Value
     (Self         : Godot.CollisionObject2D.CollisionObject2D;
      Layer_Number : Integer) return Boolean is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Collision_Layer_Value_Bind, "CollisionObject2D", "get_collision_layer_value", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Collision_Layer_Value;

   Set_Collision_Mask_Value_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Mask_Value
     (Self         : Godot.CollisionObject2D.CollisionObject2D;
      Layer_Number : Integer;
      Value        : Boolean) is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Value);
   begin
      Runtime.Call (Set_Collision_Mask_Value_Bind, "CollisionObject2D", "set_collision_mask_value", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Set_Collision_Mask_Value;

   Get_Collision_Mask_Value_Bind : Runtime.Method_Cache;

   function Get_Collision_Mask_Value
     (Self         : Godot.CollisionObject2D.CollisionObject2D;
      Layer_Number : Integer) return Boolean is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Collision_Mask_Value_Bind, "CollisionObject2D", "get_collision_mask_value", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Collision_Mask_Value;

   Set_Collision_Priority_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Priority (Self : Godot.CollisionObject2D.CollisionObject2D; Priority : Float) is
      Priority_Argument : aliased constant Long_Float := Long_Float (Priority);
   begin
      Runtime.Call (Set_Collision_Priority_Bind, "CollisionObject2D", "set_collision_priority", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Priority_Argument'Address], System.Null_Address);
   end Set_Collision_Priority;

   Get_Collision_Priority_Bind : Runtime.Method_Cache;

   function Get_Collision_Priority (Self : Godot.CollisionObject2D.CollisionObject2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Collision_Priority_Bind, "CollisionObject2D", "get_collision_priority", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Collision_Priority;

   Set_Disable_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Disable_Mode
     (Self : Godot.CollisionObject2D.CollisionObject2D;
      Mode : Godot.CollisionObject2D.DisableMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.CollisionObject2D.DisableMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Disable_Mode_Bind, "CollisionObject2D", "set_disable_mode", 1919204045,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Disable_Mode;

   Get_Disable_Mode_Bind : Runtime.Method_Cache;

   function Get_Disable_Mode
     (Self : Godot.CollisionObject2D.CollisionObject2D) return Godot.CollisionObject2D.DisableMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Disable_Mode_Bind, "CollisionObject2D", "get_disable_mode", 3172846349,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CollisionObject2D.DisableMode'Enum_Val (Result);
   end Get_Disable_Mode;

   Set_Pickable_Bind : Runtime.Method_Cache;

   procedure Set_Pickable (Self : Godot.CollisionObject2D.CollisionObject2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Pickable_Bind, "CollisionObject2D", "set_pickable", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Pickable;

   Is_Pickable_Bind : Runtime.Method_Cache;

   function Is_Pickable (Self : Godot.CollisionObject2D.CollisionObject2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Pickable_Bind, "CollisionObject2D", "is_pickable", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Pickable;

   Create_Shape_Owner_Bind : Runtime.Method_Cache;

   function Create_Shape_Owner
     (Self  : Godot.CollisionObject2D.CollisionObject2D;
      Owner : Godot.Object.Object'Class) return Interfaces.Unsigned_32 is
      Owner_Argument : aliased constant System.Address := Godot.Handle (Owner);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Shape_Owner_Bind, "CollisionObject2D", "create_shape_owner", 3429307534,
         Runtime.Not_Null (Godot.Handle (Self)), [Owner_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Create_Shape_Owner;

   Remove_Shape_Owner_Bind : Runtime.Method_Cache;

   procedure Remove_Shape_Owner (Self : Godot.CollisionObject2D.CollisionObject2D; Owner_Id : Interfaces.Unsigned_32) is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
   begin
      Runtime.Call (Remove_Shape_Owner_Bind, "CollisionObject2D", "remove_shape_owner", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Owner_Id_Argument'Address], System.Null_Address);
   end Remove_Shape_Owner;

   Get_Shape_Owners_Bind : Runtime.Method_Cache;

   function Get_Shape_Owners (Self : Godot.CollisionObject2D.CollisionObject2D) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Shape_Owners_Bind, "CollisionObject2D", "get_shape_owners", 969006518,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Shape_Owners;

   Shape_Owner_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Shape_Owner_Set_Transform
     (Self      : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id  : Interfaces.Unsigned_32;
      Transform : Godot.Transform2D) is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Shape_Owner_Set_Transform_Bind, "CollisionObject2D", "shape_owner_set_transform", 30160968,
         Runtime.Not_Null (Godot.Handle (Self)), [Owner_Id_Argument'Address, Transform_Argument'Address],
         System.Null_Address);
   end Shape_Owner_Set_Transform;

   Shape_Owner_Get_Transform_Bind : Runtime.Method_Cache;

   function Shape_Owner_Get_Transform
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32) return Godot.Transform2D is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Shape_Owner_Get_Transform_Bind, "CollisionObject2D", "shape_owner_get_transform", 3836996910,
         Runtime.Not_Null (Godot.Handle (Self)), [Owner_Id_Argument'Address], Result'Address);
      return Result;
   end Shape_Owner_Get_Transform;

   Shape_Owner_Get_Owner_Bind : Runtime.Method_Cache;

   function Shape_Owner_Get_Owner
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32) return Godot.Object.Object'Class is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Shape_Owner_Get_Owner_Bind, "CollisionObject2D", "shape_owner_get_owner", 3332903315,
         Runtime.Not_Null (Godot.Handle (Self)), [Owner_Id_Argument'Address], Result'Address);
      return Godot.Object.Object'Class (Runtime.Wrap (Result, Godot.Object.Object'Tag, Owned => False));
   end Shape_Owner_Get_Owner;

   Shape_Owner_Set_Disabled_Bind : Runtime.Method_Cache;

   procedure Shape_Owner_Set_Disabled
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32;
      Disabled : Boolean) is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Shape_Owner_Set_Disabled_Bind, "CollisionObject2D", "shape_owner_set_disabled", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Owner_Id_Argument'Address, Disabled_Argument'Address],
         System.Null_Address);
   end Shape_Owner_Set_Disabled;

   Is_Shape_Owner_Disabled_Bind : Runtime.Method_Cache;

   function Is_Shape_Owner_Disabled
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32) return Boolean is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Shape_Owner_Disabled_Bind, "CollisionObject2D", "is_shape_owner_disabled", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Owner_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Shape_Owner_Disabled;

   Shape_Owner_Set_One_Way_Collision_Bind : Runtime.Method_Cache;

   procedure Shape_Owner_Set_One_Way_Collision
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32;
      Enable   : Boolean) is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Shape_Owner_Set_One_Way_Collision_Bind, "CollisionObject2D", "shape_owner_set_one_way_collision",
         300928843, Runtime.Not_Null (Godot.Handle (Self)), [Owner_Id_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Shape_Owner_Set_One_Way_Collision;

   Is_Shape_Owner_One_Way_Collision_Enabled_Bind : Runtime.Method_Cache;

   function Is_Shape_Owner_One_Way_Collision_Enabled
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32) return Boolean is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Shape_Owner_One_Way_Collision_Enabled_Bind, "CollisionObject2D",
         "is_shape_owner_one_way_collision_enabled", 1116898809, Runtime.Not_Null (Godot.Handle (Self)),
         [Owner_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Shape_Owner_One_Way_Collision_Enabled;

   Shape_Owner_Set_One_Way_Collision_Margin_Bind : Runtime.Method_Cache;

   procedure Shape_Owner_Set_One_Way_Collision_Margin
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32;
      Margin   : Float) is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
      Margin_Argument : aliased constant Long_Float := Long_Float (Margin);
   begin
      Runtime.Call (Shape_Owner_Set_One_Way_Collision_Margin_Bind, "CollisionObject2D",
         "shape_owner_set_one_way_collision_margin", 1602489585, Runtime.Not_Null (Godot.Handle (Self)),
         [Owner_Id_Argument'Address, Margin_Argument'Address], System.Null_Address);
   end Shape_Owner_Set_One_Way_Collision_Margin;

   Get_Shape_Owner_One_Way_Collision_Margin_Bind : Runtime.Method_Cache;

   function Get_Shape_Owner_One_Way_Collision_Margin
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32) return Float is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Shape_Owner_One_Way_Collision_Margin_Bind, "CollisionObject2D",
         "get_shape_owner_one_way_collision_margin", 2339986948, Runtime.Not_Null (Godot.Handle (Self)),
         [Owner_Id_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Shape_Owner_One_Way_Collision_Margin;

   Get_Shape_Owner_One_Way_Collision_Direction_Bind : Runtime.Method_Cache;

   function Get_Shape_Owner_One_Way_Collision_Direction
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32) return Godot.Vector2 is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Shape_Owner_One_Way_Collision_Direction_Bind, "CollisionObject2D",
         "get_shape_owner_one_way_collision_direction", 2299179447, Runtime.Not_Null (Godot.Handle (Self)),
         [Owner_Id_Argument'Address], Result'Address);
      return Result;
   end Get_Shape_Owner_One_Way_Collision_Direction;

   Shape_Owner_Set_One_Way_Collision_Direction_Bind : Runtime.Method_Cache;

   procedure Shape_Owner_Set_One_Way_Collision_Direction
     (Self      : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id  : Interfaces.Unsigned_32;
      Direction : Godot.Vector2) is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
      Direction_Argument : aliased constant Godot.Vector2 := Direction;
   begin
      Runtime.Call (Shape_Owner_Set_One_Way_Collision_Direction_Bind, "CollisionObject2D",
         "shape_owner_set_one_way_collision_direction", 163021252, Runtime.Not_Null (Godot.Handle (Self)),
         [Owner_Id_Argument'Address, Direction_Argument'Address], System.Null_Address);
   end Shape_Owner_Set_One_Way_Collision_Direction;

   Shape_Owner_Add_Shape_Bind : Runtime.Method_Cache;

   procedure Shape_Owner_Add_Shape
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32;
      Shape    : Godot.Shape2D.Shape2D'Class) is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
      Shape_Argument : aliased constant System.Address := Godot.Handle (Shape);
   begin
      Runtime.Call (Shape_Owner_Add_Shape_Bind, "CollisionObject2D", "shape_owner_add_shape", 2077425081,
         Runtime.Not_Null (Godot.Handle (Self)), [Owner_Id_Argument'Address, Shape_Argument'Address],
         System.Null_Address);
   end Shape_Owner_Add_Shape;

   Shape_Owner_Get_Shape_Count_Bind : Runtime.Method_Cache;

   function Shape_Owner_Get_Shape_Count
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32) return Integer is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shape_Owner_Get_Shape_Count_Bind, "CollisionObject2D", "shape_owner_get_shape_count", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Owner_Id_Argument'Address], Result'Address);
      return Integer (Result);
   end Shape_Owner_Get_Shape_Count;

   Shape_Owner_Get_Shape_Bind : Runtime.Method_Cache;

   function Shape_Owner_Get_Shape
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32;
      Shape_Id : Integer) return Godot.Shape2D.Shape2D'Class is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
      Shape_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Id);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Shape_Owner_Get_Shape_Bind, "CollisionObject2D", "shape_owner_get_shape", 3106725749,
         Runtime.Not_Null (Godot.Handle (Self)), [Owner_Id_Argument'Address, Shape_Id_Argument'Address],
         Result'Address);
      return Godot.Shape2D.Shape2D'Class (Runtime.Wrap (Result, Godot.Shape2D.Shape2D'Tag, Owned => True));
   end Shape_Owner_Get_Shape;

   Shape_Owner_Get_Shape_Index_Bind : Runtime.Method_Cache;

   function Shape_Owner_Get_Shape_Index
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32;
      Shape_Id : Integer) return Integer is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
      Shape_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shape_Owner_Get_Shape_Index_Bind, "CollisionObject2D", "shape_owner_get_shape_index", 3175239445,
         Runtime.Not_Null (Godot.Handle (Self)), [Owner_Id_Argument'Address, Shape_Id_Argument'Address],
         Result'Address);
      return Integer (Result);
   end Shape_Owner_Get_Shape_Index;

   Shape_Owner_Remove_Shape_Bind : Runtime.Method_Cache;

   procedure Shape_Owner_Remove_Shape
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32;
      Shape_Id : Integer) is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
      Shape_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Id);
   begin
      Runtime.Call (Shape_Owner_Remove_Shape_Bind, "CollisionObject2D", "shape_owner_remove_shape", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Owner_Id_Argument'Address, Shape_Id_Argument'Address],
         System.Null_Address);
   end Shape_Owner_Remove_Shape;

   Shape_Owner_Clear_Shapes_Bind : Runtime.Method_Cache;

   procedure Shape_Owner_Clear_Shapes
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32) is
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Owner_Id);
   begin
      Runtime.Call (Shape_Owner_Clear_Shapes_Bind, "CollisionObject2D", "shape_owner_clear_shapes", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Owner_Id_Argument'Address], System.Null_Address);
   end Shape_Owner_Clear_Shapes;

   Shape_Find_Owner_Bind : Runtime.Method_Cache;

   function Shape_Find_Owner
     (Self        : Godot.CollisionObject2D.CollisionObject2D;
      Shape_Index : Integer) return Interfaces.Unsigned_32 is
      Shape_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shape_Find_Owner_Bind, "CollisionObject2D", "shape_find_owner", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Shape_Index_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Shape_Find_Owner;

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
      Input_Event_Callback :
        access procedure
          (Self           : in out Extended;
           Viewport_Value : Godot.Viewport.Viewport'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Shape_Idx      : Integer) := Input_Event;
      procedure Input_Event_Thunk
        is new Godot.Virtuals.CollisionObject2D.Input_Event
          (Extended, Input_Event_Callback);
      Mouse_Enter_Callback :
        access procedure
          (Self : in out Extended) := Mouse_Enter;
      procedure Mouse_Enter_Thunk
        is new Godot.Virtuals.CollisionObject2D.Mouse_Enter
          (Extended, Mouse_Enter_Callback);
      Mouse_Exit_Callback :
        access procedure
          (Self : in out Extended) := Mouse_Exit;
      procedure Mouse_Exit_Thunk
        is new Godot.Virtuals.CollisionObject2D.Mouse_Exit
          (Extended, Mouse_Exit_Callback);
      Mouse_Shape_Enter_Callback :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := Mouse_Shape_Enter;
      procedure Mouse_Shape_Enter_Thunk
        is new Godot.Virtuals.CollisionObject2D.Mouse_Shape_Enter
          (Extended, Mouse_Shape_Enter_Callback);
      Mouse_Shape_Exit_Callback :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := Mouse_Shape_Exit;
      procedure Mouse_Shape_Exit_Thunk
        is new Godot.Virtuals.CollisionObject2D.Mouse_Shape_Exit
          (Extended, Mouse_Shape_Exit_Callback);
      Draw_Callback :
        access procedure
          (Self : in out Extended) := Draw;
      procedure Draw_Thunk
        is new Godot.Virtuals.CanvasItem.Draw
          (Extended, Draw_Callback);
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
         Class := Registry.New_Class (Name, "CollisionObject2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Input_Event /= null then
            Registry.Add_Virtual (Class, "_input_event", Input_Event_Thunk'Unrestricted_Access);
         end if;
         if Mouse_Enter /= null then
            Registry.Add_Virtual (Class, "_mouse_enter", Mouse_Enter_Thunk'Unrestricted_Access);
         end if;
         if Mouse_Exit /= null then
            Registry.Add_Virtual (Class, "_mouse_exit", Mouse_Exit_Thunk'Unrestricted_Access);
         end if;
         if Mouse_Shape_Enter /= null then
            Registry.Add_Virtual (Class, "_mouse_shape_enter", Mouse_Shape_Enter_Thunk'Unrestricted_Access);
         end if;
         if Mouse_Shape_Exit /= null then
            Registry.Add_Virtual (Class, "_mouse_shape_exit", Mouse_Shape_Exit_Thunk'Unrestricted_Access);
         end if;
         if Draw /= null then
            Registry.Add_Virtual (Class, "_draw", Draw_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("CollisionObject2D", Godot.CollisionObject2D.CollisionObject2D'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.CollisionObject2D;
