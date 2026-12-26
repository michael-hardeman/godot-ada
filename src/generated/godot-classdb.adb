--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ClassDB is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ClassDB.ClassDB do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return ClassDB is
   begin
      return ClassDB (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "ClassDB"), ClassDB'Tag, Owned => False));
   end Singleton;

   function Create return ClassDB'Class is
   begin
      return ClassDB'Class (Runtime.Construct_Object ("ClassDB", ClassDB'Tag));
   end Create;

   Get_Class_List_Bind : Runtime.Method_Cache;

   function Get_Class_List (Self : Godot.ClassDB.ClassDB) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Class_List_Bind, "ClassDB", "get_class_list", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Class_List;

   Get_Inheriters_From_Class_Bind : Runtime.Method_Cache;

   function Get_Inheriters_From_Class
     (Self  : Godot.ClassDB.ClassDB;
      Class : Godot.StringName) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Inheriters_From_Class_Bind, "ClassDB", "get_inheriters_from_class", 1761182771,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Inheriters_From_Class;

   Get_Parent_Class_Bind : Runtime.Method_Cache;

   function Get_Parent_Class (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Parent_Class_Bind, "ClassDB", "get_parent_class", 1965194235,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Parent_Class;

   Class_Exists_Bind : Runtime.Method_Cache;

   function Class_Exists (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Class_Exists_Bind, "ClassDB", "class_exists", 2619796661, Runtime.Not_Null (Godot.Handle (Self)),
         [Class.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Class_Exists;

   Is_Parent_Class_Bind : Runtime.Method_Cache;

   function Is_Parent_Class
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Inherits : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Parent_Class_Bind, "ClassDB", "is_parent_class", 471820014,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, Inherits.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Is_Parent_Class;

   Can_Instantiate_Bind : Runtime.Method_Cache;

   function Can_Instantiate (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Can_Instantiate_Bind, "ClassDB", "can_instantiate", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Can_Instantiate;

   Instantiate_Bind : Runtime.Method_Cache;

   function Instantiate (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Instantiate_Bind, "ClassDB", "instantiate", 2760726917, Runtime.Not_Null (Godot.Handle (Self)),
         [Class.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Instantiate;

   Class_Get_Api_Type_Bind : Runtime.Method_Cache;

   function Class_Get_Api_Type (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Godot.ClassDB.APIType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Class_Get_Api_Type_Bind, "ClassDB", "class_get_api_type", 2475317043,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address], Result'Address);
      return Godot.ClassDB.APIType'Enum_Val (Result);
   end Class_Get_Api_Type;

   Class_Has_Signal_Bind : Runtime.Method_Cache;

   function Class_Has_Signal
     (Self   : Godot.ClassDB.ClassDB;
      Class  : Godot.StringName;
      Signal : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Class_Has_Signal_Bind, "ClassDB", "class_has_signal", 471820014,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, Signal.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Class_Has_Signal;

   Class_Get_Signal_Bind : Runtime.Method_Cache;

   function Class_Get_Signal
     (Self   : Godot.ClassDB.ClassDB;
      Class  : Godot.StringName;
      Signal : Godot.StringName) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Class_Get_Signal_Bind, "ClassDB", "class_get_signal", 3061114238,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, Signal.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Class_Get_Signal;

   Class_Get_Signal_List_Bind : Runtime.Method_Cache;

   function Class_Get_Signal_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.GArray is
      No_Inheritance_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (No_Inheritance);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Class_Get_Signal_List_Bind, "ClassDB", "class_get_signal_list", 3504980660,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, No_Inheritance_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Class_Get_Signal_List;

   Class_Get_Property_List_Bind : Runtime.Method_Cache;

   function Class_Get_Property_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.GArray is
      No_Inheritance_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (No_Inheritance);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Class_Get_Property_List_Bind, "ClassDB", "class_get_property_list", 3504980660,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, No_Inheritance_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Class_Get_Property_List;

   Class_Get_Property_Getter_Bind : Runtime.Method_Cache;

   function Class_Get_Property_Getter
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Property : Godot.StringName) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Class_Get_Property_Getter_Bind, "ClassDB", "class_get_property_getter", 3770832642,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, Property.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Class_Get_Property_Getter;

   Class_Get_Property_Setter_Bind : Runtime.Method_Cache;

   function Class_Get_Property_Setter
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Property : Godot.StringName) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Class_Get_Property_Setter_Bind, "ClassDB", "class_get_property_setter", 3770832642,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, Property.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Class_Get_Property_Setter;

   Class_Get_Property_Bind : Runtime.Method_Cache;

   function Class_Get_Property
     (Self         : Godot.ClassDB.ClassDB;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName) return Godot.Variant is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Class_Get_Property_Bind, "ClassDB", "class_get_property", 2498641674,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address, Property.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Class_Get_Property;

   Class_Set_Property_Bind : Runtime.Method_Cache;

   function Class_Set_Property
     (Self         : Godot.ClassDB.ClassDB;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant) return Godot.Global_Scope.Error is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Class_Set_Property_Bind, "ClassDB", "class_set_property", 1690314931,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address, Property.Value.Native'Address,
         Value.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Class_Set_Property;

   procedure Class_Set_Property
     (Self         : Godot.ClassDB.ClassDB;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Class_Set_Property (Self => Self,
        Object_Value => Object_Value, Property => Property, Value => Value);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ClassDB.class_set_property: " & Status_Of_Call'Image;
      end if;
   end Class_Set_Property;

   Class_Get_Property_Default_Value_Bind : Runtime.Method_Cache;

   function Class_Get_Property_Default_Value
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Property : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Class_Get_Property_Default_Value_Bind, "ClassDB", "class_get_property_default_value", 2718203076,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, Property.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Class_Get_Property_Default_Value;

   Class_Has_Method_Bind : Runtime.Method_Cache;

   function Class_Has_Method
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Method         : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean is
      No_Inheritance_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (No_Inheritance);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Class_Has_Method_Bind, "ClassDB", "class_has_method", 3860701026,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, Method.Value.Native'Address,
         No_Inheritance_Argument'Address], Result'Address);
      return Result /= 0;
   end Class_Has_Method;

   Class_Get_Method_Argument_Count_Bind : Runtime.Method_Cache;

   function Class_Get_Method_Argument_Count
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Method         : Godot.StringName;
      No_Inheritance : Boolean := False) return Integer is
      No_Inheritance_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (No_Inheritance);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Class_Get_Method_Argument_Count_Bind, "ClassDB", "class_get_method_argument_count", 3885694822,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, Method.Value.Native'Address,
         No_Inheritance_Argument'Address], Result'Address);
      return Integer (Result);
   end Class_Get_Method_Argument_Count;

   Class_Get_Method_List_Bind : Runtime.Method_Cache;

   function Class_Get_Method_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.GArray is
      No_Inheritance_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (No_Inheritance);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Class_Get_Method_List_Bind, "ClassDB", "class_get_method_list", 3504980660,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, No_Inheritance_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Class_Get_Method_List;

   Class_Call_Static_Bind : Runtime.Method_Cache;

   function Class_Call_Static
     (Self      : Godot.ClassDB.ClassDB;
      Class     : Godot.StringName;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant is
      Variants : constant Godot.Variant_Array := Godot.Variant_Array'[Godot.To_Variant (Class),
         Godot.To_Variant (Method)] & Arguments;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Vararg (Class_Call_Static_Bind, "ClassDB", "class_call_static", 3344196419,
         Runtime.Not_Null (Godot.Handle (Self)), Godot.Addresses (Variants), Result.Value.Native'Address);
      return Result;
   end Class_Call_Static;

   Class_Get_Integer_Constant_List_Bind : Runtime.Method_Cache;

   function Class_Get_Integer_Constant_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray is
      No_Inheritance_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (No_Inheritance);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Class_Get_Integer_Constant_List_Bind, "ClassDB", "class_get_integer_constant_list", 3031669221,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, No_Inheritance_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Class_Get_Integer_Constant_List;

   Class_Has_Integer_Constant_Bind : Runtime.Method_Cache;

   function Class_Has_Integer_Constant
     (Self  : Godot.ClassDB.ClassDB;
      Class : Godot.StringName;
      Name  : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Class_Has_Integer_Constant_Bind, "ClassDB", "class_has_integer_constant", 471820014,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, Name.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Class_Has_Integer_Constant;

   Class_Get_Integer_Constant_Bind : Runtime.Method_Cache;

   function Class_Get_Integer_Constant
     (Self  : Godot.ClassDB.ClassDB;
      Class : Godot.StringName;
      Name  : Godot.StringName) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Class_Get_Integer_Constant_Bind, "ClassDB", "class_get_integer_constant", 2419549490,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, Name.Value.Native'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Class_Get_Integer_Constant;

   Class_Has_Enum_Bind : Runtime.Method_Cache;

   function Class_Has_Enum
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Name           : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean is
      No_Inheritance_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (No_Inheritance);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Class_Has_Enum_Bind, "ClassDB", "class_has_enum", 3860701026,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, Name.Value.Native'Address,
         No_Inheritance_Argument'Address], Result'Address);
      return Result /= 0;
   end Class_Has_Enum;

   Class_Get_Enum_List_Bind : Runtime.Method_Cache;

   function Class_Get_Enum_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray is
      No_Inheritance_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (No_Inheritance);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Class_Get_Enum_List_Bind, "ClassDB", "class_get_enum_list", 3031669221,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, No_Inheritance_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Class_Get_Enum_List;

   Class_Get_Enum_Constants_Bind : Runtime.Method_Cache;

   function Class_Get_Enum_Constants
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Enum           : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray is
      No_Inheritance_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (No_Inheritance);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Class_Get_Enum_Constants_Bind, "ClassDB", "class_get_enum_constants", 661528303,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, Enum.Value.Native'Address,
         No_Inheritance_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Class_Get_Enum_Constants;

   Class_Get_Integer_Constant_Enum_Bind : Runtime.Method_Cache;

   function Class_Get_Integer_Constant_Enum
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Name           : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.StringName is
      No_Inheritance_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (No_Inheritance);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Class_Get_Integer_Constant_Enum_Bind, "ClassDB", "class_get_integer_constant_enum", 2457504236,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, Name.Value.Native'Address,
         No_Inheritance_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Class_Get_Integer_Constant_Enum;

   Is_Class_Enum_Bitfield_Bind : Runtime.Method_Cache;

   function Is_Class_Enum_Bitfield
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Enum           : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean is
      No_Inheritance_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (No_Inheritance);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Class_Enum_Bitfield_Bind, "ClassDB", "is_class_enum_bitfield", 3860701026,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address, Enum.Value.Native'Address,
         No_Inheritance_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Class_Enum_Bitfield;

   Is_Class_Enabled_Bind : Runtime.Method_Cache;

   function Is_Class_Enabled (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Class_Enabled_Bind, "ClassDB", "is_class_enabled", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Class_Enabled;

   Is_Class_Exposed_Bind : Runtime.Method_Cache;

   function Is_Class_Exposed (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Class_Exposed_Bind, "ClassDB", "is_class_exposed", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Class.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Class_Exposed;

   function Get_Class_List return Godot.PackedStringArray is
   begin
      return Get_Class_List (Singleton);
   end Get_Class_List;

   function Get_Inheriters_From_Class (Class : Godot.StringName) return Godot.PackedStringArray is
   begin
      return Get_Inheriters_From_Class (Singleton, Class => Class);
   end Get_Inheriters_From_Class;

   function Get_Parent_Class (Class : Godot.StringName) return Godot.StringName is
   begin
      return Get_Parent_Class (Singleton, Class => Class);
   end Get_Parent_Class;

   function Class_Exists (Class : Godot.StringName) return Boolean is
   begin
      return Class_Exists (Singleton, Class => Class);
   end Class_Exists;

   function Is_Parent_Class (Class : Godot.StringName; Inherits : Godot.StringName) return Boolean is
   begin
      return Is_Parent_Class (Singleton, Class => Class, Inherits => Inherits);
   end Is_Parent_Class;

   function Can_Instantiate (Class : Godot.StringName) return Boolean is
   begin
      return Can_Instantiate (Singleton, Class => Class);
   end Can_Instantiate;

   function Instantiate (Class : Godot.StringName) return Godot.Variant is
   begin
      return Instantiate (Singleton, Class => Class);
   end Instantiate;

   function Class_Get_Api_Type (Class : Godot.StringName) return Godot.ClassDB.APIType is
   begin
      return Class_Get_Api_Type (Singleton, Class => Class);
   end Class_Get_Api_Type;

   function Class_Has_Signal (Class : Godot.StringName; Signal : Godot.StringName) return Boolean is
   begin
      return Class_Has_Signal (Singleton, Class => Class, Signal => Signal);
   end Class_Has_Signal;

   function Class_Get_Signal (Class : Godot.StringName; Signal : Godot.StringName) return Godot.Dictionary is
   begin
      return Class_Get_Signal (Singleton, Class => Class, Signal => Signal);
   end Class_Get_Signal;

   function Class_Get_Signal_List (Class : Godot.StringName; No_Inheritance : Boolean := False) return Godot.GArray is
   begin
      return Class_Get_Signal_List (Singleton, Class => Class, No_Inheritance => No_Inheritance);
   end Class_Get_Signal_List;

   function Class_Get_Property_List (Class : Godot.StringName; No_Inheritance : Boolean := False) return Godot.GArray is
   begin
      return Class_Get_Property_List (Singleton, Class => Class, No_Inheritance => No_Inheritance);
   end Class_Get_Property_List;

   function Class_Get_Property_Getter (Class : Godot.StringName; Property : Godot.StringName) return Godot.StringName is
   begin
      return Class_Get_Property_Getter (Singleton, Class => Class, Property => Property);
   end Class_Get_Property_Getter;

   function Class_Get_Property_Setter (Class : Godot.StringName; Property : Godot.StringName) return Godot.StringName is
   begin
      return Class_Get_Property_Setter (Singleton, Class => Class, Property => Property);
   end Class_Get_Property_Setter;

   function Class_Get_Property
     (Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName) return Godot.Variant is
   begin
      return Class_Get_Property (Singleton, Object_Value => Object_Value, Property => Property);
   end Class_Get_Property;

   function Class_Set_Property
     (Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant) return Godot.Global_Scope.Error is
   begin
      return Class_Set_Property (Singleton, Object_Value => Object_Value, Property => Property, Value => Value);
   end Class_Set_Property;

   procedure Class_Set_Property
     (Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant) is
   begin
      Class_Set_Property (Singleton, Object_Value => Object_Value, Property => Property, Value => Value);
   end Class_Set_Property;

   function Class_Get_Property_Default_Value
     (Class    : Godot.StringName;
      Property : Godot.StringName) return Godot.Variant is
   begin
      return Class_Get_Property_Default_Value (Singleton, Class => Class, Property => Property);
   end Class_Get_Property_Default_Value;

   function Class_Has_Method
     (Class          : Godot.StringName;
      Method         : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean is
   begin
      return Class_Has_Method (Singleton, Class => Class, Method => Method, No_Inheritance => No_Inheritance);
   end Class_Has_Method;

   function Class_Get_Method_Argument_Count
     (Class          : Godot.StringName;
      Method         : Godot.StringName;
      No_Inheritance : Boolean := False) return Integer is
   begin
      return Class_Get_Method_Argument_Count (Singleton, Class => Class, Method => Method,
        No_Inheritance => No_Inheritance);
   end Class_Get_Method_Argument_Count;

   function Class_Get_Method_List (Class : Godot.StringName; No_Inheritance : Boolean := False) return Godot.GArray is
   begin
      return Class_Get_Method_List (Singleton, Class => Class, No_Inheritance => No_Inheritance);
   end Class_Get_Method_List;

   function Class_Call_Static
     (Class     : Godot.StringName;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant is
   begin
      return Class_Call_Static (Singleton, Class => Class, Method => Method, Arguments => Arguments);
   end Class_Call_Static;

   function Class_Get_Integer_Constant_List
     (Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray is
   begin
      return Class_Get_Integer_Constant_List (Singleton, Class => Class, No_Inheritance => No_Inheritance);
   end Class_Get_Integer_Constant_List;

   function Class_Has_Integer_Constant (Class : Godot.StringName; Name : Godot.StringName) return Boolean is
   begin
      return Class_Has_Integer_Constant (Singleton, Class => Class, Name => Name);
   end Class_Has_Integer_Constant;

   function Class_Get_Integer_Constant (Class : Godot.StringName; Name : Godot.StringName) return Long_Long_Integer is
   begin
      return Class_Get_Integer_Constant (Singleton, Class => Class, Name => Name);
   end Class_Get_Integer_Constant;

   function Class_Has_Enum
     (Class          : Godot.StringName;
      Name           : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean is
   begin
      return Class_Has_Enum (Singleton, Class => Class, Name => Name, No_Inheritance => No_Inheritance);
   end Class_Has_Enum;

   function Class_Get_Enum_List
     (Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray is
   begin
      return Class_Get_Enum_List (Singleton, Class => Class, No_Inheritance => No_Inheritance);
   end Class_Get_Enum_List;

   function Class_Get_Enum_Constants
     (Class          : Godot.StringName;
      Enum           : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray is
   begin
      return Class_Get_Enum_Constants (Singleton, Class => Class, Enum => Enum, No_Inheritance => No_Inheritance);
   end Class_Get_Enum_Constants;

   function Class_Get_Integer_Constant_Enum
     (Class          : Godot.StringName;
      Name           : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.StringName is
   begin
      return Class_Get_Integer_Constant_Enum (Singleton, Class => Class, Name => Name,
        No_Inheritance => No_Inheritance);
   end Class_Get_Integer_Constant_Enum;

   function Is_Class_Enum_Bitfield
     (Class          : Godot.StringName;
      Enum           : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean is
   begin
      return Is_Class_Enum_Bitfield (Singleton, Class => Class, Enum => Enum, No_Inheritance => No_Inheritance);
   end Is_Class_Enum_Bitfield;

   function Is_Class_Enabled (Class : Godot.StringName) return Boolean is
   begin
      return Is_Class_Enabled (Singleton, Class => Class);
   end Is_Class_Enabled;

   function Is_Class_Exposed (Class : Godot.StringName) return Boolean is
   begin
      return Is_Class_Exposed (Singleton, Class => Class);
   end Is_Class_Exposed;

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
         Class := Registry.New_Class (Name, "ClassDB", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("ClassDB", Godot.ClassDB.ClassDB'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.ClassDB;
