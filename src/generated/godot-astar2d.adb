--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.AStar2D;

package body Godot.AStar2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AStar2D.AStar2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AStar2D'Class is
   begin
      return AStar2D'Class (Runtime.Construct_Object ("AStar2D", AStar2D'Tag));
   end Create;

   Get_Available_Point_Id_Bind : Runtime.Method_Cache;

   function Get_Available_Point_Id (Self : Godot.AStar2D.AStar2D) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Available_Point_Id_Bind, "AStar2D", "get_available_point_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Available_Point_Id;

   Add_Point_Bind : Runtime.Method_Cache;

   procedure Add_Point
     (Self         : Godot.AStar2D.AStar2D;
      Id           : Long_Long_Integer;
      Position     : Godot.Vector2;
      Weight_Scale : Float := 1.0) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Weight_Scale_Argument : aliased constant Long_Float := Long_Float (Weight_Scale);
   begin
      Runtime.Call (Add_Point_Bind, "AStar2D", "add_point", 4074201818, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Position_Argument'Address, Weight_Scale_Argument'Address], System.Null_Address);
   end Add_Point;

   Get_Point_Position_Bind : Runtime.Method_Cache;

   function Get_Point_Position (Self : Godot.AStar2D.AStar2D; Id : Long_Long_Integer) return Godot.Vector2 is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Point_Position_Bind, "AStar2D", "get_point_position", 2299179447,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Result;
   end Get_Point_Position;

   Set_Point_Position_Bind : Runtime.Method_Cache;

   procedure Set_Point_Position
     (Self     : Godot.AStar2D.AStar2D;
      Id       : Long_Long_Integer;
      Position : Godot.Vector2) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Set_Point_Position_Bind, "AStar2D", "set_point_position", 163021252,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Set_Point_Position;

   Get_Point_Weight_Scale_Bind : Runtime.Method_Cache;

   function Get_Point_Weight_Scale (Self : Godot.AStar2D.AStar2D; Id : Long_Long_Integer) return Float is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Point_Weight_Scale_Bind, "AStar2D", "get_point_weight_scale", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Point_Weight_Scale;

   Set_Point_Weight_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Point_Weight_Scale
     (Self         : Godot.AStar2D.AStar2D;
      Id           : Long_Long_Integer;
      Weight_Scale : Float) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Weight_Scale_Argument : aliased constant Long_Float := Long_Float (Weight_Scale);
   begin
      Runtime.Call (Set_Point_Weight_Scale_Bind, "AStar2D", "set_point_weight_scale", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Weight_Scale_Argument'Address],
         System.Null_Address);
   end Set_Point_Weight_Scale;

   Remove_Point_Bind : Runtime.Method_Cache;

   procedure Remove_Point (Self : Godot.AStar2D.AStar2D; Id : Long_Long_Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Remove_Point_Bind, "AStar2D", "remove_point", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address], System.Null_Address);
   end Remove_Point;

   Has_Point_Bind : Runtime.Method_Cache;

   function Has_Point (Self : Godot.AStar2D.AStar2D; Id : Long_Long_Integer) return Boolean is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Point_Bind, "AStar2D", "has_point", 1116898809, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Point;

   Get_Point_Connections_Bind : Runtime.Method_Cache;

   function Get_Point_Connections
     (Self : Godot.AStar2D.AStar2D;
      Id   : Long_Long_Integer) return Godot.PackedInt64Array is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.PackedInt64Array;
   begin
      Runtime.Call (Get_Point_Connections_Bind, "AStar2D", "get_point_connections", 2865087369,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Point_Connections;

   Get_Point_Ids_Bind : Runtime.Method_Cache;

   function Get_Point_Ids (Self : Godot.AStar2D.AStar2D) return Godot.PackedInt64Array is
      Result : aliased Godot.PackedInt64Array;
   begin
      Runtime.Call (Get_Point_Ids_Bind, "AStar2D", "get_point_ids", 3851388692,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Point_Ids;

   Set_Neighbor_Filter_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Neighbor_Filter_Enabled (Self : Godot.AStar2D.AStar2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Neighbor_Filter_Enabled_Bind, "AStar2D", "set_neighbor_filter_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Neighbor_Filter_Enabled;

   Is_Neighbor_Filter_Enabled_Bind : Runtime.Method_Cache;

   function Is_Neighbor_Filter_Enabled (Self : Godot.AStar2D.AStar2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Neighbor_Filter_Enabled_Bind, "AStar2D", "is_neighbor_filter_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Neighbor_Filter_Enabled;

   Set_Point_Disabled_Bind : Runtime.Method_Cache;

   procedure Set_Point_Disabled
     (Self     : Godot.AStar2D.AStar2D;
      Id       : Long_Long_Integer;
      Disabled : Boolean := True) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Set_Point_Disabled_Bind, "AStar2D", "set_point_disabled", 972357352,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Disabled_Argument'Address], System.Null_Address);
   end Set_Point_Disabled;

   Is_Point_Disabled_Bind : Runtime.Method_Cache;

   function Is_Point_Disabled (Self : Godot.AStar2D.AStar2D; Id : Long_Long_Integer) return Boolean is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Point_Disabled_Bind, "AStar2D", "is_point_disabled", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Point_Disabled;

   Connect_Points_Bind : Runtime.Method_Cache;

   procedure Connect_Points
     (Self          : Godot.AStar2D.AStar2D;
      Id            : Long_Long_Integer;
      To_Id         : Long_Long_Integer;
      Bidirectional : Boolean := True) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      To_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Id);
      Bidirectional_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Bidirectional);
   begin
      Runtime.Call (Connect_Points_Bind, "AStar2D", "connect_points", 3710494224,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, To_Id_Argument'Address,
         Bidirectional_Argument'Address], System.Null_Address);
   end Connect_Points;

   Disconnect_Points_Bind : Runtime.Method_Cache;

   procedure Disconnect_Points
     (Self          : Godot.AStar2D.AStar2D;
      Id            : Long_Long_Integer;
      To_Id         : Long_Long_Integer;
      Bidirectional : Boolean := True) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      To_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Id);
      Bidirectional_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Bidirectional);
   begin
      Runtime.Call (Disconnect_Points_Bind, "AStar2D", "disconnect_points", 3710494224,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, To_Id_Argument'Address,
         Bidirectional_Argument'Address], System.Null_Address);
   end Disconnect_Points;

   Are_Points_Connected_Bind : Runtime.Method_Cache;

   function Are_Points_Connected
     (Self          : Godot.AStar2D.AStar2D;
      Id            : Long_Long_Integer;
      To_Id         : Long_Long_Integer;
      Bidirectional : Boolean := True) return Boolean is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      To_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Id);
      Bidirectional_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Bidirectional);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Are_Points_Connected_Bind, "AStar2D", "are_points_connected", 2288175859,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, To_Id_Argument'Address,
         Bidirectional_Argument'Address], Result'Address);
      return Result /= 0;
   end Are_Points_Connected;

   Get_Point_Count_Bind : Runtime.Method_Cache;

   function Get_Point_Count (Self : Godot.AStar2D.AStar2D) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Point_Count_Bind, "AStar2D", "get_point_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Point_Count;

   Get_Point_Capacity_Bind : Runtime.Method_Cache;

   function Get_Point_Capacity (Self : Godot.AStar2D.AStar2D) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Point_Capacity_Bind, "AStar2D", "get_point_capacity", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Point_Capacity;

   Reserve_Space_Bind : Runtime.Method_Cache;

   procedure Reserve_Space (Self : Godot.AStar2D.AStar2D; Num_Nodes : Long_Long_Integer) is
      Num_Nodes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Num_Nodes);
   begin
      Runtime.Call (Reserve_Space_Bind, "AStar2D", "reserve_space", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Num_Nodes_Argument'Address], System.Null_Address);
   end Reserve_Space;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.AStar2D.AStar2D) is
   begin
      Runtime.Call (Clear_Bind, "AStar2D", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Get_Closest_Point_Bind : Runtime.Method_Cache;

   function Get_Closest_Point
     (Self             : Godot.AStar2D.AStar2D;
      To_Position      : Godot.Vector2;
      Include_Disabled : Boolean := False) return Long_Long_Integer is
      To_Position_Argument : aliased constant Godot.Vector2 := To_Position;
      Include_Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Include_Disabled);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Closest_Point_Bind, "AStar2D", "get_closest_point", 2300324924,
         Runtime.Not_Null (Godot.Handle (Self)), [To_Position_Argument'Address, Include_Disabled_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Get_Closest_Point;

   Get_Closest_Position_In_Segment_Bind : Runtime.Method_Cache;

   function Get_Closest_Position_In_Segment
     (Self        : Godot.AStar2D.AStar2D;
      To_Position : Godot.Vector2) return Godot.Vector2 is
      To_Position_Argument : aliased constant Godot.Vector2 := To_Position;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Closest_Position_In_Segment_Bind, "AStar2D", "get_closest_position_in_segment", 2656412154,
         Runtime.Not_Null (Godot.Handle (Self)), [To_Position_Argument'Address], Result'Address);
      return Result;
   end Get_Closest_Position_In_Segment;

   Get_Point_Path_Bind : Runtime.Method_Cache;

   function Get_Point_Path
     (Self               : Godot.AStar2D.AStar2D;
      From_Id            : Long_Long_Integer;
      To_Id              : Long_Long_Integer;
      Allow_Partial_Path : Boolean := False) return Godot.PackedVector2Array is
      From_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Id);
      To_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Id);
      Allow_Partial_Path_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Partial_Path);
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Point_Path_Bind, "AStar2D", "get_point_path", 3427490392,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Id_Argument'Address, To_Id_Argument'Address,
         Allow_Partial_Path_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Point_Path;

   Get_Id_Path_Bind : Runtime.Method_Cache;

   function Get_Id_Path
     (Self               : Godot.AStar2D.AStar2D;
      From_Id            : Long_Long_Integer;
      To_Id              : Long_Long_Integer;
      Allow_Partial_Path : Boolean := False) return Godot.PackedInt64Array is
      From_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Id);
      To_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Id);
      Allow_Partial_Path_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Partial_Path);
      Result : aliased Godot.PackedInt64Array;
   begin
      Runtime.Call (Get_Id_Path_Bind, "AStar2D", "get_id_path", 3136199648, Runtime.Not_Null (Godot.Handle (Self)),
         [From_Id_Argument'Address, To_Id_Argument'Address, Allow_Partial_Path_Argument'Address],
         Result.Value.Native'Address);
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
      Filter_Neighbor_Callback :
        access function
          (Self        : in out Extended;
           From_Id     : Long_Long_Integer;
           Neighbor_Id : Long_Long_Integer)
          return Boolean := Filter_Neighbor;
      procedure Filter_Neighbor_Thunk
        is new Godot.Virtuals.AStar2D.Filter_Neighbor
          (Extended, Filter_Neighbor_Callback);
      Estimate_Cost_Callback :
        access function
          (Self    : in out Extended;
           From_Id : Long_Long_Integer;
           End_Id  : Long_Long_Integer)
          return Float := Estimate_Cost;
      procedure Estimate_Cost_Thunk
        is new Godot.Virtuals.AStar2D.Estimate_Cost
          (Extended, Estimate_Cost_Callback);
      Compute_Cost_Callback :
        access function
          (Self    : in out Extended;
           From_Id : Long_Long_Integer;
           To_Id   : Long_Long_Integer)
          return Float := Compute_Cost;
      procedure Compute_Cost_Thunk
        is new Godot.Virtuals.AStar2D.Compute_Cost
          (Extended, Compute_Cost_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "AStar2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Filter_Neighbor /= null then
            Registry.Add_Virtual (Class, "_filter_neighbor", Filter_Neighbor_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("AStar2D", Godot.AStar2D.AStar2D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AStar2D;
