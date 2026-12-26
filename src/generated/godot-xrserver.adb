--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.XRInterface;
with Godot.XRTracker;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.XRServer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.XRServer.XRServer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return XRServer is
   begin
      return XRServer (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "XRServer"), XRServer'Tag, Owned => False));
   end Singleton;

   function Create return XRServer'Class is
   begin
      return XRServer'Class (Runtime.Construct_Object ("XRServer", XRServer'Tag));
   end Create;

   Get_World_Scale_Bind : Runtime.Method_Cache;

   function Get_World_Scale (Self : Godot.XRServer.XRServer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_World_Scale_Bind, "XRServer", "get_world_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_World_Scale;

   Set_World_Scale_Bind : Runtime.Method_Cache;

   procedure Set_World_Scale (Self : Godot.XRServer.XRServer; Scale : Long_Float) is
      Scale_Argument : aliased constant Long_Float := Scale;
   begin
      Runtime.Call (Set_World_Scale_Bind, "XRServer", "set_world_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_World_Scale;

   Get_World_Origin_Bind : Runtime.Method_Cache;

   function Get_World_Origin (Self : Godot.XRServer.XRServer) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_World_Origin_Bind, "XRServer", "get_world_origin", 3229777777,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_World_Origin;

   Set_World_Origin_Bind : Runtime.Method_Cache;

   procedure Set_World_Origin (Self : Godot.XRServer.XRServer; World_Origin : Godot.Transform3D) is
      World_Origin_Argument : aliased constant Godot.Transform3D := World_Origin;
   begin
      Runtime.Call (Set_World_Origin_Bind, "XRServer", "set_world_origin", 2952846383,
         Runtime.Not_Null (Godot.Handle (Self)), [World_Origin_Argument'Address], System.Null_Address);
   end Set_World_Origin;

   Get_Reference_Frame_Bind : Runtime.Method_Cache;

   function Get_Reference_Frame (Self : Godot.XRServer.XRServer) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Reference_Frame_Bind, "XRServer", "get_reference_frame", 3229777777,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Reference_Frame;

   Clear_Reference_Frame_Bind : Runtime.Method_Cache;

   procedure Clear_Reference_Frame (Self : Godot.XRServer.XRServer) is
   begin
      Runtime.Call (Clear_Reference_Frame_Bind, "XRServer", "clear_reference_frame", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Reference_Frame;

   Center_On_Hmd_Bind : Runtime.Method_Cache;

   procedure Center_On_Hmd
     (Self          : Godot.XRServer.XRServer;
      Rotation_Mode : Godot.XRServer.RotationMode;
      Keep_Height   : Boolean) is
      Rotation_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.XRServer.RotationMode'Enum_Rep (Rotation_Mode);
      Keep_Height_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep_Height);
   begin
      Runtime.Call (Center_On_Hmd_Bind, "XRServer", "center_on_hmd", 1450904707,
         Runtime.Not_Null (Godot.Handle (Self)), [Rotation_Mode_Argument'Address, Keep_Height_Argument'Address],
         System.Null_Address);
   end Center_On_Hmd;

   Get_Hmd_Transform_Bind : Runtime.Method_Cache;

   function Get_Hmd_Transform (Self : Godot.XRServer.XRServer) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Hmd_Transform_Bind, "XRServer", "get_hmd_transform", 4183770049,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Hmd_Transform;

   Set_Camera_Locked_To_Origin_Bind : Runtime.Method_Cache;

   procedure Set_Camera_Locked_To_Origin (Self : Godot.XRServer.XRServer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Camera_Locked_To_Origin_Bind, "XRServer", "set_camera_locked_to_origin", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Camera_Locked_To_Origin;

   Is_Camera_Locked_To_Origin_Bind : Runtime.Method_Cache;

   function Is_Camera_Locked_To_Origin (Self : Godot.XRServer.XRServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Camera_Locked_To_Origin_Bind, "XRServer", "is_camera_locked_to_origin", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Camera_Locked_To_Origin;

   Add_Interface_Bind : Runtime.Method_Cache;

   procedure Add_Interface (Self : Godot.XRServer.XRServer; Interface_Value : Godot.XRInterface.XRInterface'Class) is
      Interface_Value_Argument : aliased constant System.Address := Godot.Handle (Interface_Value);
   begin
      Runtime.Call (Add_Interface_Bind, "XRServer", "add_interface", 1898711491,
         Runtime.Not_Null (Godot.Handle (Self)), [Interface_Value_Argument'Address], System.Null_Address);
   end Add_Interface;

   Get_Interface_Count_Bind : Runtime.Method_Cache;

   function Get_Interface_Count (Self : Godot.XRServer.XRServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Interface_Count_Bind, "XRServer", "get_interface_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Interface_Count;

   Remove_Interface_Bind : Runtime.Method_Cache;

   procedure Remove_Interface (Self : Godot.XRServer.XRServer; Interface_Value : Godot.XRInterface.XRInterface'Class) is
      Interface_Value_Argument : aliased constant System.Address := Godot.Handle (Interface_Value);
   begin
      Runtime.Call (Remove_Interface_Bind, "XRServer", "remove_interface", 1898711491,
         Runtime.Not_Null (Godot.Handle (Self)), [Interface_Value_Argument'Address], System.Null_Address);
   end Remove_Interface;

   Get_Interface_Bind : Runtime.Method_Cache;

   function Get_Interface (Self : Godot.XRServer.XRServer; Idx : Integer) return Godot.XRInterface.XRInterface'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Interface_Bind, "XRServer", "get_interface", 4237347919,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Godot.XRInterface.XRInterface'Class (Runtime.Wrap (Result, Godot.XRInterface.XRInterface'Tag,
         Owned => True));
   end Get_Interface;

   Get_Interfaces_Bind : Runtime.Method_Cache;

   function Get_Interfaces (Self : Godot.XRServer.XRServer) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Interfaces_Bind, "XRServer", "get_interfaces", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Interfaces;

   Find_Interface_Bind : Runtime.Method_Cache;

   function Find_Interface
     (Self : Godot.XRServer.XRServer;
      Name : Godot.GString) return Godot.XRInterface.XRInterface'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Find_Interface_Bind, "XRServer", "find_interface", 1395192955,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Godot.XRInterface.XRInterface'Class (Runtime.Wrap (Result, Godot.XRInterface.XRInterface'Tag,
         Owned => True));
   end Find_Interface;

   Add_Tracker_Bind : Runtime.Method_Cache;

   procedure Add_Tracker (Self : Godot.XRServer.XRServer; Tracker : Godot.XRTracker.XRTracker'Class) is
      Tracker_Argument : aliased constant System.Address := Godot.Handle (Tracker);
   begin
      Runtime.Call (Add_Tracker_Bind, "XRServer", "add_tracker", 684804553, Runtime.Not_Null (Godot.Handle (Self)),
         [Tracker_Argument'Address], System.Null_Address);
   end Add_Tracker;

   Remove_Tracker_Bind : Runtime.Method_Cache;

   procedure Remove_Tracker (Self : Godot.XRServer.XRServer; Tracker : Godot.XRTracker.XRTracker'Class) is
      Tracker_Argument : aliased constant System.Address := Godot.Handle (Tracker);
   begin
      Runtime.Call (Remove_Tracker_Bind, "XRServer", "remove_tracker", 684804553,
         Runtime.Not_Null (Godot.Handle (Self)), [Tracker_Argument'Address], System.Null_Address);
   end Remove_Tracker;

   Get_Trackers_Bind : Runtime.Method_Cache;

   function Get_Trackers (Self : Godot.XRServer.XRServer; Tracker_Types : Integer) return Godot.Dictionary is
      Tracker_Types_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tracker_Types);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Trackers_Bind, "XRServer", "get_trackers", 3554694381, Runtime.Not_Null (Godot.Handle (Self)),
         [Tracker_Types_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Trackers;

   Get_Tracker_Bind : Runtime.Method_Cache;

   function Get_Tracker
     (Self         : Godot.XRServer.XRServer;
      Tracker_Name : Godot.StringName) return Godot.XRTracker.XRTracker'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Tracker_Bind, "XRServer", "get_tracker", 147382240, Runtime.Not_Null (Godot.Handle (Self)),
         [Tracker_Name.Value.Native'Address], Result'Address);
      return Godot.XRTracker.XRTracker'Class (Runtime.Wrap (Result, Godot.XRTracker.XRTracker'Tag, Owned => True));
   end Get_Tracker;

   Get_Camera_Projections_Bind : Runtime.Method_Cache;

   function Get_Camera_Projections
     (Self         : Godot.XRServer.XRServer;
      Tracker_Name : Godot.StringName;
      Aspect       : Long_Float;
      Near         : Long_Float;
      Far          : Long_Float) return Godot.GArray is
      Aspect_Argument : aliased constant Long_Float := Aspect;
      Near_Argument : aliased constant Long_Float := Near;
      Far_Argument : aliased constant Long_Float := Far;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Camera_Projections_Bind, "XRServer", "get_camera_projections", 2969235509,
         Runtime.Not_Null (Godot.Handle (Self)), [Tracker_Name.Value.Native'Address, Aspect_Argument'Address,
         Near_Argument'Address, Far_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Camera_Projections;

   Get_Camera_Offsets_Bind : Runtime.Method_Cache;

   function Get_Camera_Offsets (Self : Godot.XRServer.XRServer; Tracker_Name : Godot.StringName) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Camera_Offsets_Bind, "XRServer", "get_camera_offsets", 689397652,
         Runtime.Not_Null (Godot.Handle (Self)), [Tracker_Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Camera_Offsets;

   Get_Primary_Interface_Bind : Runtime.Method_Cache;

   function Get_Primary_Interface (Self : Godot.XRServer.XRServer) return Godot.XRInterface.XRInterface'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Primary_Interface_Bind, "XRServer", "get_primary_interface", 2143545064,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.XRInterface.XRInterface'Class (Runtime.Wrap (Result, Godot.XRInterface.XRInterface'Tag,
         Owned => True));
   end Get_Primary_Interface;

   Set_Primary_Interface_Bind : Runtime.Method_Cache;

   procedure Set_Primary_Interface
     (Self            : Godot.XRServer.XRServer;
      Interface_Value : Godot.XRInterface.XRInterface'Class) is
      Interface_Value_Argument : aliased constant System.Address := Godot.Handle (Interface_Value);
   begin
      Runtime.Call (Set_Primary_Interface_Bind, "XRServer", "set_primary_interface", 1898711491,
         Runtime.Not_Null (Godot.Handle (Self)), [Interface_Value_Argument'Address], System.Null_Address);
   end Set_Primary_Interface;

   function Get_World_Scale return Long_Float is
   begin
      return Get_World_Scale (Singleton);
   end Get_World_Scale;

   procedure Set_World_Scale (Scale : Long_Float) is
   begin
      Set_World_Scale (Singleton, Scale => Scale);
   end Set_World_Scale;

   function Get_World_Origin return Godot.Transform3D is
   begin
      return Get_World_Origin (Singleton);
   end Get_World_Origin;

   procedure Set_World_Origin (World_Origin : Godot.Transform3D) is
   begin
      Set_World_Origin (Singleton, World_Origin => World_Origin);
   end Set_World_Origin;

   function Get_Reference_Frame return Godot.Transform3D is
   begin
      return Get_Reference_Frame (Singleton);
   end Get_Reference_Frame;

   procedure Clear_Reference_Frame is
   begin
      Clear_Reference_Frame (Singleton);
   end Clear_Reference_Frame;

   procedure Center_On_Hmd (Rotation_Mode : Godot.XRServer.RotationMode; Keep_Height : Boolean) is
   begin
      Center_On_Hmd (Singleton, Rotation_Mode => Rotation_Mode, Keep_Height => Keep_Height);
   end Center_On_Hmd;

   function Get_Hmd_Transform return Godot.Transform3D is
   begin
      return Get_Hmd_Transform (Singleton);
   end Get_Hmd_Transform;

   procedure Set_Camera_Locked_To_Origin (Enabled : Boolean) is
   begin
      Set_Camera_Locked_To_Origin (Singleton, Enabled => Enabled);
   end Set_Camera_Locked_To_Origin;

   function Is_Camera_Locked_To_Origin return Boolean is
   begin
      return Is_Camera_Locked_To_Origin (Singleton);
   end Is_Camera_Locked_To_Origin;

   procedure Add_Interface (Interface_Value : Godot.XRInterface.XRInterface'Class) is
   begin
      Add_Interface (Singleton, Interface_Value => Interface_Value);
   end Add_Interface;

   function Get_Interface_Count return Integer is
   begin
      return Get_Interface_Count (Singleton);
   end Get_Interface_Count;

   procedure Remove_Interface (Interface_Value : Godot.XRInterface.XRInterface'Class) is
   begin
      Remove_Interface (Singleton, Interface_Value => Interface_Value);
   end Remove_Interface;

   function Get_Interface (Idx : Integer) return Godot.XRInterface.XRInterface'Class is
   begin
      return Get_Interface (Singleton, Idx => Idx);
   end Get_Interface;

   function Get_Interfaces return Godot.GArray is
   begin
      return Get_Interfaces (Singleton);
   end Get_Interfaces;

   function Find_Interface (Name : Godot.GString) return Godot.XRInterface.XRInterface'Class is
   begin
      return Find_Interface (Singleton, Name => Name);
   end Find_Interface;

   procedure Add_Tracker (Tracker : Godot.XRTracker.XRTracker'Class) is
   begin
      Add_Tracker (Singleton, Tracker => Tracker);
   end Add_Tracker;

   procedure Remove_Tracker (Tracker : Godot.XRTracker.XRTracker'Class) is
   begin
      Remove_Tracker (Singleton, Tracker => Tracker);
   end Remove_Tracker;

   function Get_Trackers (Tracker_Types : Integer) return Godot.Dictionary is
   begin
      return Get_Trackers (Singleton, Tracker_Types => Tracker_Types);
   end Get_Trackers;

   function Get_Tracker (Tracker_Name : Godot.StringName) return Godot.XRTracker.XRTracker'Class is
   begin
      return Get_Tracker (Singleton, Tracker_Name => Tracker_Name);
   end Get_Tracker;

   function Get_Camera_Projections
     (Tracker_Name : Godot.StringName;
      Aspect       : Long_Float;
      Near         : Long_Float;
      Far          : Long_Float) return Godot.GArray is
   begin
      return Get_Camera_Projections (Singleton, Tracker_Name => Tracker_Name, Aspect => Aspect, Near => Near,
        Far => Far);
   end Get_Camera_Projections;

   function Get_Camera_Offsets (Tracker_Name : Godot.StringName) return Godot.GArray is
   begin
      return Get_Camera_Offsets (Singleton, Tracker_Name => Tracker_Name);
   end Get_Camera_Offsets;

   function Get_Primary_Interface return Godot.XRInterface.XRInterface'Class is
   begin
      return Get_Primary_Interface (Singleton);
   end Get_Primary_Interface;

   procedure Set_Primary_Interface (Interface_Value : Godot.XRInterface.XRInterface'Class) is
   begin
      Set_Primary_Interface (Singleton, Interface_Value => Interface_Value);
   end Set_Primary_Interface;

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
         Class := Registry.New_Class (Name, "XRServer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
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

      package body Typed_Property is

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
         begin
            Add_Property
              (Property, Kind, Get_Thunk'Unrestricted_Access, Set_Thunk'Unrestricted_Access, Hint, Hint_String,
               Usage);
         end Add;

      end Typed_Property;

      package body Function_0 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Call (Self));
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS, Result => Result_Kind);
         end Add;

      end Function_0;

      package body Function_1 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)], Result => Result_Kind);
         end Add;

      end Function_1;

      package body Function_2 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)],
              Result => Result_Kind);
         end Add;

      end Function_2;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add;

      end Procedure_0;

      package body Procedure_1 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)]);
         end Add;

      end Procedure_1;

      package body Procedure_2 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)]);
         end Add;

      end Procedure_2;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("XRServer", Godot.XRServer.XRServer'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.XRServer;
