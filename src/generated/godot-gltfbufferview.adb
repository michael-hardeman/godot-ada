--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.GLTFState;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.GLTFBufferView is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFBufferView.GLTFBufferView do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFBufferView'Class is
   begin
      return GLTFBufferView'Class (Runtime.Construct_Object ("GLTFBufferView", GLTFBufferView'Tag));
   end Create;

   Load_Buffer_View_Data_Bind : Runtime.Method_Cache;

   function Load_Buffer_View_Data
     (Self  : Godot.GLTFBufferView.GLTFBufferView;
      State : Godot.GLTFState.GLTFState'Class) return Godot.PackedByteArray is
      State_Argument : aliased constant System.Address := Godot.Handle (State);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Load_Buffer_View_Data_Bind, "GLTFBufferView", "load_buffer_view_data", 3945446907,
         Runtime.Not_Null (Godot.Handle (Self)), [State_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Load_Buffer_View_Data;

   From_Dictionary_Bind : Runtime.Method_Cache;

   function From_Dictionary (Dictionary_Value : Godot.Dictionary) return Godot.GLTFBufferView.GLTFBufferView'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Dictionary_Bind, "GLTFBufferView", "from_dictionary", 2594413512, System.Null_Address,
         [Dictionary_Value.Value.Native'Address], Result'Address);
      return Godot.GLTFBufferView.GLTFBufferView'Class (Runtime.Wrap (Result, Godot.GLTFBufferView.GLTFBufferView'Tag,
         Owned => True));
   end From_Dictionary;

   To_Dictionary_Bind : Runtime.Method_Cache;

   function To_Dictionary (Self : Godot.GLTFBufferView.GLTFBufferView) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (To_Dictionary_Bind, "GLTFBufferView", "to_dictionary", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Dictionary;

   Get_Buffer_Bind : Runtime.Method_Cache;

   function Get_Buffer (Self : Godot.GLTFBufferView.GLTFBufferView) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Buffer_Bind, "GLTFBufferView", "get_buffer", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Buffer;

   Set_Buffer_Bind : Runtime.Method_Cache;

   procedure Set_Buffer (Self : Godot.GLTFBufferView.GLTFBufferView; Buffer : Integer) is
      Buffer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Buffer);
   begin
      Runtime.Call (Set_Buffer_Bind, "GLTFBufferView", "set_buffer", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_Argument'Address], System.Null_Address);
   end Set_Buffer;

   Get_Byte_Offset_Bind : Runtime.Method_Cache;

   function Get_Byte_Offset (Self : Godot.GLTFBufferView.GLTFBufferView) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Byte_Offset_Bind, "GLTFBufferView", "get_byte_offset", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Byte_Offset;

   Set_Byte_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Byte_Offset (Self : Godot.GLTFBufferView.GLTFBufferView; Byte_Offset : Long_Long_Integer) is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
   begin
      Runtime.Call (Set_Byte_Offset_Bind, "GLTFBufferView", "set_byte_offset", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Byte_Offset_Argument'Address], System.Null_Address);
   end Set_Byte_Offset;

   Get_Byte_Length_Bind : Runtime.Method_Cache;

   function Get_Byte_Length (Self : Godot.GLTFBufferView.GLTFBufferView) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Byte_Length_Bind, "GLTFBufferView", "get_byte_length", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Byte_Length;

   Set_Byte_Length_Bind : Runtime.Method_Cache;

   procedure Set_Byte_Length (Self : Godot.GLTFBufferView.GLTFBufferView; Byte_Length : Long_Long_Integer) is
      Byte_Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Length);
   begin
      Runtime.Call (Set_Byte_Length_Bind, "GLTFBufferView", "set_byte_length", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Byte_Length_Argument'Address], System.Null_Address);
   end Set_Byte_Length;

   Get_Byte_Stride_Bind : Runtime.Method_Cache;

   function Get_Byte_Stride (Self : Godot.GLTFBufferView.GLTFBufferView) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Byte_Stride_Bind, "GLTFBufferView", "get_byte_stride", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Byte_Stride;

   Set_Byte_Stride_Bind : Runtime.Method_Cache;

   procedure Set_Byte_Stride (Self : Godot.GLTFBufferView.GLTFBufferView; Byte_Stride : Long_Long_Integer) is
      Byte_Stride_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Stride);
   begin
      Runtime.Call (Set_Byte_Stride_Bind, "GLTFBufferView", "set_byte_stride", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Byte_Stride_Argument'Address], System.Null_Address);
   end Set_Byte_Stride;

   Get_Indices_Bind : Runtime.Method_Cache;

   function Get_Indices (Self : Godot.GLTFBufferView.GLTFBufferView) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Indices_Bind, "GLTFBufferView", "get_indices", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Indices;

   Set_Indices_Bind : Runtime.Method_Cache;

   procedure Set_Indices (Self : Godot.GLTFBufferView.GLTFBufferView; Indices : Boolean) is
      Indices_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Indices);
   begin
      Runtime.Call (Set_Indices_Bind, "GLTFBufferView", "set_indices", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Indices_Argument'Address], System.Null_Address);
   end Set_Indices;

   Get_Vertex_Attributes_Bind : Runtime.Method_Cache;

   function Get_Vertex_Attributes (Self : Godot.GLTFBufferView.GLTFBufferView) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Vertex_Attributes_Bind, "GLTFBufferView", "get_vertex_attributes", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Vertex_Attributes;

   Set_Vertex_Attributes_Bind : Runtime.Method_Cache;

   procedure Set_Vertex_Attributes (Self : Godot.GLTFBufferView.GLTFBufferView; Is_Attributes : Boolean) is
      Is_Attributes_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Attributes);
   begin
      Runtime.Call (Set_Vertex_Attributes_Bind, "GLTFBufferView", "set_vertex_attributes", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Is_Attributes_Argument'Address], System.Null_Address);
   end Set_Vertex_Attributes;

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
         Class := Registry.New_Class (Name, "GLTFBufferView", New_Instance'Unrestricted_Access,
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
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True, Result => Result);
      end Add_Method;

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

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GLTFBufferView", Godot.GLTFBufferView.GLTFBufferView'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.GLTFBufferView;
