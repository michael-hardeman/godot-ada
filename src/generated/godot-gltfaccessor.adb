--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.GLTFAccessor is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFAccessor.GLTFAccessor do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFAccessor'Class is
   begin
      return GLTFAccessor'Class (Runtime.Construct_Object ("GLTFAccessor", GLTFAccessor'Tag));
   end Create;

   From_Dictionary_Bind : Runtime.Method_Cache;

   function From_Dictionary (Dictionary_Value : Godot.Dictionary) return Godot.GLTFAccessor.GLTFAccessor'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Dictionary_Bind, "GLTFAccessor", "from_dictionary", 3495091019, System.Null_Address,
         [Dictionary_Value.Value.Native'Address], Result'Address);
      return Godot.GLTFAccessor.GLTFAccessor'Class (Runtime.Wrap (Result, Godot.GLTFAccessor.GLTFAccessor'Tag,
         Owned => True));
   end From_Dictionary;

   To_Dictionary_Bind : Runtime.Method_Cache;

   function To_Dictionary (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (To_Dictionary_Bind, "GLTFAccessor", "to_dictionary", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Dictionary;

   Get_Buffer_View_Bind : Runtime.Method_Cache;

   function Get_Buffer_View (Self : Godot.GLTFAccessor.GLTFAccessor) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Buffer_View_Bind, "GLTFAccessor", "get_buffer_view", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Buffer_View;

   Set_Buffer_View_Bind : Runtime.Method_Cache;

   procedure Set_Buffer_View (Self : Godot.GLTFAccessor.GLTFAccessor; Buffer_View : Integer) is
      Buffer_View_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Buffer_View);
   begin
      Runtime.Call (Set_Buffer_View_Bind, "GLTFAccessor", "set_buffer_view", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_View_Argument'Address], System.Null_Address);
   end Set_Buffer_View;

   Get_Byte_Offset_Bind : Runtime.Method_Cache;

   function Get_Byte_Offset (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Byte_Offset_Bind, "GLTFAccessor", "get_byte_offset", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Byte_Offset;

   Set_Byte_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Byte_Offset (Self : Godot.GLTFAccessor.GLTFAccessor; Byte_Offset : Long_Long_Integer) is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
   begin
      Runtime.Call (Set_Byte_Offset_Bind, "GLTFAccessor", "set_byte_offset", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Byte_Offset_Argument'Address], System.Null_Address);
   end Set_Byte_Offset;

   Get_Component_Type_Bind : Runtime.Method_Cache;

   function Get_Component_Type (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.GLTFAccessor.GLTFComponentType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Component_Type_Bind, "GLTFAccessor", "get_component_type", 852227802,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GLTFAccessor.GLTFComponentType'Enum_Val (Result);
   end Get_Component_Type;

   Set_Component_Type_Bind : Runtime.Method_Cache;

   procedure Set_Component_Type
     (Self           : Godot.GLTFAccessor.GLTFAccessor;
      Component_Type : Godot.GLTFAccessor.GLTFComponentType) is
      Component_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GLTFAccessor.GLTFComponentType'Enum_Rep (Component_Type);
   begin
      Runtime.Call (Set_Component_Type_Bind, "GLTFAccessor", "set_component_type", 1780020221,
         Runtime.Not_Null (Godot.Handle (Self)), [Component_Type_Argument'Address], System.Null_Address);
   end Set_Component_Type;

   Get_Normalized_Bind : Runtime.Method_Cache;

   function Get_Normalized (Self : Godot.GLTFAccessor.GLTFAccessor) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Normalized_Bind, "GLTFAccessor", "get_normalized", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Normalized;

   Set_Normalized_Bind : Runtime.Method_Cache;

   procedure Set_Normalized (Self : Godot.GLTFAccessor.GLTFAccessor; Normalized : Boolean) is
      Normalized_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Normalized);
   begin
      Runtime.Call (Set_Normalized_Bind, "GLTFAccessor", "set_normalized", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Normalized_Argument'Address], System.Null_Address);
   end Set_Normalized;

   Get_Count_Bind : Runtime.Method_Cache;

   function Get_Count (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Count_Bind, "GLTFAccessor", "get_count", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Count;

   Set_Count_Bind : Runtime.Method_Cache;

   procedure Set_Count (Self : Godot.GLTFAccessor.GLTFAccessor; Count : Long_Long_Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Count_Bind, "GLTFAccessor", "set_count", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Count_Argument'Address], System.Null_Address);
   end Set_Count;

   Get_Accessor_Type_Bind : Runtime.Method_Cache;

   function Get_Accessor_Type (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.GLTFAccessor.GLTFAccessorType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Accessor_Type_Bind, "GLTFAccessor", "get_accessor_type", 1998183368,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GLTFAccessor.GLTFAccessorType'Enum_Val (Result);
   end Get_Accessor_Type;

   Set_Accessor_Type_Bind : Runtime.Method_Cache;

   procedure Set_Accessor_Type
     (Self          : Godot.GLTFAccessor.GLTFAccessor;
      Accessor_Type : Godot.GLTFAccessor.GLTFAccessorType) is
      Accessor_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GLTFAccessor.GLTFAccessorType'Enum_Rep (Accessor_Type);
   begin
      Runtime.Call (Set_Accessor_Type_Bind, "GLTFAccessor", "set_accessor_type", 2347728198,
         Runtime.Not_Null (Godot.Handle (Self)), [Accessor_Type_Argument'Address], System.Null_Address);
   end Set_Accessor_Type;

   Get_Type_Bind : Runtime.Method_Cache;

   function Get_Type (Self : Godot.GLTFAccessor.GLTFAccessor) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Type_Bind, "GLTFAccessor", "get_type", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Type;

   Set_Type_Bind : Runtime.Method_Cache;

   procedure Set_Type (Self : Godot.GLTFAccessor.GLTFAccessor; Type_Value : Integer) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Type_Value);
   begin
      Runtime.Call (Set_Type_Bind, "GLTFAccessor", "set_type", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Type_Value_Argument'Address], System.Null_Address);
   end Set_Type;

   Get_Min_Bind : Runtime.Method_Cache;

   function Get_Min (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.PackedFloat64Array is
      Result : aliased Godot.PackedFloat64Array;
   begin
      Runtime.Call (Get_Min_Bind, "GLTFAccessor", "get_min", 547233126, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Min;

   Set_Min_Bind : Runtime.Method_Cache;

   procedure Set_Min (Self : Godot.GLTFAccessor.GLTFAccessor; Min : Godot.PackedFloat64Array) is
   begin
      Runtime.Call (Set_Min_Bind, "GLTFAccessor", "set_min", 2576592201, Runtime.Not_Null (Godot.Handle (Self)),
         [Min.Value.Native'Address], System.Null_Address);
   end Set_Min;

   Get_Max_Bind : Runtime.Method_Cache;

   function Get_Max (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.PackedFloat64Array is
      Result : aliased Godot.PackedFloat64Array;
   begin
      Runtime.Call (Get_Max_Bind, "GLTFAccessor", "get_max", 547233126, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Max;

   Set_Max_Bind : Runtime.Method_Cache;

   procedure Set_Max (Self : Godot.GLTFAccessor.GLTFAccessor; Max : Godot.PackedFloat64Array) is
   begin
      Runtime.Call (Set_Max_Bind, "GLTFAccessor", "set_max", 2576592201, Runtime.Not_Null (Godot.Handle (Self)),
         [Max.Value.Native'Address], System.Null_Address);
   end Set_Max;

   Get_Sparse_Count_Bind : Runtime.Method_Cache;

   function Get_Sparse_Count (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sparse_Count_Bind, "GLTFAccessor", "get_sparse_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Sparse_Count;

   Set_Sparse_Count_Bind : Runtime.Method_Cache;

   procedure Set_Sparse_Count (Self : Godot.GLTFAccessor.GLTFAccessor; Sparse_Count : Long_Long_Integer) is
      Sparse_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Sparse_Count);
   begin
      Runtime.Call (Set_Sparse_Count_Bind, "GLTFAccessor", "set_sparse_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Sparse_Count_Argument'Address], System.Null_Address);
   end Set_Sparse_Count;

   Get_Sparse_Indices_Buffer_View_Bind : Runtime.Method_Cache;

   function Get_Sparse_Indices_Buffer_View (Self : Godot.GLTFAccessor.GLTFAccessor) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sparse_Indices_Buffer_View_Bind, "GLTFAccessor", "get_sparse_indices_buffer_view", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Sparse_Indices_Buffer_View;

   Set_Sparse_Indices_Buffer_View_Bind : Runtime.Method_Cache;

   procedure Set_Sparse_Indices_Buffer_View
     (Self                       : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Indices_Buffer_View : Integer) is
      Sparse_Indices_Buffer_View_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Sparse_Indices_Buffer_View);
   begin
      Runtime.Call (Set_Sparse_Indices_Buffer_View_Bind, "GLTFAccessor", "set_sparse_indices_buffer_view", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Sparse_Indices_Buffer_View_Argument'Address], System.Null_Address);
   end Set_Sparse_Indices_Buffer_View;

   Get_Sparse_Indices_Byte_Offset_Bind : Runtime.Method_Cache;

   function Get_Sparse_Indices_Byte_Offset (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sparse_Indices_Byte_Offset_Bind, "GLTFAccessor", "get_sparse_indices_byte_offset", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Sparse_Indices_Byte_Offset;

   Set_Sparse_Indices_Byte_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Sparse_Indices_Byte_Offset
     (Self                       : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Indices_Byte_Offset : Long_Long_Integer) is
      Sparse_Indices_Byte_Offset_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Sparse_Indices_Byte_Offset);
   begin
      Runtime.Call (Set_Sparse_Indices_Byte_Offset_Bind, "GLTFAccessor", "set_sparse_indices_byte_offset", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Sparse_Indices_Byte_Offset_Argument'Address], System.Null_Address);
   end Set_Sparse_Indices_Byte_Offset;

   Get_Sparse_Indices_Component_Type_Bind : Runtime.Method_Cache;

   function Get_Sparse_Indices_Component_Type
     (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.GLTFAccessor.GLTFComponentType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sparse_Indices_Component_Type_Bind, "GLTFAccessor", "get_sparse_indices_component_type",
         852227802, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GLTFAccessor.GLTFComponentType'Enum_Val (Result);
   end Get_Sparse_Indices_Component_Type;

   Set_Sparse_Indices_Component_Type_Bind : Runtime.Method_Cache;

   procedure Set_Sparse_Indices_Component_Type
     (Self                          : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Indices_Component_Type : Godot.GLTFAccessor.GLTFComponentType) is
      Sparse_Indices_Component_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GLTFAccessor.GLTFComponentType'Enum_Rep (Sparse_Indices_Component_Type);
   begin
      Runtime.Call (Set_Sparse_Indices_Component_Type_Bind, "GLTFAccessor", "set_sparse_indices_component_type",
         1780020221, Runtime.Not_Null (Godot.Handle (Self)), [Sparse_Indices_Component_Type_Argument'Address],
         System.Null_Address);
   end Set_Sparse_Indices_Component_Type;

   Get_Sparse_Values_Buffer_View_Bind : Runtime.Method_Cache;

   function Get_Sparse_Values_Buffer_View (Self : Godot.GLTFAccessor.GLTFAccessor) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sparse_Values_Buffer_View_Bind, "GLTFAccessor", "get_sparse_values_buffer_view", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Sparse_Values_Buffer_View;

   Set_Sparse_Values_Buffer_View_Bind : Runtime.Method_Cache;

   procedure Set_Sparse_Values_Buffer_View
     (Self                      : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Values_Buffer_View : Integer) is
      Sparse_Values_Buffer_View_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Sparse_Values_Buffer_View);
   begin
      Runtime.Call (Set_Sparse_Values_Buffer_View_Bind, "GLTFAccessor", "set_sparse_values_buffer_view", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Sparse_Values_Buffer_View_Argument'Address], System.Null_Address);
   end Set_Sparse_Values_Buffer_View;

   Get_Sparse_Values_Byte_Offset_Bind : Runtime.Method_Cache;

   function Get_Sparse_Values_Byte_Offset (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sparse_Values_Byte_Offset_Bind, "GLTFAccessor", "get_sparse_values_byte_offset", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Sparse_Values_Byte_Offset;

   Set_Sparse_Values_Byte_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Sparse_Values_Byte_Offset
     (Self                      : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Values_Byte_Offset : Long_Long_Integer) is
      Sparse_Values_Byte_Offset_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Sparse_Values_Byte_Offset);
   begin
      Runtime.Call (Set_Sparse_Values_Byte_Offset_Bind, "GLTFAccessor", "set_sparse_values_byte_offset", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Sparse_Values_Byte_Offset_Argument'Address], System.Null_Address);
   end Set_Sparse_Values_Byte_Offset;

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
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "GLTFAccessor", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("GLTFAccessor", Godot.GLTFAccessor.GLTFAccessor'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.GLTFAccessor;
