--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Expression;
with Godot.GLTFAccessor;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.GLTFObjectModelProperty is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFObjectModelProperty'Class is
   begin
      return GLTFObjectModelProperty'Class (Runtime.Construct_Object ("GLTFObjectModelProperty",
        GLTFObjectModelProperty'Tag));
   end Create;

   Append_Node_Path_Bind : Runtime.Method_Cache;

   procedure Append_Node_Path
     (Self      : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Node_Path : Godot.NodePath) is
   begin
      Runtime.Call (Append_Node_Path_Bind, "GLTFObjectModelProperty", "append_node_path", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Path.Value.Native'Address], System.Null_Address);
   end Append_Node_Path;

   Append_Path_To_Property_Bind : Runtime.Method_Cache;

   procedure Append_Path_To_Property
     (Self      : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Node_Path : Godot.NodePath;
      Prop_Name : Godot.StringName) is
   begin
      Runtime.Call (Append_Path_To_Property_Bind, "GLTFObjectModelProperty", "append_path_to_property", 1331931644,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Path.Value.Native'Address, Prop_Name.Value.Native'Address],
         System.Null_Address);
   end Append_Path_To_Property;

   Get_Accessor_Type_Bind : Runtime.Method_Cache;

   function Get_Accessor_Type
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.GLTFAccessor.GLTFAccessorType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Accessor_Type_Bind, "GLTFObjectModelProperty", "get_accessor_type", 1998183368,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GLTFAccessor.GLTFAccessorType'Enum_Val (Result);
   end Get_Accessor_Type;

   Get_Gltf_To_Godot_Expression_Bind : Runtime.Method_Cache;

   function Get_Gltf_To_Godot_Expression
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.Expression.Expression'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Gltf_To_Godot_Expression_Bind, "GLTFObjectModelProperty", "get_gltf_to_godot_expression",
         2240072449, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Expression.Expression'Class (Runtime.Wrap (Result, Godot.Expression.Expression'Tag, Owned => True));
   end Get_Gltf_To_Godot_Expression;

   Set_Gltf_To_Godot_Expression_Bind : Runtime.Method_Cache;

   procedure Set_Gltf_To_Godot_Expression
     (Self               : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Gltf_To_Godot_Expr : Godot.Expression.Expression'Class) is
      Gltf_To_Godot_Expr_Argument : aliased constant System.Address := Godot.Handle (Gltf_To_Godot_Expr);
   begin
      Runtime.Call (Set_Gltf_To_Godot_Expression_Bind, "GLTFObjectModelProperty", "set_gltf_to_godot_expression",
         1815845073, Runtime.Not_Null (Godot.Handle (Self)), [Gltf_To_Godot_Expr_Argument'Address],
         System.Null_Address);
   end Set_Gltf_To_Godot_Expression;

   Get_Godot_To_Gltf_Expression_Bind : Runtime.Method_Cache;

   function Get_Godot_To_Gltf_Expression
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.Expression.Expression'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Godot_To_Gltf_Expression_Bind, "GLTFObjectModelProperty", "get_godot_to_gltf_expression",
         2240072449, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Expression.Expression'Class (Runtime.Wrap (Result, Godot.Expression.Expression'Tag, Owned => True));
   end Get_Godot_To_Gltf_Expression;

   Set_Godot_To_Gltf_Expression_Bind : Runtime.Method_Cache;

   procedure Set_Godot_To_Gltf_Expression
     (Self               : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Godot_To_Gltf_Expr : Godot.Expression.Expression'Class) is
      Godot_To_Gltf_Expr_Argument : aliased constant System.Address := Godot.Handle (Godot_To_Gltf_Expr);
   begin
      Runtime.Call (Set_Godot_To_Gltf_Expression_Bind, "GLTFObjectModelProperty", "set_godot_to_gltf_expression",
         1815845073, Runtime.Not_Null (Godot.Handle (Self)), [Godot_To_Gltf_Expr_Argument'Address],
         System.Null_Address);
   end Set_Godot_To_Gltf_Expression;

   Get_Node_Paths_Bind : Runtime.Method_Cache;

   function Get_Node_Paths (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Node_Paths_Bind, "GLTFObjectModelProperty", "get_node_paths", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Node_Paths;

   Has_Node_Paths_Bind : Runtime.Method_Cache;

   function Has_Node_Paths (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Node_Paths_Bind, "GLTFObjectModelProperty", "has_node_paths", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Node_Paths;

   Set_Node_Paths_Bind : Runtime.Method_Cache;

   procedure Set_Node_Paths (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty; Node_Paths : Godot.GArray) is
   begin
      Runtime.Call (Set_Node_Paths_Bind, "GLTFObjectModelProperty", "set_node_paths", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Paths.Value.Native'Address], System.Null_Address);
   end Set_Node_Paths;

   Get_Object_Model_Type_Bind : Runtime.Method_Cache;

   function Get_Object_Model_Type
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty)
     return Godot.GLTFObjectModelProperty.GLTFObjectModelType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Object_Model_Type_Bind, "GLTFObjectModelProperty", "get_object_model_type", 1094778507,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GLTFObjectModelProperty.GLTFObjectModelType'Enum_Val (Result);
   end Get_Object_Model_Type;

   Set_Object_Model_Type_Bind : Runtime.Method_Cache;

   procedure Set_Object_Model_Type
     (Self       : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Type_Value : Godot.GLTFObjectModelProperty.GLTFObjectModelType) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GLTFObjectModelProperty.GLTFObjectModelType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Set_Object_Model_Type_Bind, "GLTFObjectModelProperty", "set_object_model_type", 4108684086,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], System.Null_Address);
   end Set_Object_Model_Type;

   Get_Json_Pointers_Bind : Runtime.Method_Cache;

   function Get_Json_Pointers (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Json_Pointers_Bind, "GLTFObjectModelProperty", "get_json_pointers", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Json_Pointers;

   Has_Json_Pointers_Bind : Runtime.Method_Cache;

   function Has_Json_Pointers (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Json_Pointers_Bind, "GLTFObjectModelProperty", "has_json_pointers", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Json_Pointers;

   Set_Json_Pointers_Bind : Runtime.Method_Cache;

   procedure Set_Json_Pointers
     (Self          : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Json_Pointers : Godot.GArray) is
   begin
      Runtime.Call (Set_Json_Pointers_Bind, "GLTFObjectModelProperty", "set_json_pointers", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Json_Pointers.Value.Native'Address], System.Null_Address);
   end Set_Json_Pointers;

   Get_Variant_Type_Bind : Runtime.Method_Cache;

   function Get_Variant_Type (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.Variant_Type is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Variant_Type_Bind, "GLTFObjectModelProperty", "get_variant_type", 3416842102,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Variant_Type'Enum_Val (Result);
   end Get_Variant_Type;

   Set_Variant_Type_Bind : Runtime.Method_Cache;

   procedure Set_Variant_Type
     (Self               : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Variant_Type_Value : Godot.Variant_Type) is
      Variant_Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Variant_Type'Enum_Rep (Variant_Type_Value);
   begin
      Runtime.Call (Set_Variant_Type_Bind, "GLTFObjectModelProperty", "set_variant_type", 2887708385,
         Runtime.Not_Null (Godot.Handle (Self)), [Variant_Type_Value_Argument'Address], System.Null_Address);
   end Set_Variant_Type;

   Set_Types_Bind : Runtime.Method_Cache;

   procedure Set_Types
     (Self               : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Variant_Type_Value : Godot.Variant_Type;
      Obj_Model_Type     : Godot.GLTFObjectModelProperty.GLTFObjectModelType) is
      Variant_Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Variant_Type'Enum_Rep (Variant_Type_Value);
      Obj_Model_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GLTFObjectModelProperty.GLTFObjectModelType'Enum_Rep (Obj_Model_Type);
   begin
      Runtime.Call (Set_Types_Bind, "GLTFObjectModelProperty", "set_types", 4150728237,
         Runtime.Not_Null (Godot.Handle (Self)), [Variant_Type_Value_Argument'Address,
         Obj_Model_Type_Argument'Address], System.Null_Address);
   end Set_Types;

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
         Class := Registry.New_Class (Name, "GLTFObjectModelProperty", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("GLTFObjectModelProperty", Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.GLTFObjectModelProperty;
