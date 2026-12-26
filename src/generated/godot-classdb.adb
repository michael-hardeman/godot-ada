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
      return ClassDB (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "ClassDB"), ClassDB'Tag, Counted => False,
        Owned => False));
   end Singleton;

   function Create return ClassDB'Class is
   begin
      return ClassDB'Class (Runtime.Construct_Object ("ClassDB", ClassDB'Tag, Counted => False));
   end Create;

   Get_Class_List_Bind : Runtime.Method_Cache;

   function Get_Class_List (Self : Godot.ClassDB.ClassDB) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Class_List_Bind, "ClassDB", "get_class_list", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Class_List;

   Get_Inheriters_From_Class_Bind : Runtime.Method_Cache;

   function Get_Inheriters_From_Class
     (Self  : Godot.ClassDB.ClassDB;
      Class : Godot.StringName) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Inheriters_From_Class_Bind, "ClassDB", "get_inheriters_from_class", 1761182771,
         Godot.Handle (Self), [Class.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Inheriters_From_Class;

   Get_Parent_Class_Bind : Runtime.Method_Cache;

   function Get_Parent_Class (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Parent_Class_Bind, "ClassDB", "get_parent_class", 1965194235, Godot.Handle (Self),
         [Class.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Parent_Class;

   Class_Exists_Bind : Runtime.Method_Cache;

   function Class_Exists (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Class_Exists_Bind, "ClassDB", "class_exists", 2619796661, Godot.Handle (Self),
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
      Runtime.Call (Is_Parent_Class_Bind, "ClassDB", "is_parent_class", 471820014, Godot.Handle (Self),
         [Class.Value.Native'Address, Inherits.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Parent_Class;

   Can_Instantiate_Bind : Runtime.Method_Cache;

   function Can_Instantiate (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Can_Instantiate_Bind, "ClassDB", "can_instantiate", 2619796661, Godot.Handle (Self),
         [Class.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Can_Instantiate;

   Instantiate_Bind : Runtime.Method_Cache;

   function Instantiate (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Instantiate_Bind, "ClassDB", "instantiate", 2760726917, Godot.Handle (Self),
         [Class.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Instantiate;

   Class_Get_Api_Type_Bind : Runtime.Method_Cache;

   function Class_Get_Api_Type (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Godot.ClassDB.APIType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Class_Get_Api_Type_Bind, "ClassDB", "class_get_api_type", 2475317043, Godot.Handle (Self),
         [Class.Value.Native'Address], Result'Address);
      return Godot.ClassDB.APIType'Enum_Val (Result);
   end Class_Get_Api_Type;

   Class_Has_Signal_Bind : Runtime.Method_Cache;

   function Class_Has_Signal
     (Self   : Godot.ClassDB.ClassDB;
      Class  : Godot.StringName;
      Signal : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Class_Has_Signal_Bind, "ClassDB", "class_has_signal", 471820014, Godot.Handle (Self),
         [Class.Value.Native'Address, Signal.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Class_Has_Signal;

   Class_Get_Signal_Bind : Runtime.Method_Cache;

   function Class_Get_Signal
     (Self   : Godot.ClassDB.ClassDB;
      Class  : Godot.StringName;
      Signal : Godot.StringName) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Class_Get_Signal_Bind, "ClassDB", "class_get_signal", 3061114238, Godot.Handle (Self),
         [Class.Value.Native'Address, Signal.Value.Native'Address], Result.Value.Native'Address);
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
      Runtime.Call (Class_Get_Signal_List_Bind, "ClassDB", "class_get_signal_list", 3504980660, Godot.Handle (Self),
         [Class.Value.Native'Address, No_Inheritance_Argument'Address], Result.Value.Native'Address);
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
         Godot.Handle (Self), [Class.Value.Native'Address, No_Inheritance_Argument'Address],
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
         Godot.Handle (Self), [Class.Value.Native'Address, Property.Value.Native'Address], Result.Value.Native'Address);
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
         Godot.Handle (Self), [Class.Value.Native'Address, Property.Value.Native'Address], Result.Value.Native'Address);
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
      Runtime.Call (Class_Get_Property_Bind, "ClassDB", "class_get_property", 2498641674, Godot.Handle (Self),
         [Object_Value_Argument'Address, Property.Value.Native'Address], Result.Value.Native'Address);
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
      Runtime.Call (Class_Set_Property_Bind, "ClassDB", "class_set_property", 1690314931, Godot.Handle (Self),
         [Object_Value_Argument'Address, Property.Value.Native'Address, Value.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Class_Set_Property;

   Class_Get_Property_Default_Value_Bind : Runtime.Method_Cache;

   function Class_Get_Property_Default_Value
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Property : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Class_Get_Property_Default_Value_Bind, "ClassDB", "class_get_property_default_value", 2718203076,
         Godot.Handle (Self), [Class.Value.Native'Address, Property.Value.Native'Address], Result.Value.Native'Address);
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
      Runtime.Call (Class_Has_Method_Bind, "ClassDB", "class_has_method", 3860701026, Godot.Handle (Self),
         [Class.Value.Native'Address, Method.Value.Native'Address, No_Inheritance_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Class.Value.Native'Address, Method.Value.Native'Address,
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
      Runtime.Call (Class_Get_Method_List_Bind, "ClassDB", "class_get_method_list", 3504980660, Godot.Handle (Self),
         [Class.Value.Native'Address, No_Inheritance_Argument'Address], Result.Value.Native'Address);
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
      Runtime.Call_Vararg (Class_Call_Static_Bind, "ClassDB", "class_call_static", 3344196419, Godot.Handle (Self),
         Godot.Addresses (Variants), Result.Value.Native'Address);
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
         Godot.Handle (Self), [Class.Value.Native'Address, No_Inheritance_Argument'Address],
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
         Godot.Handle (Self), [Class.Value.Native'Address, Name.Value.Native'Address], Result'Address);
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
         Godot.Handle (Self), [Class.Value.Native'Address, Name.Value.Native'Address], Result'Address);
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
      Runtime.Call (Class_Has_Enum_Bind, "ClassDB", "class_has_enum", 3860701026, Godot.Handle (Self),
         [Class.Value.Native'Address, Name.Value.Native'Address, No_Inheritance_Argument'Address], Result'Address);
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
      Runtime.Call (Class_Get_Enum_List_Bind, "ClassDB", "class_get_enum_list", 3031669221, Godot.Handle (Self),
         [Class.Value.Native'Address, No_Inheritance_Argument'Address], Result.Value.Native'Address);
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
         Godot.Handle (Self), [Class.Value.Native'Address, Enum.Value.Native'Address,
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
         Godot.Handle (Self), [Class.Value.Native'Address, Name.Value.Native'Address,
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
      Runtime.Call (Is_Class_Enum_Bitfield_Bind, "ClassDB", "is_class_enum_bitfield", 3860701026, Godot.Handle (Self),
         [Class.Value.Native'Address, Enum.Value.Native'Address, No_Inheritance_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Class_Enum_Bitfield;

   Is_Class_Enabled_Bind : Runtime.Method_Cache;

   function Is_Class_Enabled (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Class_Enabled_Bind, "ClassDB", "is_class_enabled", 2619796661, Godot.Handle (Self),
         [Class.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Class_Enabled;

   Is_Class_Exposed_Bind : Runtime.Method_Cache;

   function Is_Class_Exposed (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Class_Exposed_Bind, "ClassDB", "is_class_exposed", 2619796661, Godot.Handle (Self),
         [Class.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Class_Exposed;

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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ClassDB", Godot.ClassDB.ClassDB'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ClassDB;
