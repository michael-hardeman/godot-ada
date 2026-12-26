--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.AStarGrid2D;

package body Godot.AStarGrid2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AStarGrid2D.AStarGrid2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AStarGrid2D'Class is
   begin
      return AStarGrid2D'Class (Runtime.Construct_Object ("AStarGrid2D", AStarGrid2D'Tag));
   end Create;

   Set_Region_Bind : Runtime.Method_Cache;

   procedure Set_Region (Self : Godot.AStarGrid2D.AStarGrid2D; Region : Godot.Rect2i) is
      Region_Argument : aliased constant Godot.Rect2i := Region;
   begin
      Runtime.Call (Set_Region_Bind, "AStarGrid2D", "set_region", 1763793166, Runtime.Not_Null (Godot.Handle (Self)),
         [Region_Argument'Address], System.Null_Address);
   end Set_Region;

   Get_Region_Bind : Runtime.Method_Cache;

   function Get_Region (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.Rect2i is
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call (Get_Region_Bind, "AStarGrid2D", "get_region", 410525958, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Region;

   Set_Size_Bind : Runtime.Method_Cache;

   procedure Set_Size (Self : Godot.AStarGrid2D.AStarGrid2D; Size : Godot.Vector2i) is
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Set_Size_Bind, "AStarGrid2D", "set_size", 1130785943, Runtime.Not_Null (Godot.Handle (Self)),
         [Size_Argument'Address], System.Null_Address);
   end Set_Size;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Size_Bind, "AStarGrid2D", "get_size", 3690982128, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Size;

   Set_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Offset (Self : Godot.AStarGrid2D.AStarGrid2D; Offset : Godot.Vector2) is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
   begin
      Runtime.Call (Set_Offset_Bind, "AStarGrid2D", "set_offset", 743155724, Runtime.Not_Null (Godot.Handle (Self)),
         [Offset_Argument'Address], System.Null_Address);
   end Set_Offset;

   Get_Offset_Bind : Runtime.Method_Cache;

   function Get_Offset (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Offset_Bind, "AStarGrid2D", "get_offset", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Offset;

   Set_Cell_Size_Bind : Runtime.Method_Cache;

   procedure Set_Cell_Size (Self : Godot.AStarGrid2D.AStarGrid2D; Cell_Size : Godot.Vector2) is
      Cell_Size_Argument : aliased constant Godot.Vector2 := Cell_Size;
   begin
      Runtime.Call (Set_Cell_Size_Bind, "AStarGrid2D", "set_cell_size", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Cell_Size_Argument'Address], System.Null_Address);
   end Set_Cell_Size;

   Get_Cell_Size_Bind : Runtime.Method_Cache;

   function Get_Cell_Size (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Cell_Size_Bind, "AStarGrid2D", "get_cell_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Cell_Size;

   Set_Cell_Shape_Bind : Runtime.Method_Cache;

   procedure Set_Cell_Shape (Self : Godot.AStarGrid2D.AStarGrid2D; Cell_Shape : Godot.AStarGrid2D.CellShape) is
      Cell_Shape_Argument : aliased constant Interfaces.Integer_64 := Godot.AStarGrid2D.CellShape'Enum_Rep (Cell_Shape);
   begin
      Runtime.Call (Set_Cell_Shape_Bind, "AStarGrid2D", "set_cell_shape", 4130591146,
         Runtime.Not_Null (Godot.Handle (Self)), [Cell_Shape_Argument'Address], System.Null_Address);
   end Set_Cell_Shape;

   Get_Cell_Shape_Bind : Runtime.Method_Cache;

   function Get_Cell_Shape (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.AStarGrid2D.CellShape is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Cell_Shape_Bind, "AStarGrid2D", "get_cell_shape", 3293463634,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AStarGrid2D.CellShape'Enum_Val (Result);
   end Get_Cell_Shape;

   Is_In_Bounds_Bind : Runtime.Method_Cache;

   function Is_In_Bounds
     (Self : Godot.AStarGrid2D.AStarGrid2D;
      X    : Integer;
      Y    : Integer) return Boolean is
      X_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (X);
      Y_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Y);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_In_Bounds_Bind, "AStarGrid2D", "is_in_bounds", 2522259332,
         Runtime.Not_Null (Godot.Handle (Self)), [X_Argument'Address, Y_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_In_Bounds;

   Is_In_Boundsv_Bind : Runtime.Method_Cache;

   function Is_In_Boundsv (Self : Godot.AStarGrid2D.AStarGrid2D; Id : Godot.Vector2i) return Boolean is
      Id_Argument : aliased constant Godot.Vector2i := Id;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_In_Boundsv_Bind, "AStarGrid2D", "is_in_boundsv", 3900751641,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_In_Boundsv;

   Is_Dirty_Bind : Runtime.Method_Cache;

   function Is_Dirty (Self : Godot.AStarGrid2D.AStarGrid2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Dirty_Bind, "AStarGrid2D", "is_dirty", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Dirty;

   Update_Bind : Runtime.Method_Cache;

   procedure Update (Self : Godot.AStarGrid2D.AStarGrid2D) is
   begin
      Runtime.Call (Update_Bind, "AStarGrid2D", "update", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Update;

   Set_Jumping_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Jumping_Enabled (Self : Godot.AStarGrid2D.AStarGrid2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Jumping_Enabled_Bind, "AStarGrid2D", "set_jumping_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Jumping_Enabled;

   Is_Jumping_Enabled_Bind : Runtime.Method_Cache;

   function Is_Jumping_Enabled (Self : Godot.AStarGrid2D.AStarGrid2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Jumping_Enabled_Bind, "AStarGrid2D", "is_jumping_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Jumping_Enabled;

   Set_Diagonal_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Diagonal_Mode (Self : Godot.AStarGrid2D.AStarGrid2D; Mode : Godot.AStarGrid2D.DiagonalMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.AStarGrid2D.DiagonalMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Diagonal_Mode_Bind, "AStarGrid2D", "set_diagonal_mode", 1017829798,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Diagonal_Mode;

   Get_Diagonal_Mode_Bind : Runtime.Method_Cache;

   function Get_Diagonal_Mode (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.AStarGrid2D.DiagonalMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Diagonal_Mode_Bind, "AStarGrid2D", "get_diagonal_mode", 3129282674,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AStarGrid2D.DiagonalMode'Enum_Val (Result);
   end Get_Diagonal_Mode;

   Set_Default_Compute_Heuristic_Bind : Runtime.Method_Cache;

   procedure Set_Default_Compute_Heuristic
     (Self            : Godot.AStarGrid2D.AStarGrid2D;
      Heuristic_Value : Godot.AStarGrid2D.Heuristic) is
      Heuristic_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AStarGrid2D.Heuristic'Enum_Rep (Heuristic_Value);
   begin
      Runtime.Call (Set_Default_Compute_Heuristic_Bind, "AStarGrid2D", "set_default_compute_heuristic", 1044375519,
         Runtime.Not_Null (Godot.Handle (Self)), [Heuristic_Value_Argument'Address], System.Null_Address);
   end Set_Default_Compute_Heuristic;

   Get_Default_Compute_Heuristic_Bind : Runtime.Method_Cache;

   function Get_Default_Compute_Heuristic (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.AStarGrid2D.Heuristic is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Default_Compute_Heuristic_Bind, "AStarGrid2D", "get_default_compute_heuristic", 2074731422,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AStarGrid2D.Heuristic'Enum_Val (Result);
   end Get_Default_Compute_Heuristic;

   Set_Default_Estimate_Heuristic_Bind : Runtime.Method_Cache;

   procedure Set_Default_Estimate_Heuristic
     (Self            : Godot.AStarGrid2D.AStarGrid2D;
      Heuristic_Value : Godot.AStarGrid2D.Heuristic) is
      Heuristic_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AStarGrid2D.Heuristic'Enum_Rep (Heuristic_Value);
   begin
      Runtime.Call (Set_Default_Estimate_Heuristic_Bind, "AStarGrid2D", "set_default_estimate_heuristic", 1044375519,
         Runtime.Not_Null (Godot.Handle (Self)), [Heuristic_Value_Argument'Address], System.Null_Address);
   end Set_Default_Estimate_Heuristic;

   Get_Default_Estimate_Heuristic_Bind : Runtime.Method_Cache;

   function Get_Default_Estimate_Heuristic (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.AStarGrid2D.Heuristic is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Default_Estimate_Heuristic_Bind, "AStarGrid2D", "get_default_estimate_heuristic", 2074731422,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AStarGrid2D.Heuristic'Enum_Val (Result);
   end Get_Default_Estimate_Heuristic;

   Set_Point_Solid_Bind : Runtime.Method_Cache;

   procedure Set_Point_Solid
     (Self  : Godot.AStarGrid2D.AStarGrid2D;
      Id    : Godot.Vector2i;
      Solid : Boolean := True) is
      Id_Argument : aliased constant Godot.Vector2i := Id;
      Solid_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Solid);
   begin
      Runtime.Call (Set_Point_Solid_Bind, "AStarGrid2D", "set_point_solid", 1765703753,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Solid_Argument'Address], System.Null_Address);
   end Set_Point_Solid;

   Is_Point_Solid_Bind : Runtime.Method_Cache;

   function Is_Point_Solid (Self : Godot.AStarGrid2D.AStarGrid2D; Id : Godot.Vector2i) return Boolean is
      Id_Argument : aliased constant Godot.Vector2i := Id;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Point_Solid_Bind, "AStarGrid2D", "is_point_solid", 3900751641,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Point_Solid;

   Set_Point_Weight_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Point_Weight_Scale
     (Self         : Godot.AStarGrid2D.AStarGrid2D;
      Id           : Godot.Vector2i;
      Weight_Scale : Float) is
      Id_Argument : aliased constant Godot.Vector2i := Id;
      Weight_Scale_Argument : aliased constant Long_Float := Long_Float (Weight_Scale);
   begin
      Runtime.Call (Set_Point_Weight_Scale_Bind, "AStarGrid2D", "set_point_weight_scale", 2262553149,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Weight_Scale_Argument'Address],
         System.Null_Address);
   end Set_Point_Weight_Scale;

   Get_Point_Weight_Scale_Bind : Runtime.Method_Cache;

   function Get_Point_Weight_Scale (Self : Godot.AStarGrid2D.AStarGrid2D; Id : Godot.Vector2i) return Float is
      Id_Argument : aliased constant Godot.Vector2i := Id;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Point_Weight_Scale_Bind, "AStarGrid2D", "get_point_weight_scale", 719993801,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Point_Weight_Scale;

   Fill_Solid_Region_Bind : Runtime.Method_Cache;

   procedure Fill_Solid_Region
     (Self   : Godot.AStarGrid2D.AStarGrid2D;
      Region : Godot.Rect2i;
      Solid  : Boolean := True) is
      Region_Argument : aliased constant Godot.Rect2i := Region;
      Solid_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Solid);
   begin
      Runtime.Call (Fill_Solid_Region_Bind, "AStarGrid2D", "fill_solid_region", 2261970063,
         Runtime.Not_Null (Godot.Handle (Self)), [Region_Argument'Address, Solid_Argument'Address],
         System.Null_Address);
   end Fill_Solid_Region;

   Fill_Weight_Scale_Region_Bind : Runtime.Method_Cache;

   procedure Fill_Weight_Scale_Region
     (Self         : Godot.AStarGrid2D.AStarGrid2D;
      Region       : Godot.Rect2i;
      Weight_Scale : Float) is
      Region_Argument : aliased constant Godot.Rect2i := Region;
      Weight_Scale_Argument : aliased constant Long_Float := Long_Float (Weight_Scale);
   begin
      Runtime.Call (Fill_Weight_Scale_Region_Bind, "AStarGrid2D", "fill_weight_scale_region", 2793244083,
         Runtime.Not_Null (Godot.Handle (Self)), [Region_Argument'Address, Weight_Scale_Argument'Address],
         System.Null_Address);
   end Fill_Weight_Scale_Region;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.AStarGrid2D.AStarGrid2D) is
   begin
      Runtime.Call (Clear_Bind, "AStarGrid2D", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Get_Point_Position_Bind : Runtime.Method_Cache;

   function Get_Point_Position (Self : Godot.AStarGrid2D.AStarGrid2D; Id : Godot.Vector2i) return Godot.Vector2 is
      Id_Argument : aliased constant Godot.Vector2i := Id;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Point_Position_Bind, "AStarGrid2D", "get_point_position", 108438297,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Result;
   end Get_Point_Position;

   Get_Point_Data_In_Region_Bind : Runtime.Method_Cache;

   function Get_Point_Data_In_Region
     (Self   : Godot.AStarGrid2D.AStarGrid2D;
      Region : Godot.Rect2i) return Godot.GArray is
      Region_Argument : aliased constant Godot.Rect2i := Region;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Point_Data_In_Region_Bind, "AStarGrid2D", "get_point_data_in_region", 3893818462,
         Runtime.Not_Null (Godot.Handle (Self)), [Region_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Point_Data_In_Region;

   Get_Point_Path_Bind : Runtime.Method_Cache;

   function Get_Point_Path
     (Self               : Godot.AStarGrid2D.AStarGrid2D;
      From_Id            : Godot.Vector2i;
      To_Id              : Godot.Vector2i;
      Allow_Partial_Path : Boolean := False) return Godot.PackedVector2Array is
      From_Id_Argument : aliased constant Godot.Vector2i := From_Id;
      To_Id_Argument : aliased constant Godot.Vector2i := To_Id;
      Allow_Partial_Path_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Partial_Path);
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Point_Path_Bind, "AStarGrid2D", "get_point_path", 1641925693,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Id_Argument'Address, To_Id_Argument'Address,
         Allow_Partial_Path_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Point_Path;

   Get_Id_Path_Bind : Runtime.Method_Cache;

   function Get_Id_Path
     (Self               : Godot.AStarGrid2D.AStarGrid2D;
      From_Id            : Godot.Vector2i;
      To_Id              : Godot.Vector2i;
      Allow_Partial_Path : Boolean := False) return Godot.GArray is
      From_Id_Argument : aliased constant Godot.Vector2i := From_Id;
      To_Id_Argument : aliased constant Godot.Vector2i := To_Id;
      Allow_Partial_Path_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Partial_Path);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Id_Path_Bind, "AStarGrid2D", "get_id_path", 1918132273,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Id_Argument'Address, To_Id_Argument'Address,
         Allow_Partial_Path_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Id_Path;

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
      Estimate_Cost_Callback :
        access function
          (Self    : in out Extended;
           From_Id : Godot.Vector2i;
           End_Id  : Godot.Vector2i)
          return Float := Estimate_Cost;
      procedure Estimate_Cost_Thunk
        is new Godot.Virtuals.AStarGrid2D.Estimate_Cost
          (Extended, Estimate_Cost_Callback);
      Compute_Cost_Callback :
        access function
          (Self    : in out Extended;
           From_Id : Godot.Vector2i;
           To_Id   : Godot.Vector2i)
          return Float := Compute_Cost;
      procedure Compute_Cost_Thunk
        is new Godot.Virtuals.AStarGrid2D.Compute_Cost
          (Extended, Compute_Cost_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "AStarGrid2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Estimate_Cost /= null then
            Registry.Add_Virtual (Class, "_estimate_cost", Estimate_Cost_Thunk'Unrestricted_Access);
         end if;
         if Compute_Cost /= null then
            Registry.Add_Virtual (Class, "_compute_cost", Compute_Cost_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("AStarGrid2D", Godot.AStarGrid2D.AStarGrid2D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AStarGrid2D;
