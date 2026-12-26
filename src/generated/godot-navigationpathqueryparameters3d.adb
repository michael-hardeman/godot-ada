--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.NavigationPathQueryParameters3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return NavigationPathQueryParameters3D'Class is
   begin
      return NavigationPathQueryParameters3D'Class (Runtime.Construct_Object ("NavigationPathQueryParameters3D",
        NavigationPathQueryParameters3D'Tag));
   end Create;

   Set_Pathfinding_Algorithm_Bind : Runtime.Method_Cache;

   procedure Set_Pathfinding_Algorithm
     (Self                  : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Pathfinding_Algorithm : Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm) is
      Pathfinding_Algorithm_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm'Enum_Rep (Pathfinding_Algorithm);
   begin
      Runtime.Call (Set_Pathfinding_Algorithm_Bind, "NavigationPathQueryParameters3D", "set_pathfinding_algorithm",
         394560454, Runtime.Not_Null (Godot.Handle (Self)), [Pathfinding_Algorithm_Argument'Address],
         System.Null_Address);
   end Set_Pathfinding_Algorithm;

   Get_Pathfinding_Algorithm_Bind : Runtime.Method_Cache;

   function Get_Pathfinding_Algorithm
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D)
     return Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Pathfinding_Algorithm_Bind, "NavigationPathQueryParameters3D", "get_pathfinding_algorithm",
         3398491350, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm'Enum_Val (Result);
   end Get_Pathfinding_Algorithm;

   Set_Path_Postprocessing_Bind : Runtime.Method_Cache;

   procedure Set_Path_Postprocessing
     (Self                : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Path_Postprocessing : Godot.NavigationPathQueryParameters3D.PathPostProcessing) is
      Path_Postprocessing_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.NavigationPathQueryParameters3D.PathPostProcessing'Enum_Rep (Path_Postprocessing);
   begin
      Runtime.Call (Set_Path_Postprocessing_Bind, "NavigationPathQueryParameters3D", "set_path_postprocessing",
         2267362344, Runtime.Not_Null (Godot.Handle (Self)), [Path_Postprocessing_Argument'Address],
         System.Null_Address);
   end Set_Path_Postprocessing;

   Get_Path_Postprocessing_Bind : Runtime.Method_Cache;

   function Get_Path_Postprocessing
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D)
     return Godot.NavigationPathQueryParameters3D.PathPostProcessing is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Path_Postprocessing_Bind, "NavigationPathQueryParameters3D", "get_path_postprocessing",
         3883858360, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationPathQueryParameters3D.PathPostProcessing'Enum_Val (Result);
   end Get_Path_Postprocessing;

   Set_Map_Bind : Runtime.Method_Cache;

   procedure Set_Map (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D; Map : Godot.RID) is
      Map_Argument : aliased constant Godot.RID := Map;
   begin
      Runtime.Call (Set_Map_Bind, "NavigationPathQueryParameters3D", "set_map", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Map_Argument'Address], System.Null_Address);
   end Set_Map;

   Get_Map_Bind : Runtime.Method_Cache;

   function Get_Map (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Map_Bind, "NavigationPathQueryParameters3D", "get_map", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Map;

   Set_Start_Position_Bind : Runtime.Method_Cache;

   procedure Set_Start_Position
     (Self           : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Start_Position : Godot.Vector3) is
      Start_Position_Argument : aliased constant Godot.Vector3 := Start_Position;
   begin
      Runtime.Call (Set_Start_Position_Bind, "NavigationPathQueryParameters3D", "set_start_position", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Start_Position_Argument'Address], System.Null_Address);
   end Set_Start_Position;

   Get_Start_Position_Bind : Runtime.Method_Cache;

   function Get_Start_Position
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Start_Position_Bind, "NavigationPathQueryParameters3D", "get_start_position", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Start_Position;

   Set_Target_Position_Bind : Runtime.Method_Cache;

   procedure Set_Target_Position
     (Self            : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Target_Position : Godot.Vector3) is
      Target_Position_Argument : aliased constant Godot.Vector3 := Target_Position;
   begin
      Runtime.Call (Set_Target_Position_Bind, "NavigationPathQueryParameters3D", "set_target_position", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Target_Position_Argument'Address], System.Null_Address);
   end Set_Target_Position;

   Get_Target_Position_Bind : Runtime.Method_Cache;

   function Get_Target_Position
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Target_Position_Bind, "NavigationPathQueryParameters3D", "get_target_position", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Target_Position;

   Set_Navigation_Layers_Bind : Runtime.Method_Cache;

   procedure Set_Navigation_Layers
     (Self              : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Navigation_Layers : Interfaces.Unsigned_32) is
      Navigation_Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Navigation_Layers);
   begin
      Runtime.Call (Set_Navigation_Layers_Bind, "NavigationPathQueryParameters3D", "set_navigation_layers",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Navigation_Layers_Argument'Address], System.Null_Address);
   end Set_Navigation_Layers;

   Get_Navigation_Layers_Bind : Runtime.Method_Cache;

   function Get_Navigation_Layers
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Navigation_Layers_Bind, "NavigationPathQueryParameters3D", "get_navigation_layers",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Navigation_Layers;

   Set_Metadata_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Metadata_Flags
     (Self  : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Flags : Godot.NavigationPathQueryParameters3D.PathMetadataFlags) is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
   begin
      Runtime.Call (Set_Metadata_Flags_Bind, "NavigationPathQueryParameters3D", "set_metadata_flags", 2713846708,
         Runtime.Not_Null (Godot.Handle (Self)), [Flags_Argument'Address], System.Null_Address);
   end Set_Metadata_Flags;

   Get_Metadata_Flags_Bind : Runtime.Method_Cache;

   function Get_Metadata_Flags
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D)
     return Godot.NavigationPathQueryParameters3D.PathMetadataFlags is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Metadata_Flags_Bind, "NavigationPathQueryParameters3D", "get_metadata_flags", 1582332802,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationPathQueryParameters3D.PathMetadataFlags (Runtime.To_Unsigned_64 (Result));
   end Get_Metadata_Flags;

   Set_Simplify_Path_Bind : Runtime.Method_Cache;

   procedure Set_Simplify_Path
     (Self    : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Simplify_Path_Bind, "NavigationPathQueryParameters3D", "set_simplify_path", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Simplify_Path;

   Get_Simplify_Path_Bind : Runtime.Method_Cache;

   function Get_Simplify_Path
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Simplify_Path_Bind, "NavigationPathQueryParameters3D", "get_simplify_path", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Simplify_Path;

   Set_Simplify_Epsilon_Bind : Runtime.Method_Cache;

   procedure Set_Simplify_Epsilon
     (Self    : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Epsilon : Float) is
      Epsilon_Argument : aliased constant Long_Float := Long_Float (Epsilon);
   begin
      Runtime.Call (Set_Simplify_Epsilon_Bind, "NavigationPathQueryParameters3D", "set_simplify_epsilon", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Epsilon_Argument'Address], System.Null_Address);
   end Set_Simplify_Epsilon;

   Get_Simplify_Epsilon_Bind : Runtime.Method_Cache;

   function Get_Simplify_Epsilon
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Simplify_Epsilon_Bind, "NavigationPathQueryParameters3D", "get_simplify_epsilon", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Simplify_Epsilon;

   Set_Included_Regions_Bind : Runtime.Method_Cache;

   procedure Set_Included_Regions
     (Self    : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Regions : Godot.GArray) is
   begin
      Runtime.Call (Set_Included_Regions_Bind, "NavigationPathQueryParameters3D", "set_included_regions", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Regions.Value.Native'Address], System.Null_Address);
   end Set_Included_Regions;

   Get_Included_Regions_Bind : Runtime.Method_Cache;

   function Get_Included_Regions
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Included_Regions_Bind, "NavigationPathQueryParameters3D", "get_included_regions", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Included_Regions;

   Set_Excluded_Regions_Bind : Runtime.Method_Cache;

   procedure Set_Excluded_Regions
     (Self    : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Regions : Godot.GArray) is
   begin
      Runtime.Call (Set_Excluded_Regions_Bind, "NavigationPathQueryParameters3D", "set_excluded_regions", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Regions.Value.Native'Address], System.Null_Address);
   end Set_Excluded_Regions;

   Get_Excluded_Regions_Bind : Runtime.Method_Cache;

   function Get_Excluded_Regions
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Excluded_Regions_Bind, "NavigationPathQueryParameters3D", "get_excluded_regions", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Excluded_Regions;

   Set_Path_Return_Max_Length_Bind : Runtime.Method_Cache;

   procedure Set_Path_Return_Max_Length
     (Self   : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Length : Float) is
      Length_Argument : aliased constant Long_Float := Long_Float (Length);
   begin
      Runtime.Call (Set_Path_Return_Max_Length_Bind, "NavigationPathQueryParameters3D", "set_path_return_max_length",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Length_Argument'Address], System.Null_Address);
   end Set_Path_Return_Max_Length;

   Get_Path_Return_Max_Length_Bind : Runtime.Method_Cache;

   function Get_Path_Return_Max_Length
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Path_Return_Max_Length_Bind, "NavigationPathQueryParameters3D", "get_path_return_max_length",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Path_Return_Max_Length;

   Set_Path_Return_Max_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Path_Return_Max_Radius
     (Self   : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Radius : Float) is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Path_Return_Max_Radius_Bind, "NavigationPathQueryParameters3D", "set_path_return_max_radius",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Radius_Argument'Address], System.Null_Address);
   end Set_Path_Return_Max_Radius;

   Get_Path_Return_Max_Radius_Bind : Runtime.Method_Cache;

   function Get_Path_Return_Max_Radius
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Path_Return_Max_Radius_Bind, "NavigationPathQueryParameters3D", "get_path_return_max_radius",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Path_Return_Max_Radius;

   Set_Path_Search_Max_Polygons_Bind : Runtime.Method_Cache;

   procedure Set_Path_Search_Max_Polygons
     (Self         : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Max_Polygons : Integer) is
      Max_Polygons_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Polygons);
   begin
      Runtime.Call (Set_Path_Search_Max_Polygons_Bind, "NavigationPathQueryParameters3D",
         "set_path_search_max_polygons", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Max_Polygons_Argument'Address], System.Null_Address);
   end Set_Path_Search_Max_Polygons;

   Get_Path_Search_Max_Polygons_Bind : Runtime.Method_Cache;

   function Get_Path_Search_Max_Polygons
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Path_Search_Max_Polygons_Bind, "NavigationPathQueryParameters3D",
         "get_path_search_max_polygons", 3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Integer (Result);
   end Get_Path_Search_Max_Polygons;

   Set_Path_Search_Max_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Path_Search_Max_Distance
     (Self     : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Path_Search_Max_Distance_Bind, "NavigationPathQueryParameters3D",
         "set_path_search_max_distance", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Distance_Argument'Address], System.Null_Address);
   end Set_Path_Search_Max_Distance;

   Get_Path_Search_Max_Distance_Bind : Runtime.Method_Cache;

   function Get_Path_Search_Max_Distance
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Path_Search_Max_Distance_Bind, "NavigationPathQueryParameters3D",
         "get_path_search_max_distance", 1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Float (Result);
   end Get_Path_Search_Max_Distance;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "NavigationPathQueryParameters3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("NavigationPathQueryParameters3D",
        Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.NavigationPathQueryParameters3D;
