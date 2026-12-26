--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;

package body Godot.Performance is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Performance.Performance do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return Performance is
   begin
      return Performance (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "Performance"), Performance'Tag,
        Owned => False));
   end Singleton;

   function Create return Performance'Class is
   begin
      return Performance'Class (Runtime.Construct_Object ("Performance", Performance'Tag));
   end Create;

   Get_Monitor_Bind : Runtime.Method_Cache;

   function Get_Monitor
     (Self          : Godot.Performance.Performance;
      Monitor_Value : Godot.Performance.Monitor) return Long_Float is
      Monitor_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Performance.Monitor'Enum_Rep (Monitor_Value);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Monitor_Bind, "Performance", "get_monitor", 1943275655,
         Runtime.Not_Null (Godot.Handle (Self)), [Monitor_Value_Argument'Address], Result'Address);
      return Result;
   end Get_Monitor;

   Add_Custom_Monitor_Bind : Runtime.Method_Cache;

   procedure Add_Custom_Monitor
     (Self           : Godot.Performance.Performance;
      Id             : Godot.StringName;
      Callable_Value : Godot.Callable;
      Arguments      : Godot.GArray := Godot.Empty;
      Type_Value     : Godot.Performance.MonitorType := Godot.Performance.MONITOR_TYPE_QUANTITY) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Performance.MonitorType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Add_Custom_Monitor_Bind, "Performance", "add_custom_monitor", 3655788610,
         Runtime.Not_Null (Godot.Handle (Self)), [Id.Value.Native'Address, Callable_Value.Value.Native'Address,
         Arguments.Value.Native'Address, Type_Value_Argument'Address], System.Null_Address);
   end Add_Custom_Monitor;

   Remove_Custom_Monitor_Bind : Runtime.Method_Cache;

   procedure Remove_Custom_Monitor (Self : Godot.Performance.Performance; Id : Godot.StringName) is
   begin
      Runtime.Call (Remove_Custom_Monitor_Bind, "Performance", "remove_custom_monitor", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Id.Value.Native'Address], System.Null_Address);
   end Remove_Custom_Monitor;

   Has_Custom_Monitor_Bind : Runtime.Method_Cache;

   function Has_Custom_Monitor (Self : Godot.Performance.Performance; Id : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Custom_Monitor_Bind, "Performance", "has_custom_monitor", 2041966384,
         Runtime.Not_Null (Godot.Handle (Self)), [Id.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Custom_Monitor;

   Get_Custom_Monitor_Bind : Runtime.Method_Cache;

   function Get_Custom_Monitor (Self : Godot.Performance.Performance; Id : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Custom_Monitor_Bind, "Performance", "get_custom_monitor", 2138907829,
         Runtime.Not_Null (Godot.Handle (Self)), [Id.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Custom_Monitor;

   Get_Monitor_Modification_Time_Bind : Runtime.Method_Cache;

   function Get_Monitor_Modification_Time (Self : Godot.Performance.Performance) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Monitor_Modification_Time_Bind, "Performance", "get_monitor_modification_time", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Monitor_Modification_Time;

   Get_Custom_Monitor_Names_Bind : Runtime.Method_Cache;

   function Get_Custom_Monitor_Names (Self : Godot.Performance.Performance) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Custom_Monitor_Names_Bind, "Performance", "get_custom_monitor_names", 2915620761,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Custom_Monitor_Names;

   Get_Custom_Monitor_Types_Bind : Runtime.Method_Cache;

   function Get_Custom_Monitor_Types (Self : Godot.Performance.Performance) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Custom_Monitor_Types_Bind, "Performance", "get_custom_monitor_types", 969006518,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Custom_Monitor_Types;

   function Get_Monitor (Monitor_Value : Godot.Performance.Monitor) return Long_Float is
   begin
      return Get_Monitor (Singleton, Monitor_Value => Monitor_Value);
   end Get_Monitor;

   procedure Add_Custom_Monitor
     (Id             : Godot.StringName;
      Callable_Value : Godot.Callable;
      Arguments      : Godot.GArray := Godot.Empty;
      Type_Value     : Godot.Performance.MonitorType := Godot.Performance.MONITOR_TYPE_QUANTITY) is
   begin
      Add_Custom_Monitor (Singleton, Id => Id, Callable_Value => Callable_Value, Arguments => Arguments,
        Type_Value => Type_Value);
   end Add_Custom_Monitor;

   procedure Remove_Custom_Monitor (Id : Godot.StringName) is
   begin
      Remove_Custom_Monitor (Singleton, Id => Id);
   end Remove_Custom_Monitor;

   function Has_Custom_Monitor (Id : Godot.StringName) return Boolean is
   begin
      return Has_Custom_Monitor (Singleton, Id => Id);
   end Has_Custom_Monitor;

   function Get_Custom_Monitor (Id : Godot.StringName) return Godot.Variant is
   begin
      return Get_Custom_Monitor (Singleton, Id => Id);
   end Get_Custom_Monitor;

   function Get_Monitor_Modification_Time return Interfaces.Unsigned_64 is
   begin
      return Get_Monitor_Modification_Time (Singleton);
   end Get_Monitor_Modification_Time;

   function Get_Custom_Monitor_Names return Godot.GArray is
   begin
      return Get_Custom_Monitor_Names (Singleton);
   end Get_Custom_Monitor_Names;

   function Get_Custom_Monitor_Types return Godot.PackedInt32Array is
   begin
      return Get_Custom_Monitor_Types (Singleton);
   end Get_Custom_Monitor_Types;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Performance", Godot.Performance.Performance'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Performance;
