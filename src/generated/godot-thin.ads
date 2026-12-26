--  GENERATED from gdextension_interface.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with System;
with Interfaces.C.Strings;

--  The GDExtension C interface, one for one. Names match gdextension_interface.h.
--  Interface functions are access-to-subprogram variables; Load fills them from the engine.
package Godot.Thin is

   GENERATED_FROM_GODOT : constant String := "4.8.0";
   MINIMUM_GODOT        : constant String := "4.8";

   type GDExtensionVariantType is new Interfaces.C.int;
   GDEXTENSION_VARIANT_TYPE_NIL                  : constant GDExtensionVariantType := 0;
   GDEXTENSION_VARIANT_TYPE_BOOL                 : constant GDExtensionVariantType := 1;
   GDEXTENSION_VARIANT_TYPE_INT                  : constant GDExtensionVariantType := 2;
   GDEXTENSION_VARIANT_TYPE_FLOAT                : constant GDExtensionVariantType := 3;
   GDEXTENSION_VARIANT_TYPE_STRING               : constant GDExtensionVariantType := 4;
   GDEXTENSION_VARIANT_TYPE_VECTOR2              : constant GDExtensionVariantType := 5;
   GDEXTENSION_VARIANT_TYPE_VECTOR2I             : constant GDExtensionVariantType := 6;
   GDEXTENSION_VARIANT_TYPE_RECT2                : constant GDExtensionVariantType := 7;
   GDEXTENSION_VARIANT_TYPE_RECT2I               : constant GDExtensionVariantType := 8;
   GDEXTENSION_VARIANT_TYPE_VECTOR3              : constant GDExtensionVariantType := 9;
   GDEXTENSION_VARIANT_TYPE_VECTOR3I             : constant GDExtensionVariantType := 10;
   GDEXTENSION_VARIANT_TYPE_TRANSFORM2D          : constant GDExtensionVariantType := 11;
   GDEXTENSION_VARIANT_TYPE_VECTOR4              : constant GDExtensionVariantType := 12;
   GDEXTENSION_VARIANT_TYPE_VECTOR4I             : constant GDExtensionVariantType := 13;
   GDEXTENSION_VARIANT_TYPE_PLANE                : constant GDExtensionVariantType := 14;
   GDEXTENSION_VARIANT_TYPE_QUATERNION           : constant GDExtensionVariantType := 15;
   GDEXTENSION_VARIANT_TYPE_AABB                 : constant GDExtensionVariantType := 16;
   GDEXTENSION_VARIANT_TYPE_BASIS                : constant GDExtensionVariantType := 17;
   GDEXTENSION_VARIANT_TYPE_TRANSFORM3D          : constant GDExtensionVariantType := 18;
   GDEXTENSION_VARIANT_TYPE_PROJECTION           : constant GDExtensionVariantType := 19;
   GDEXTENSION_VARIANT_TYPE_COLOR                : constant GDExtensionVariantType := 20;
   GDEXTENSION_VARIANT_TYPE_STRING_NAME          : constant GDExtensionVariantType := 21;
   GDEXTENSION_VARIANT_TYPE_NODE_PATH            : constant GDExtensionVariantType := 22;
   GDEXTENSION_VARIANT_TYPE_RID                  : constant GDExtensionVariantType := 23;
   GDEXTENSION_VARIANT_TYPE_OBJECT               : constant GDExtensionVariantType := 24;
   GDEXTENSION_VARIANT_TYPE_CALLABLE             : constant GDExtensionVariantType := 25;
   GDEXTENSION_VARIANT_TYPE_SIGNAL               : constant GDExtensionVariantType := 26;
   GDEXTENSION_VARIANT_TYPE_DICTIONARY           : constant GDExtensionVariantType := 27;
   GDEXTENSION_VARIANT_TYPE_ARRAY                : constant GDExtensionVariantType := 28;
   GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY    : constant GDExtensionVariantType := 29;
   GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY   : constant GDExtensionVariantType := 30;
   GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY   : constant GDExtensionVariantType := 31;
   GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY : constant GDExtensionVariantType := 32;
   GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY : constant GDExtensionVariantType := 33;
   GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY  : constant GDExtensionVariantType := 34;
   GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY : constant GDExtensionVariantType := 35;
   GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY : constant GDExtensionVariantType := 36;
   GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY   : constant GDExtensionVariantType := 37;
   GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY : constant GDExtensionVariantType := 38;
   GDEXTENSION_VARIANT_TYPE_VARIANT_MAX          : constant GDExtensionVariantType := 39;

   type GDExtensionVariantOperator is new Interfaces.C.int;
   GDEXTENSION_VARIANT_OP_EQUAL         : constant GDExtensionVariantOperator := 0;
   GDEXTENSION_VARIANT_OP_NOT_EQUAL     : constant GDExtensionVariantOperator := 1;
   GDEXTENSION_VARIANT_OP_LESS          : constant GDExtensionVariantOperator := 2;
   GDEXTENSION_VARIANT_OP_LESS_EQUAL    : constant GDExtensionVariantOperator := 3;
   GDEXTENSION_VARIANT_OP_GREATER       : constant GDExtensionVariantOperator := 4;
   GDEXTENSION_VARIANT_OP_GREATER_EQUAL : constant GDExtensionVariantOperator := 5;
   GDEXTENSION_VARIANT_OP_ADD           : constant GDExtensionVariantOperator := 6;
   GDEXTENSION_VARIANT_OP_SUBTRACT      : constant GDExtensionVariantOperator := 7;
   GDEXTENSION_VARIANT_OP_MULTIPLY      : constant GDExtensionVariantOperator := 8;
   GDEXTENSION_VARIANT_OP_DIVIDE        : constant GDExtensionVariantOperator := 9;
   GDEXTENSION_VARIANT_OP_NEGATE        : constant GDExtensionVariantOperator := 10;
   GDEXTENSION_VARIANT_OP_POSITIVE      : constant GDExtensionVariantOperator := 11;
   GDEXTENSION_VARIANT_OP_MODULE        : constant GDExtensionVariantOperator := 12;
   GDEXTENSION_VARIANT_OP_POWER         : constant GDExtensionVariantOperator := 13;
   GDEXTENSION_VARIANT_OP_SHIFT_LEFT    : constant GDExtensionVariantOperator := 14;
   GDEXTENSION_VARIANT_OP_SHIFT_RIGHT   : constant GDExtensionVariantOperator := 15;
   GDEXTENSION_VARIANT_OP_BIT_AND       : constant GDExtensionVariantOperator := 16;
   GDEXTENSION_VARIANT_OP_BIT_OR        : constant GDExtensionVariantOperator := 17;
   GDEXTENSION_VARIANT_OP_BIT_XOR       : constant GDExtensionVariantOperator := 18;
   GDEXTENSION_VARIANT_OP_BIT_NEGATE    : constant GDExtensionVariantOperator := 19;
   GDEXTENSION_VARIANT_OP_AND           : constant GDExtensionVariantOperator := 20;
   GDEXTENSION_VARIANT_OP_OR            : constant GDExtensionVariantOperator := 21;
   GDEXTENSION_VARIANT_OP_XOR           : constant GDExtensionVariantOperator := 22;
   GDEXTENSION_VARIANT_OP_NOT           : constant GDExtensionVariantOperator := 23;
   GDEXTENSION_VARIANT_OP_IN            : constant GDExtensionVariantOperator := 24;
   GDEXTENSION_VARIANT_OP_MAX           : constant GDExtensionVariantOperator := 25;

   --  In this API there are multiple functions which expect the caller to pass a pointer
   --  on return value as parameter.
   --  In order to make it clear if the caller should initialize the return value or not
   --  we have two flavor of types:
   --  - `GDExtensionXXXPtr` for pointer on an initialized value
   --  - `GDExtensionUninitializedXXXPtr` for pointer on uninitialized value
   --
   --  Notes:
   --  - Not respecting those requirements can seems harmless, but will lead to unexpected
   --  segfault or memory leak (for instance with a specific compiler/OS, or when two
   --  native extensions start doing ptrcall on each other).
   --  - Initialization must be done with the function pointer returned by `variant_get_ptr_constructor`,
   --  zero-initializing the variable should not be considered a valid initialization method here !
   --  - Some types have no destructor (see `extension_api.json`'s `has_destructor` field), for
   --  them it is always safe to skip the constructor for the return value if you are in a hurry ;-)
   type GDExtensionVariantPtr is new System.Address;

   type GDExtensionConstVariantPtr is new System.Address;

   type GDExtensionUninitializedVariantPtr is new System.Address;

   type GDExtensionStringNamePtr is new System.Address;

   type GDExtensionConstStringNamePtr is new System.Address;

   type GDExtensionUninitializedStringNamePtr is new System.Address;

   type GDExtensionStringPtr is new System.Address;

   type GDExtensionConstStringPtr is new System.Address;

   type GDExtensionUninitializedStringPtr is new System.Address;

   type GDExtensionObjectPtr is new System.Address;

   type GDExtensionConstObjectPtr is new System.Address;

   type GDExtensionUninitializedObjectPtr is new System.Address;

   type GDExtensionTypePtr is new System.Address;

   type GDExtensionConstTypePtr is new System.Address;

   type GDExtensionUninitializedTypePtr is new System.Address;

   type GDExtensionMethodBindPtr is new System.Address;

   subtype GDExtensionInt is Interfaces.Integer_64;

   subtype GDExtensionBool is Interfaces.Unsigned_8;

   subtype GDObjectInstanceID is Interfaces.Unsigned_64;

   type GDExtensionRefPtr is new System.Address;

   type GDExtensionConstRefPtr is new System.Address;

   type GDExtensionCallErrorType is new Interfaces.C.int;
   GDEXTENSION_CALL_OK                       : constant GDExtensionCallErrorType := 0;
   GDEXTENSION_CALL_ERROR_INVALID_METHOD     : constant GDExtensionCallErrorType := 1;
   --  Expected a different variant type.
   GDEXTENSION_CALL_ERROR_INVALID_ARGUMENT   : constant GDExtensionCallErrorType := 2;
   --  Expected lower number of arguments.
   GDEXTENSION_CALL_ERROR_TOO_MANY_ARGUMENTS : constant GDExtensionCallErrorType := 3;
   --  Expected higher number of arguments.
   GDEXTENSION_CALL_ERROR_TOO_FEW_ARGUMENTS  : constant GDExtensionCallErrorType := 4;
   GDEXTENSION_CALL_ERROR_INSTANCE_IS_NULL   : constant GDExtensionCallErrorType := 5;
   --  Used for const call.
   GDEXTENSION_CALL_ERROR_METHOD_NOT_CONST   : constant GDExtensionCallErrorType := 6;

   type GDExtensionCallError is record
      error    : GDExtensionCallErrorType;
      argument : Interfaces.Integer_32;
      expected : Interfaces.Integer_32;
   end record
     with Convention => C;

   type GDExtensionVariantFromTypeConstructorFunc is
     access procedure
       (Arg_1 : GDExtensionUninitializedVariantPtr;
        Arg_2 : GDExtensionTypePtr)
     with Convention => C;

   type GDExtensionTypeFromVariantConstructorFunc is
     access procedure
       (Arg_1 : GDExtensionUninitializedTypePtr;
        Arg_2 : GDExtensionVariantPtr)
     with Convention => C;

   type GDExtensionVariantGetInternalPtrFunc is
     access function
       (Arg_1 : GDExtensionVariantPtr)
       return System.Address
     with Convention => C;

   type GDExtensionPtrOperatorEvaluator is
     access procedure
       (p_left   : GDExtensionConstTypePtr;
        p_right  : GDExtensionConstTypePtr;
        r_result : GDExtensionTypePtr)
     with Convention => C;

   type GDExtensionPtrBuiltInMethod is
     access procedure
       (p_base           : GDExtensionTypePtr;
        p_args           : access constant GDExtensionConstTypePtr;
        r_return         : GDExtensionTypePtr;
        p_argument_count : Interfaces.Integer_32)
     with Convention => C;

   type GDExtensionPtrConstructor is
     access procedure
       (p_base : GDExtensionUninitializedTypePtr;
        p_args : access constant GDExtensionConstTypePtr)
     with Convention => C;

   type GDExtensionPtrDestructor is
     access procedure
       (p_base : GDExtensionTypePtr)
     with Convention => C;

   type GDExtensionPtrSetter is
     access procedure
       (p_base  : GDExtensionTypePtr;
        p_value : GDExtensionConstTypePtr)
     with Convention => C;

   type GDExtensionPtrGetter is
     access procedure
       (p_base  : GDExtensionConstTypePtr;
        r_value : GDExtensionTypePtr)
     with Convention => C;

   type GDExtensionPtrIndexedSetter is
     access procedure
       (p_base  : GDExtensionTypePtr;
        p_index : GDExtensionInt;
        p_value : GDExtensionConstTypePtr)
     with Convention => C;

   type GDExtensionPtrIndexedGetter is
     access procedure
       (p_base  : GDExtensionConstTypePtr;
        p_index : GDExtensionInt;
        r_value : GDExtensionTypePtr)
     with Convention => C;

   type GDExtensionPtrKeyedSetter is
     access procedure
       (p_base  : GDExtensionTypePtr;
        p_key   : GDExtensionConstTypePtr;
        p_value : GDExtensionConstTypePtr)
     with Convention => C;

   type GDExtensionPtrKeyedGetter is
     access procedure
       (p_base  : GDExtensionConstTypePtr;
        p_key   : GDExtensionConstTypePtr;
        r_value : GDExtensionTypePtr)
     with Convention => C;

   type GDExtensionPtrKeyedChecker is
     access function
       (p_base : GDExtensionConstVariantPtr;
        p_key  : GDExtensionConstVariantPtr)
       return Interfaces.Unsigned_32
     with Convention => C;

   type GDExtensionPtrUtilityFunction is
     access procedure
       (r_return         : GDExtensionTypePtr;
        p_args           : access constant GDExtensionConstTypePtr;
        p_argument_count : Interfaces.Integer_32)
     with Convention => C;

   type GDExtensionClassConstructor is
     access function
       return GDExtensionObjectPtr
     with Convention => C;

   type GDExtensionInstanceBindingCreateCallback is
     access function
       (p_token    : System.Address;
        p_instance : System.Address)
       return System.Address
     with Convention => C;

   type GDExtensionInstanceBindingFreeCallback is
     access procedure
       (p_token    : System.Address;
        p_instance : System.Address;
        p_binding  : System.Address)
     with Convention => C;

   type GDExtensionInstanceBindingReferenceCallback is
     access function
       (p_token     : System.Address;
        p_binding   : System.Address;
        p_reference : GDExtensionBool)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionInstanceBindingCallbacks is record
      create_callback    : GDExtensionInstanceBindingCreateCallback;
      free_callback      : GDExtensionInstanceBindingFreeCallback;
      reference_callback : GDExtensionInstanceBindingReferenceCallback;
   end record
     with Convention => C;

   type GDExtensionClassInstancePtr is new System.Address;

   type GDExtensionClassSet is
     access function
       (p_instance : GDExtensionClassInstancePtr;
        p_name     : GDExtensionConstStringNamePtr;
        p_value    : GDExtensionConstVariantPtr)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionClassGet is
     access function
       (p_instance : GDExtensionClassInstancePtr;
        p_name     : GDExtensionConstStringNamePtr;
        r_ret      : GDExtensionVariantPtr)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionClassGetRID is
     access function
       (p_instance : GDExtensionClassInstancePtr)
       return Interfaces.Unsigned_64
     with Convention => C;

   type GDExtensionPropertyInfo is record
      C_type      : GDExtensionVariantType;
      name        : GDExtensionStringNamePtr;
      class_name  : GDExtensionStringNamePtr;
      --  Bitfield of `PropertyHint` (defined in `extension_api.json`).
      hint        : Interfaces.Unsigned_32;
      hint_string : GDExtensionStringPtr;
      --  Bitfield of `PropertyUsageFlags` (defined in `extension_api.json`).
      usage       : Interfaces.Unsigned_32;
   end record
     with Convention => C;

   type GDExtensionMethodInfo is record
      name                   : GDExtensionStringNamePtr;
      return_value           : GDExtensionPropertyInfo;
      --  Bitfield of `GDExtensionClassMethodFlags`.
      flags                  : Interfaces.Unsigned_32;
      id                     : Interfaces.Integer_32;
      --  Arguments: `default_arguments` is an array of size `argument_count`.
      argument_count         : Interfaces.Unsigned_32;
      arguments              : access GDExtensionPropertyInfo;
      --  Default arguments: `default_arguments` is an array of size `default_argument_count`.
      default_argument_count : Interfaces.Unsigned_32;
      default_arguments      : access GDExtensionVariantPtr;
   end record
     with Convention => C;

   type GDExtensionClassGetPropertyList is
     access function
       (p_instance : GDExtensionClassInstancePtr;
        r_count    : access Interfaces.Unsigned_32)
       return access constant GDExtensionPropertyInfo
     with Convention => C;

   --  Deprecated since 4.3.
   type GDExtensionClassFreePropertyList is
     access procedure
       (p_instance : GDExtensionClassInstancePtr;
        p_list     : access constant GDExtensionPropertyInfo)
     with Convention => C;

   type GDExtensionClassFreePropertyList2 is
     access procedure
       (p_instance : GDExtensionClassInstancePtr;
        p_list     : access constant GDExtensionPropertyInfo;
        p_count    : Interfaces.Unsigned_32)
     with Convention => C;

   type GDExtensionClassPropertyCanRevert is
     access function
       (p_instance : GDExtensionClassInstancePtr;
        p_name     : GDExtensionConstStringNamePtr)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionClassPropertyGetRevert is
     access function
       (p_instance : GDExtensionClassInstancePtr;
        p_name     : GDExtensionConstStringNamePtr;
        r_ret      : GDExtensionVariantPtr)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionClassValidateProperty is
     access function
       (p_instance : GDExtensionClassInstancePtr;
        p_property : access GDExtensionPropertyInfo)
       return GDExtensionBool
     with Convention => C;

   --  Deprecated since 4.2.
   type GDExtensionClassNotification is
     access procedure
       (p_instance : GDExtensionClassInstancePtr;
        p_what     : Interfaces.Integer_32)
     with Convention => C;

   type GDExtensionClassNotification2 is
     access procedure
       (p_instance : GDExtensionClassInstancePtr;
        p_what     : Interfaces.Integer_32;
        p_reversed : GDExtensionBool)
     with Convention => C;

   type GDExtensionClassToString is
     access procedure
       (p_instance : GDExtensionClassInstancePtr;
        r_is_valid : access GDExtensionBool;
        p_out      : GDExtensionStringPtr)
     with Convention => C;

   type GDExtensionClassReference is
     access procedure
       (p_instance : GDExtensionClassInstancePtr)
     with Convention => C;

   type GDExtensionClassUnreference is
     access procedure
       (p_instance : GDExtensionClassInstancePtr)
     with Convention => C;

   type GDExtensionClassCallVirtual is
     access procedure
       (p_instance : GDExtensionClassInstancePtr;
        p_args     : access constant GDExtensionConstTypePtr;
        r_ret      : GDExtensionTypePtr)
     with Convention => C;

   --  Called to construct an instance of the class.
   --  For classes descending from RefCounted, the reference count should be zero.
   --  Deprecated since 4.4.
   type GDExtensionClassCreateInstance is
     access function
       (p_class_userdata : System.Address)
       return GDExtensionObjectPtr
     with Convention => C;

   --  Called to construct an instance of the class.
   --  For classes descending from RefCounted, the reference count should be zero.
   --  Deprecated since 4.7.
   type GDExtensionClassCreateInstance2 is
     access function
       (p_class_userdata        : System.Address;
        p_notify_postinitialize : GDExtensionBool)
       return GDExtensionObjectPtr
     with Convention => C;

   --  Called to construct an instance of the class.
   --  For classes descending from RefCounted, the reference count should already be incremented by 1.
   type GDExtensionClassCreateInstance3 is
     access function
       (p_class_userdata        : System.Address;
        p_notify_postinitialize : GDExtensionBool)
       return GDExtensionObjectPtr
     with Convention => C;

   type GDExtensionClassFreeInstance is
     access procedure
       (p_class_userdata : System.Address;
        p_instance       : GDExtensionClassInstancePtr)
     with Convention => C;

   type GDExtensionClassRecreateInstance is
     access function
       (p_class_userdata : System.Address;
        p_object         : GDExtensionObjectPtr)
       return GDExtensionClassInstancePtr
     with Convention => C;

   --  Deprecated since 4.4.
   type GDExtensionClassGetVirtual is
     access function
       (p_class_userdata : System.Address;
        p_name           : GDExtensionConstStringNamePtr)
       return GDExtensionClassCallVirtual
     with Convention => C;

   type GDExtensionClassGetVirtual2 is
     access function
       (p_class_userdata : System.Address;
        p_name           : GDExtensionConstStringNamePtr;
        p_hash           : Interfaces.Unsigned_32)
       return GDExtensionClassCallVirtual
     with Convention => C;

   --  Deprecated since 4.4.
   type GDExtensionClassGetVirtualCallData is
     access function
       (p_class_userdata : System.Address;
        p_name           : GDExtensionConstStringNamePtr)
       return System.Address
     with Convention => C;

   type GDExtensionClassGetVirtualCallData2 is
     access function
       (p_class_userdata : System.Address;
        p_name           : GDExtensionConstStringNamePtr;
        p_hash           : Interfaces.Unsigned_32)
       return System.Address
     with Convention => C;

   type GDExtensionClassCallVirtualWithData is
     access procedure
       (p_instance              : GDExtensionClassInstancePtr;
        p_name                  : GDExtensionConstStringNamePtr;
        p_virtual_call_userdata : System.Address;
        p_args                  : access constant GDExtensionConstTypePtr;
        r_ret                   : GDExtensionTypePtr)
     with Convention => C;

   --  Deprecated since 4.2.
   type GDExtensionClassCreationInfo is record
      is_virtual               : GDExtensionBool;
      is_abstract              : GDExtensionBool;
      set_func                 : GDExtensionClassSet;
      get_func                 : GDExtensionClassGet;
      get_property_list_func   : GDExtensionClassGetPropertyList;
      free_property_list_func  : GDExtensionClassFreePropertyList;
      property_can_revert_func : GDExtensionClassPropertyCanRevert;
      property_get_revert_func : GDExtensionClassPropertyGetRevert;
      notification_func        : GDExtensionClassNotification;
      to_string_func           : GDExtensionClassToString;
      reference_func           : GDExtensionClassReference;
      unreference_func         : GDExtensionClassUnreference;
      --  Class constructor. Required unless the class is virtual or abstract.
      create_instance_func     : GDExtensionClassCreateInstance;
      --  Destructor; mandatory.
      free_instance_func       : GDExtensionClassFreeInstance;
      --  Queries a virtual function by name and returns a callback to invoke the requested virtual function.
      get_virtual_func         : GDExtensionClassGetVirtual;
      get_rid_func             : GDExtensionClassGetRID;
      --  Per-class user data, later accessible in instance bindings.
      class_userdata           : System.Address;
   end record
     with Convention => C;

   --  Deprecated since 4.3.
   type GDExtensionClassCreationInfo2 is record
      is_virtual                  : GDExtensionBool;
      is_abstract                 : GDExtensionBool;
      is_exposed                  : GDExtensionBool;
      set_func                    : GDExtensionClassSet;
      get_func                    : GDExtensionClassGet;
      get_property_list_func      : GDExtensionClassGetPropertyList;
      free_property_list_func     : GDExtensionClassFreePropertyList;
      property_can_revert_func    : GDExtensionClassPropertyCanRevert;
      property_get_revert_func    : GDExtensionClassPropertyGetRevert;
      validate_property_func      : GDExtensionClassValidateProperty;
      notification_func           : GDExtensionClassNotification2;
      to_string_func              : GDExtensionClassToString;
      reference_func              : GDExtensionClassReference;
      unreference_func            : GDExtensionClassUnreference;
      --  Class constructor. Required unless the class is virtual or abstract.
      create_instance_func        : GDExtensionClassCreateInstance;
      --  Destructor; mandatory.
      free_instance_func          : GDExtensionClassFreeInstance;
      recreate_instance_func      : GDExtensionClassRecreateInstance;
      --  Queries a virtual function by name and returns a callback to invoke the requested virtual function.
      get_virtual_func            : GDExtensionClassGetVirtual;
      --  Paired with `call_virtual_with_data_func`, this is an alternative to `get_virtual_func` for
      --  extensions that
      --  need or benefit from extra data when calling virtual functions.
      --  Returns user data that will be passed to `call_virtual_with_data_func`.
      --  Returning `NULL` from this function signals to Godot that the virtual function is not overridden.
      --  Data returned from this function should be managed by the extension and must be valid until the
      --  extension is deinitialized.
      --  You should supply either `get_virtual_func`, or `get_virtual_call_data_func` with
      --  `call_virtual_with_data_func`.
      get_virtual_call_data_func  : GDExtensionClassGetVirtualCallData;
      --  Used to call virtual functions when `get_virtual_call_data_func` is not null.
      call_virtual_with_data_func : GDExtensionClassCallVirtualWithData;
      get_rid_func                : GDExtensionClassGetRID;
      --  Per-class user data, later accessible in instance bindings.
      class_userdata              : System.Address;
   end record
     with Convention => C;

   --  Deprecated since 4.4.
   type GDExtensionClassCreationInfo3 is record
      is_virtual                  : GDExtensionBool;
      is_abstract                 : GDExtensionBool;
      is_exposed                  : GDExtensionBool;
      is_runtime                  : GDExtensionBool;
      set_func                    : GDExtensionClassSet;
      get_func                    : GDExtensionClassGet;
      get_property_list_func      : GDExtensionClassGetPropertyList;
      free_property_list_func     : GDExtensionClassFreePropertyList2;
      property_can_revert_func    : GDExtensionClassPropertyCanRevert;
      property_get_revert_func    : GDExtensionClassPropertyGetRevert;
      validate_property_func      : GDExtensionClassValidateProperty;
      notification_func           : GDExtensionClassNotification2;
      to_string_func              : GDExtensionClassToString;
      reference_func              : GDExtensionClassReference;
      unreference_func            : GDExtensionClassUnreference;
      --  Class constructor. Required unless the class is virtual or abstract.
      create_instance_func        : GDExtensionClassCreateInstance;
      --  Destructor; mandatory.
      free_instance_func          : GDExtensionClassFreeInstance;
      recreate_instance_func      : GDExtensionClassRecreateInstance;
      --  Queries a virtual function by name and returns a callback to invoke the requested virtual function.
      get_virtual_func            : GDExtensionClassGetVirtual;
      --  Paired with `call_virtual_with_data_func`, this is an alternative to `get_virtual_func` for
      --  extensions that
      --  need or benefit from extra data when calling virtual functions.
      --  Returns user data that will be passed to `call_virtual_with_data_func`.
      --  Returning `NULL` from this function signals to Godot that the virtual function is not overridden.
      --  Data returned from this function should be managed by the extension and must be valid until the
      --  extension is deinitialized.
      --  You should supply either `get_virtual_func`, or `get_virtual_call_data_func` with
      --  `call_virtual_with_data_func`.
      get_virtual_call_data_func  : GDExtensionClassGetVirtualCallData;
      --  Used to call virtual functions when `get_virtual_call_data_func` is not null.
      call_virtual_with_data_func : GDExtensionClassCallVirtualWithData;
      get_rid_func                : GDExtensionClassGetRID;
      --  Per-class user data, later accessible in instance bindings.
      class_userdata              : System.Address;
   end record
     with Convention => C;

   --  Deprecated since 4.5.
   type GDExtensionClassCreationInfo4 is record
      is_virtual                  : GDExtensionBool;
      is_abstract                 : GDExtensionBool;
      is_exposed                  : GDExtensionBool;
      is_runtime                  : GDExtensionBool;
      icon_path                   : GDExtensionConstStringPtr;
      set_func                    : GDExtensionClassSet;
      get_func                    : GDExtensionClassGet;
      get_property_list_func      : GDExtensionClassGetPropertyList;
      free_property_list_func     : GDExtensionClassFreePropertyList2;
      property_can_revert_func    : GDExtensionClassPropertyCanRevert;
      property_get_revert_func    : GDExtensionClassPropertyGetRevert;
      validate_property_func      : GDExtensionClassValidateProperty;
      notification_func           : GDExtensionClassNotification2;
      to_string_func              : GDExtensionClassToString;
      reference_func              : GDExtensionClassReference;
      unreference_func            : GDExtensionClassUnreference;
      --  Class constructor. Required unless the class is virtual or abstract.
      create_instance_func        : GDExtensionClassCreateInstance2;
      --  Destructor; mandatory.
      free_instance_func          : GDExtensionClassFreeInstance;
      recreate_instance_func      : GDExtensionClassRecreateInstance;
      --  Queries a virtual function by name and returns a callback to invoke the requested virtual function.
      get_virtual_func            : GDExtensionClassGetVirtual2;
      --  Paired with `call_virtual_with_data_func`, this is an alternative to `get_virtual_func` for
      --  extensions that
      --  need or benefit from extra data when calling virtual functions.
      --  Returns user data that will be passed to `call_virtual_with_data_func`.
      --  Returning `NULL` from this function signals to Godot that the virtual function is not overridden.
      --  Data returned from this function should be managed by the extension and must be valid until the
      --  extension is deinitialized.
      --  You should supply either `get_virtual_func`, or `get_virtual_call_data_func` with
      --  `call_virtual_with_data_func`.
      get_virtual_call_data_func  : GDExtensionClassGetVirtualCallData2;
      --  Used to call virtual functions when `get_virtual_call_data_func` is not null.
      call_virtual_with_data_func : GDExtensionClassCallVirtualWithData;
      --  Per-class user data, later accessible in instance bindings.
      class_userdata              : System.Address;
   end record
     with Convention => C;

   --  Deprecated since 4.7.
   subtype GDExtensionClassCreationInfo5 is GDExtensionClassCreationInfo4;

   type GDExtensionClassCreationInfo6 is record
      is_virtual                  : GDExtensionBool;
      is_abstract                 : GDExtensionBool;
      is_exposed                  : GDExtensionBool;
      is_runtime                  : GDExtensionBool;
      icon_path                   : GDExtensionConstStringPtr;
      set_func                    : GDExtensionClassSet;
      get_func                    : GDExtensionClassGet;
      get_property_list_func      : GDExtensionClassGetPropertyList;
      free_property_list_func     : GDExtensionClassFreePropertyList2;
      property_can_revert_func    : GDExtensionClassPropertyCanRevert;
      property_get_revert_func    : GDExtensionClassPropertyGetRevert;
      validate_property_func      : GDExtensionClassValidateProperty;
      notification_func           : GDExtensionClassNotification2;
      to_string_func              : GDExtensionClassToString;
      reference_func              : GDExtensionClassReference;
      unreference_func            : GDExtensionClassUnreference;
      --  Class constructor. Required unless the class is virtual or abstract.
      create_instance_func        : GDExtensionClassCreateInstance3;
      --  Destructor; mandatory.
      free_instance_func          : GDExtensionClassFreeInstance;
      recreate_instance_func      : GDExtensionClassRecreateInstance;
      --  Queries a virtual function by name and returns a callback to invoke the requested virtual function.
      get_virtual_func            : GDExtensionClassGetVirtual2;
      --  Paired with `call_virtual_with_data_func`, this is an alternative to `get_virtual_func` for
      --  extensions that
      --  need or benefit from extra data when calling virtual functions.
      --  Returns user data that will be passed to `call_virtual_with_data_func`.
      --  Returning `NULL` from this function signals to Godot that the virtual function is not overridden.
      --  Data returned from this function should be managed by the extension and must be valid until the
      --  extension is deinitialized.
      --  You should supply either `get_virtual_func`, or `get_virtual_call_data_func` with
      --  `call_virtual_with_data_func`.
      get_virtual_call_data_func  : GDExtensionClassGetVirtualCallData2;
      --  Used to call virtual functions when `get_virtual_call_data_func` is not null.
      call_virtual_with_data_func : GDExtensionClassCallVirtualWithData;
      --  Per-class user data, later accessible in instance bindings.
      class_userdata              : System.Address;
   end record
     with Convention => C;

   type GDExtensionClassLibraryPtr is new System.Address;

   --  Passed a pointer to a PackedStringArray that should be filled with the classes that may be used by the
   --  GDExtension.
   type GDExtensionEditorGetClassesUsedCallback is
     access procedure
       (p_packed_string_array : GDExtensionTypePtr)
     with Convention => C;

   type GDExtensionClassMethodFlags is new Interfaces.C.unsigned;
   GDEXTENSION_METHOD_FLAG_NORMAL           : constant GDExtensionClassMethodFlags := 1;
   GDEXTENSION_METHOD_FLAG_EDITOR           : constant GDExtensionClassMethodFlags := 2;
   GDEXTENSION_METHOD_FLAG_CONST            : constant GDExtensionClassMethodFlags := 4;
   GDEXTENSION_METHOD_FLAG_VIRTUAL          : constant GDExtensionClassMethodFlags := 8;
   GDEXTENSION_METHOD_FLAG_VARARG           : constant GDExtensionClassMethodFlags := 16;
   GDEXTENSION_METHOD_FLAG_STATIC           : constant GDExtensionClassMethodFlags := 32;
   GDEXTENSION_METHOD_FLAG_VIRTUAL_REQUIRED : constant GDExtensionClassMethodFlags := 128;
   GDEXTENSION_METHOD_FLAGS_DEFAULT         : constant GDExtensionClassMethodFlags := 1;

   type GDExtensionClassMethodArgumentMetadata is new Interfaces.C.int;
   GDEXTENSION_METHOD_ARGUMENT_METADATA_NONE               : constant GDExtensionClassMethodArgumentMetadata := 0;
   GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_INT8        : constant GDExtensionClassMethodArgumentMetadata := 1;
   GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_INT16       : constant GDExtensionClassMethodArgumentMetadata := 2;
   GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_INT32       : constant GDExtensionClassMethodArgumentMetadata := 3;
   GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_INT64       : constant GDExtensionClassMethodArgumentMetadata := 4;
   GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_UINT8       : constant GDExtensionClassMethodArgumentMetadata := 5;
   GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_UINT16      : constant GDExtensionClassMethodArgumentMetadata := 6;
   GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_UINT32      : constant GDExtensionClassMethodArgumentMetadata := 7;
   GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_UINT64      : constant GDExtensionClassMethodArgumentMetadata := 8;
   GDEXTENSION_METHOD_ARGUMENT_METADATA_REAL_IS_FLOAT      : constant GDExtensionClassMethodArgumentMetadata := 9;
   GDEXTENSION_METHOD_ARGUMENT_METADATA_REAL_IS_DOUBLE     : constant GDExtensionClassMethodArgumentMetadata := 10;
   GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_CHAR16      : constant GDExtensionClassMethodArgumentMetadata := 11;
   GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_CHAR32      : constant GDExtensionClassMethodArgumentMetadata := 12;
   GDEXTENSION_METHOD_ARGUMENT_METADATA_OBJECT_IS_REQUIRED : constant GDExtensionClassMethodArgumentMetadata := 13;

   type GDExtensionClassMethodCall is
     access procedure
       (method_userdata  : System.Address;
        p_instance       : GDExtensionClassInstancePtr;
        p_args           : access constant GDExtensionConstVariantPtr;
        p_argument_count : GDExtensionInt;
        r_return         : GDExtensionVariantPtr;
        r_error          : access GDExtensionCallError)
     with Convention => C;

   type GDExtensionClassMethodValidatedCall is
     access procedure
       (method_userdata : System.Address;
        p_instance      : GDExtensionClassInstancePtr;
        p_args          : access constant GDExtensionConstVariantPtr;
        r_return        : GDExtensionVariantPtr)
     with Convention => C;

   type GDExtensionClassMethodPtrCall is
     access procedure
       (method_userdata : System.Address;
        p_instance      : GDExtensionClassInstancePtr;
        p_args          : access constant GDExtensionConstTypePtr;
        r_ret           : GDExtensionTypePtr)
     with Convention => C;

   type GDExtensionClassMethodInfo is record
      name                   : GDExtensionStringNamePtr;
      method_userdata        : System.Address;
      call_func              : GDExtensionClassMethodCall;
      ptrcall_func           : GDExtensionClassMethodPtrCall;
      --  Bitfield of `GDExtensionClassMethodFlags`.
      method_flags           : Interfaces.Unsigned_32;
      --  If `has_return_value` is false, `return_value_info` and `return_value_metadata` are ignored.
      --
      --  @todo Consider dropping `has_return_value` and making the other two properties match
      --  `GDExtensionMethodInfo` and `GDExtensionClassVirtualMethod` for consistency in future version of
      --  this struct.
      has_return_value       : GDExtensionBool;
      return_value_info      : access GDExtensionPropertyInfo;
      return_value_metadata  : GDExtensionClassMethodArgumentMetadata;
      --  Arguments: `arguments_info` and `arguments_metadata` are array of size `argument_count`.
      --  Name and hint information for the argument can be omitted in release builds. Class name should
      --  always be present if it applies.
      --
      --  @todo Consider renaming `arguments_info` to `arguments` for consistency in future version of this
      --  struct.
      argument_count         : Interfaces.Unsigned_32;
      arguments_info         : access GDExtensionPropertyInfo;
      arguments_metadata     : access GDExtensionClassMethodArgumentMetadata;
      --  Default arguments: `default_arguments` is an array of size `default_argument_count`.
      default_argument_count : Interfaces.Unsigned_32;
      default_arguments      : access GDExtensionVariantPtr;
   end record
     with Convention => C;

   type GDExtensionClassVirtualMethodInfo is record
      name                  : GDExtensionStringNamePtr;
      --  Bitfield of `GDExtensionClassMethodFlags`.
      method_flags          : Interfaces.Unsigned_32;
      return_value          : GDExtensionPropertyInfo;
      return_value_metadata : GDExtensionClassMethodArgumentMetadata;
      argument_count        : Interfaces.Unsigned_32;
      arguments             : access GDExtensionPropertyInfo;
      arguments_metadata    : access GDExtensionClassMethodArgumentMetadata;
   end record
     with Convention => C;

   type GDExtensionCallableCustomCall is
     access procedure
       (callable_userdata : System.Address;
        p_args            : access constant GDExtensionConstVariantPtr;
        p_argument_count  : GDExtensionInt;
        r_return          : GDExtensionVariantPtr;
        r_error           : access GDExtensionCallError)
     with Convention => C;

   type GDExtensionCallableCustomIsValid is
     access function
       (callable_userdata : System.Address)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionCallableCustomFree is
     access procedure
       (callable_userdata : System.Address)
     with Convention => C;

   type GDExtensionCallableCustomHash is
     access function
       (callable_userdata : System.Address)
       return Interfaces.Unsigned_32
     with Convention => C;

   type GDExtensionCallableCustomEqual is
     access function
       (callable_userdata_a : System.Address;
        callable_userdata_b : System.Address)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionCallableCustomLessThan is
     access function
       (callable_userdata_a : System.Address;
        callable_userdata_b : System.Address)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionCallableCustomToString is
     access procedure
       (callable_userdata : System.Address;
        r_is_valid        : access GDExtensionBool;
        r_out             : GDExtensionStringPtr)
     with Convention => C;

   type GDExtensionCallableCustomGetArgumentCount is
     access function
       (callable_userdata : System.Address;
        r_is_valid        : access GDExtensionBool)
       return GDExtensionInt
     with Convention => C;

   --  Only `call_func` and `token` are strictly required, however, `object_id` should be passed if its not a
   --  static method.
   --
   --  `token` should point to an address that uniquely identifies the GDExtension (for example, the
   --  `GDExtensionClassLibraryPtr` passed to the entry symbol function.
   --
   --  `hash_func`, `equal_func`, and `less_than_func` are optional. If not provided both `call_func` and
   --  `callable_userdata` together are used as the identity of the callable for hashing and comparison purposes.
   --
   --  The hash returned by `hash_func` is cached, `hash_func` will not be called more than once per callable.
   --
   --  `is_valid_func` is necessary if the validity of the callable can change before destruction.
   --
   --  `free_func` is necessary if `callable_userdata` needs to be cleaned up when the callable is freed.
   --  Deprecated since 4.3.
   type GDExtensionCallableCustomInfo is record
      callable_userdata : System.Address;
      token             : System.Address;
      object_id         : GDObjectInstanceID;
      call_func         : GDExtensionCallableCustomCall;
      is_valid_func     : GDExtensionCallableCustomIsValid;
      free_func         : GDExtensionCallableCustomFree;
      hash_func         : GDExtensionCallableCustomHash;
      equal_func        : GDExtensionCallableCustomEqual;
      less_than_func    : GDExtensionCallableCustomLessThan;
      to_string_func    : GDExtensionCallableCustomToString;
   end record
     with Convention => C;

   --  Only `call_func` and `token` are strictly required, however, `object_id` should be passed if its not a
   --  static method.
   --
   --  `token` should point to an address that uniquely identifies the GDExtension (for example, the
   --  `GDExtensionClassLibraryPtr` passed to the entry symbol function.
   --
   --  `hash_func`, `equal_func`, and `less_than_func` are optional. If not provided both `call_func` and
   --  `callable_userdata` together are used as the identity of the callable for hashing and comparison purposes.
   --
   --  The hash returned by `hash_func` is cached, `hash_func` will not be called more than once per callable.
   --
   --  `is_valid_func` is necessary if the validity of the callable can change before destruction.
   --
   --  `free_func` is necessary if `callable_userdata` needs to be cleaned up when the callable is freed.
   type GDExtensionCallableCustomInfo2 is record
      callable_userdata       : System.Address;
      token                   : System.Address;
      object_id               : GDObjectInstanceID;
      call_func               : GDExtensionCallableCustomCall;
      is_valid_func           : GDExtensionCallableCustomIsValid;
      free_func               : GDExtensionCallableCustomFree;
      hash_func               : GDExtensionCallableCustomHash;
      equal_func              : GDExtensionCallableCustomEqual;
      less_than_func          : GDExtensionCallableCustomLessThan;
      to_string_func          : GDExtensionCallableCustomToString;
      get_argument_count_func : GDExtensionCallableCustomGetArgumentCount;
   end record
     with Convention => C;

   --  Pointer to custom ScriptInstance native implementation.
   type GDExtensionScriptInstanceDataPtr is new System.Address;

   type GDExtensionScriptInstanceSet is
     access function
       (p_instance : GDExtensionScriptInstanceDataPtr;
        p_name     : GDExtensionConstStringNamePtr;
        p_value    : GDExtensionConstVariantPtr)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionScriptInstanceGet is
     access function
       (p_instance : GDExtensionScriptInstanceDataPtr;
        p_name     : GDExtensionConstStringNamePtr;
        r_ret      : GDExtensionVariantPtr)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionScriptInstanceGetPropertyList is
     access function
       (p_instance : GDExtensionScriptInstanceDataPtr;
        r_count    : access Interfaces.Unsigned_32)
       return access constant GDExtensionPropertyInfo
     with Convention => C;

   --  Deprecated since 4.3.
   type GDExtensionScriptInstanceFreePropertyList is
     access procedure
       (p_instance : GDExtensionScriptInstanceDataPtr;
        p_list     : access constant GDExtensionPropertyInfo)
     with Convention => C;

   type GDExtensionScriptInstanceFreePropertyList2 is
     access procedure
       (p_instance : GDExtensionScriptInstanceDataPtr;
        p_list     : access constant GDExtensionPropertyInfo;
        p_count    : Interfaces.Unsigned_32)
     with Convention => C;

   type GDExtensionScriptInstanceGetClassCategory is
     access function
       (p_instance       : GDExtensionScriptInstanceDataPtr;
        p_class_category : access GDExtensionPropertyInfo)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionScriptInstanceGetPropertyType is
     access function
       (p_instance : GDExtensionScriptInstanceDataPtr;
        p_name     : GDExtensionConstStringNamePtr;
        r_is_valid : access GDExtensionBool)
       return GDExtensionVariantType
     with Convention => C;

   type GDExtensionScriptInstanceValidateProperty is
     access function
       (p_instance : GDExtensionScriptInstanceDataPtr;
        p_property : access GDExtensionPropertyInfo)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionScriptInstancePropertyCanRevert is
     access function
       (p_instance : GDExtensionScriptInstanceDataPtr;
        p_name     : GDExtensionConstStringNamePtr)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionScriptInstancePropertyGetRevert is
     access function
       (p_instance : GDExtensionScriptInstanceDataPtr;
        p_name     : GDExtensionConstStringNamePtr;
        r_ret      : GDExtensionVariantPtr)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionScriptInstanceGetOwner is
     access function
       (p_instance : GDExtensionScriptInstanceDataPtr)
       return GDExtensionObjectPtr
     with Convention => C;

   type GDExtensionScriptInstancePropertyStateAdd is
     access procedure
       (p_name     : GDExtensionConstStringNamePtr;
        p_value    : GDExtensionConstVariantPtr;
        p_userdata : System.Address)
     with Convention => C;

   type GDExtensionScriptInstanceGetPropertyState is
     access procedure
       (p_instance : GDExtensionScriptInstanceDataPtr;
        p_add_func : GDExtensionScriptInstancePropertyStateAdd;
        p_userdata : System.Address)
     with Convention => C;

   type GDExtensionScriptInstanceGetMethodList is
     access function
       (p_instance : GDExtensionScriptInstanceDataPtr;
        r_count    : access Interfaces.Unsigned_32)
       return access constant GDExtensionMethodInfo
     with Convention => C;

   --  Deprecated since 4.3.
   type GDExtensionScriptInstanceFreeMethodList is
     access procedure
       (p_instance : GDExtensionScriptInstanceDataPtr;
        p_list     : access constant GDExtensionMethodInfo)
     with Convention => C;

   type GDExtensionScriptInstanceFreeMethodList2 is
     access procedure
       (p_instance : GDExtensionScriptInstanceDataPtr;
        p_list     : access constant GDExtensionMethodInfo;
        p_count    : Interfaces.Unsigned_32)
     with Convention => C;

   type GDExtensionScriptInstanceHasMethod is
     access function
       (p_instance : GDExtensionScriptInstanceDataPtr;
        p_name     : GDExtensionConstStringNamePtr)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionScriptInstanceGetMethodArgumentCount is
     access function
       (p_instance : GDExtensionScriptInstanceDataPtr;
        p_name     : GDExtensionConstStringNamePtr;
        r_is_valid : access GDExtensionBool)
       return GDExtensionInt
     with Convention => C;

   type GDExtensionScriptInstanceCall is
     access procedure
       (p_self           : GDExtensionScriptInstanceDataPtr;
        p_method         : GDExtensionConstStringNamePtr;
        p_args           : access constant GDExtensionConstVariantPtr;
        p_argument_count : GDExtensionInt;
        r_return         : GDExtensionVariantPtr;
        r_error          : access GDExtensionCallError)
     with Convention => C;

   --  Deprecated since 4.2.
   type GDExtensionScriptInstanceNotification is
     access procedure
       (p_instance : GDExtensionScriptInstanceDataPtr;
        p_what     : Interfaces.Integer_32)
     with Convention => C;

   type GDExtensionScriptInstanceNotification2 is
     access procedure
       (p_instance : GDExtensionScriptInstanceDataPtr;
        p_what     : Interfaces.Integer_32;
        p_reversed : GDExtensionBool)
     with Convention => C;

   type GDExtensionScriptInstanceToString is
     access procedure
       (p_instance : GDExtensionScriptInstanceDataPtr;
        r_is_valid : access GDExtensionBool;
        r_out      : GDExtensionStringPtr)
     with Convention => C;

   type GDExtensionScriptInstanceRefCountIncremented is
     access procedure
       (p_instance : GDExtensionScriptInstanceDataPtr)
     with Convention => C;

   type GDExtensionScriptInstanceRefCountDecremented is
     access function
       (p_instance : GDExtensionScriptInstanceDataPtr)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionScriptInstanceGetScript is
     access function
       (p_instance : GDExtensionScriptInstanceDataPtr)
       return GDExtensionObjectPtr
     with Convention => C;

   type GDExtensionScriptInstanceIsPlaceholder is
     access function
       (p_instance : GDExtensionScriptInstanceDataPtr)
       return GDExtensionBool
     with Convention => C;

   type GDExtensionScriptLanguagePtr is new System.Address;

   type GDExtensionScriptInstanceGetLanguage is
     access function
       (p_instance : GDExtensionScriptInstanceDataPtr)
       return GDExtensionScriptLanguagePtr
     with Convention => C;

   type GDExtensionScriptInstanceFree is
     access procedure
       (p_instance : GDExtensionScriptInstanceDataPtr)
     with Convention => C;

   --  Pointer to ScriptInstance.
   type GDExtensionScriptInstancePtr is new System.Address;

   --  Deprecated since 4.2.
   type GDExtensionScriptInstanceInfo is record
      set_func                  : GDExtensionScriptInstanceSet;
      get_func                  : GDExtensionScriptInstanceGet;
      get_property_list_func    : GDExtensionScriptInstanceGetPropertyList;
      free_property_list_func   : GDExtensionScriptInstanceFreePropertyList;
      property_can_revert_func  : GDExtensionScriptInstancePropertyCanRevert;
      property_get_revert_func  : GDExtensionScriptInstancePropertyGetRevert;
      get_owner_func            : GDExtensionScriptInstanceGetOwner;
      get_property_state_func   : GDExtensionScriptInstanceGetPropertyState;
      get_method_list_func      : GDExtensionScriptInstanceGetMethodList;
      free_method_list_func     : GDExtensionScriptInstanceFreeMethodList;
      get_property_type_func    : GDExtensionScriptInstanceGetPropertyType;
      has_method_func           : GDExtensionScriptInstanceHasMethod;
      call_func                 : GDExtensionScriptInstanceCall;
      notification_func         : GDExtensionScriptInstanceNotification;
      to_string_func            : GDExtensionScriptInstanceToString;
      refcount_incremented_func : GDExtensionScriptInstanceRefCountIncremented;
      refcount_decremented_func : GDExtensionScriptInstanceRefCountDecremented;
      get_script_func           : GDExtensionScriptInstanceGetScript;
      is_placeholder_func       : GDExtensionScriptInstanceIsPlaceholder;
      set_fallback_func         : GDExtensionScriptInstanceSet;
      get_fallback_func         : GDExtensionScriptInstanceGet;
      get_language_func         : GDExtensionScriptInstanceGetLanguage;
      free_func                 : GDExtensionScriptInstanceFree;
   end record
     with Convention => C;

   --  Deprecated since 4.3.
   type GDExtensionScriptInstanceInfo2 is record
      set_func                  : GDExtensionScriptInstanceSet;
      get_func                  : GDExtensionScriptInstanceGet;
      get_property_list_func    : GDExtensionScriptInstanceGetPropertyList;
      free_property_list_func   : GDExtensionScriptInstanceFreePropertyList;
      --  Optional. Set to NULL for the default behavior.
      get_class_category_func   : GDExtensionScriptInstanceGetClassCategory;
      property_can_revert_func  : GDExtensionScriptInstancePropertyCanRevert;
      property_get_revert_func  : GDExtensionScriptInstancePropertyGetRevert;
      get_owner_func            : GDExtensionScriptInstanceGetOwner;
      get_property_state_func   : GDExtensionScriptInstanceGetPropertyState;
      get_method_list_func      : GDExtensionScriptInstanceGetMethodList;
      free_method_list_func     : GDExtensionScriptInstanceFreeMethodList;
      get_property_type_func    : GDExtensionScriptInstanceGetPropertyType;
      validate_property_func    : GDExtensionScriptInstanceValidateProperty;
      has_method_func           : GDExtensionScriptInstanceHasMethod;
      call_func                 : GDExtensionScriptInstanceCall;
      notification_func         : GDExtensionScriptInstanceNotification2;
      to_string_func            : GDExtensionScriptInstanceToString;
      refcount_incremented_func : GDExtensionScriptInstanceRefCountIncremented;
      refcount_decremented_func : GDExtensionScriptInstanceRefCountDecremented;
      get_script_func           : GDExtensionScriptInstanceGetScript;
      is_placeholder_func       : GDExtensionScriptInstanceIsPlaceholder;
      set_fallback_func         : GDExtensionScriptInstanceSet;
      get_fallback_func         : GDExtensionScriptInstanceGet;
      get_language_func         : GDExtensionScriptInstanceGetLanguage;
      free_func                 : GDExtensionScriptInstanceFree;
   end record
     with Convention => C;

   type GDExtensionScriptInstanceInfo3 is record
      set_func                       : GDExtensionScriptInstanceSet;
      get_func                       : GDExtensionScriptInstanceGet;
      get_property_list_func         : GDExtensionScriptInstanceGetPropertyList;
      free_property_list_func        : GDExtensionScriptInstanceFreePropertyList2;
      --  Optional. Set to NULL for the default behavior.
      get_class_category_func        : GDExtensionScriptInstanceGetClassCategory;
      property_can_revert_func       : GDExtensionScriptInstancePropertyCanRevert;
      property_get_revert_func       : GDExtensionScriptInstancePropertyGetRevert;
      get_owner_func                 : GDExtensionScriptInstanceGetOwner;
      get_property_state_func        : GDExtensionScriptInstanceGetPropertyState;
      get_method_list_func           : GDExtensionScriptInstanceGetMethodList;
      free_method_list_func          : GDExtensionScriptInstanceFreeMethodList2;
      get_property_type_func         : GDExtensionScriptInstanceGetPropertyType;
      validate_property_func         : GDExtensionScriptInstanceValidateProperty;
      has_method_func                : GDExtensionScriptInstanceHasMethod;
      get_method_argument_count_func : GDExtensionScriptInstanceGetMethodArgumentCount;
      call_func                      : GDExtensionScriptInstanceCall;
      notification_func              : GDExtensionScriptInstanceNotification2;
      to_string_func                 : GDExtensionScriptInstanceToString;
      refcount_incremented_func      : GDExtensionScriptInstanceRefCountIncremented;
      refcount_decremented_func      : GDExtensionScriptInstanceRefCountDecremented;
      get_script_func                : GDExtensionScriptInstanceGetScript;
      is_placeholder_func            : GDExtensionScriptInstanceIsPlaceholder;
      set_fallback_func              : GDExtensionScriptInstanceSet;
      get_fallback_func              : GDExtensionScriptInstanceGet;
      get_language_func              : GDExtensionScriptInstanceGetLanguage;
      free_func                      : GDExtensionScriptInstanceFree;
   end record
     with Convention => C;

   type GDExtensionWorkerThreadPoolGroupTask is
     access procedure
       (Arg_1 : System.Address;
        Arg_2 : Interfaces.Unsigned_32)
     with Convention => C;

   type GDExtensionWorkerThreadPoolTask is
     access procedure
       (Arg_1 : System.Address)
     with Convention => C;

   type GDExtensionInitializationLevel is new Interfaces.C.int;
   GDEXTENSION_INITIALIZATION_CORE      : constant GDExtensionInitializationLevel := 0;
   GDEXTENSION_INITIALIZATION_SERVERS   : constant GDExtensionInitializationLevel := 1;
   GDEXTENSION_INITIALIZATION_SCENE     : constant GDExtensionInitializationLevel := 2;
   GDEXTENSION_INITIALIZATION_EDITOR    : constant GDExtensionInitializationLevel := 3;
   GDEXTENSION_MAX_INITIALIZATION_LEVEL : constant GDExtensionInitializationLevel := 4;

   type GDExtensionInitializeCallback is
     access procedure
       (p_userdata : System.Address;
        p_level    : GDExtensionInitializationLevel)
     with Convention => C;

   type GDExtensionDeinitializeCallback is
     access procedure
       (p_userdata : System.Address;
        p_level    : GDExtensionInitializationLevel)
     with Convention => C;

   type GDExtensionInitialization is record
      --  Minimum initialization level required.
      --  If Core or Servers, the extension needs editor or game restart to take effect
      minimum_initialization_level : GDExtensionInitializationLevel;
      --  Up to the user to supply when initializing
      userdata                     : System.Address;
      --  This function will be called multiple times for each initialization level.
      initialize                   : GDExtensionInitializeCallback;
      deinitialize                 : GDExtensionDeinitializeCallback;
   end record
     with Convention => C;

   type GDExtensionInterfaceFunctionPtr is
     access procedure
     with Convention => C;

   type GDExtensionInterfaceGetProcAddress is
     access function
       (p_function_name : Interfaces.C.Strings.chars_ptr)
       return GDExtensionInterfaceFunctionPtr
     with Convention => C;

   --  Each GDExtension should define a C function that matches the signature of
   --  GDExtensionInitializationFunction,
   --  and export it so that it can be loaded via dlopen() or equivalent for the given platform.
   --
   --  For example:
   --
   --    GDExtensionBool my_extension_init(GDExtensionInterfaceGetProcAddress p_get_proc_address, GDExtensionClassLibrar
   --  yPtr p_library, GDExtensionInitialization *r_initialization);
   --
   --  This function's name must be specified as the 'entry_symbol' in the .gdextension file.
   --
   --  This makes it the entry point of the GDExtension and will be called on initialization.
   --
   --  The GDExtension can then modify the r_initialization structure, setting the minimum initialization level,
   --  and providing pointers to functions that will be called at various stages of initialization/shutdown.
   --
   --  The rest of the GDExtension's interface to Godot consists of function pointers that can be loaded
   --  by calling p_get_proc_address("...") with the name of the function.
   --
   --  For example:
   --
   --    GDExtensionInterfaceGetGodotVersion get_godot_version = (GDExtensionInterfaceGetGodotVersion)p_get_proc_address
   --  ("get_godot_version");
   --
   --  (Note that snippet may cause "cast between incompatible function types" on some compilers, you can
   --  silence this by adding an intermediary `void*` cast.)
   --
   --  You can then call it like a normal function:
   --
   --    GDExtensionGodotVersion godot_version;
   --    get_godot_version(&godot_version);
   --    printf("Godot v%d.%d.%d\n", godot_version.major, godot_version.minor, godot_version.patch);
   --
   --  All of these interface functions are described below, together with the name that's used to load it,
   --  and the function pointer typedef that shows its signature.
   type GDExtensionInitializationFunction is
     access function
       (p_get_proc_address : GDExtensionInterfaceGetProcAddress;
        p_library          : GDExtensionClassLibraryPtr;
        r_initialization   : access GDExtensionInitialization)
       return GDExtensionBool
     with Convention => C;

   --  Deprecated since 4.5.
   type GDExtensionGodotVersion is record
      major  : Interfaces.Unsigned_32;
      minor  : Interfaces.Unsigned_32;
      patch  : Interfaces.Unsigned_32;
      string : Interfaces.C.Strings.chars_ptr;
   end record
     with Convention => C;

   type GDExtensionGodotVersion2 is record
      major     : Interfaces.Unsigned_32;
      minor     : Interfaces.Unsigned_32;
      patch     : Interfaces.Unsigned_32;
      --  Full version encoded as hexadecimal with one byte (2 hex digits) per number (e.g. for "3.1.12" it
      --  would be 0x03010C)
      hex       : Interfaces.Unsigned_32;
      --  (e.g. "stable", "beta", "rc1", "rc2")
      status    : Interfaces.C.Strings.chars_ptr;
      --  (e.g. "custom_build")
      build     : Interfaces.C.Strings.chars_ptr;
      --  Full Git commit hash.
      hash      : Interfaces.C.Strings.chars_ptr;
      --  Git commit date UNIX timestamp in seconds, or 0 if unavailable.
      timestamp : Interfaces.Unsigned_64;
      --  (e.g. "Godot v3.1.4.stable.official.mono")
      string    : Interfaces.C.Strings.chars_ptr;
   end record
     with Convention => C;

   --  Called when starting the main loop.
   type GDExtensionMainLoopStartupCallback is
     access procedure
     with Convention => C;

   --  Called when shutting down the main loop.
   type GDExtensionMainLoopShutdownCallback is
     access procedure
     with Convention => C;

   --  Called for every frame iteration of the main loop.
   type GDExtensionMainLoopFrameCallback is
     access procedure
     with Convention => C;

   type GDExtensionMainLoopCallbacks is record
      --  Will be called after Godot is started and is fully initialized.
      startup_func  : GDExtensionMainLoopStartupCallback;
      --  Will be called before Godot is shutdown when it is still fully initialized.
      shutdown_func : GDExtensionMainLoopShutdownCallback;
      --  Will be called for each process frame. This will run after all `_process()` methods on Node, and
      --  before `ScriptServer::frame()`.
      --  This is intended to be the equivalent of `ScriptLanguage::frame()` for GDExtension language bindings
      --  that don't use the script API.
      frame_func    : GDExtensionMainLoopFrameCallback;
   end record
     with Convention => C;

   ----------------------------------------------------------------------
   --  Interface functions
   ----------------------------------------------------------------------

   --  Gets the Godot version that the GDExtension was loaded into.
   --  r_godot_version: A pointer to the structure to write the version information into.
   --  Since 4.5.
   type GDExtensionInterfaceGetGodotVersion2 is
     access procedure
       (r_godot_version : access GDExtensionGodotVersion2)
     with Convention => C;
   get_godot_version2 : GDExtensionInterfaceGetGodotVersion2;

   --  Allocates memory.
   --  p_bytes: The amount of memory to allocate in bytes.
   --  p_pad_align: If true, the returned memory will have prepadding of at least 8 bytes.
   --  Returns: A pointer to the allocated memory, or NULL if unsuccessful.
   --  Since 4.6.
   type GDExtensionInterfaceMemAlloc2 is
     access function
       (p_bytes     : Interfaces.C.size_t;
        p_pad_align : GDExtensionBool)
       return System.Address
     with Convention => C;
   mem_alloc2 : GDExtensionInterfaceMemAlloc2;

   --  Reallocates memory.
   --  p_ptr: A pointer to the previously allocated memory.
   --  p_bytes: The number of bytes to resize the memory block to.
   --  p_pad_align: If true, the returned memory will have prepadding of at least 8 bytes.
   --  Returns: A pointer to the allocated memory, or NULL if unsuccessful.
   --  Since 4.6.
   type GDExtensionInterfaceMemRealloc2 is
     access function
       (p_ptr       : System.Address;
        p_bytes     : Interfaces.C.size_t;
        p_pad_align : GDExtensionBool)
       return System.Address
     with Convention => C;
   mem_realloc2 : GDExtensionInterfaceMemRealloc2;

   --  Frees memory.
   --  p_ptr: A pointer to the previously allocated memory.
   --  p_pad_align: If true, the given memory was allocated with prepadding.
   --  Since 4.6.
   type GDExtensionInterfaceMemFree2 is
     access procedure
       (p_ptr       : System.Address;
        p_pad_align : GDExtensionBool)
     with Convention => C;
   mem_free2 : GDExtensionInterfaceMemFree2;

   --  Logs an error to Godot's built-in debugger and to the OS terminal.
   --  p_description: The code triggering the error.
   --  p_function: The function name where the error occurred.
   --  p_file: The file where the error occurred.
   --  p_line: The line where the error occurred.
   --  p_editor_notify: Whether or not to notify the editor.
   --  Since 4.1.
   type GDExtensionInterfacePrintError is
     access procedure
       (p_description   : Interfaces.C.Strings.chars_ptr;
        p_function      : Interfaces.C.Strings.chars_ptr;
        p_file          : Interfaces.C.Strings.chars_ptr;
        p_line          : Interfaces.Integer_32;
        p_editor_notify : GDExtensionBool)
     with Convention => C;
   print_error : GDExtensionInterfacePrintError;

   --  Logs an error with a message to Godot's built-in debugger and to the OS terminal.
   --  p_description: The code triggering the error.
   --  p_message: The message to show along with the error.
   --  p_function: The function name where the error occurred.
   --  p_file: The file where the error occurred.
   --  p_line: The line where the error occurred.
   --  p_editor_notify: Whether or not to notify the editor.
   --  Since 4.1.
   type GDExtensionInterfacePrintErrorWithMessage is
     access procedure
       (p_description   : Interfaces.C.Strings.chars_ptr;
        p_message       : Interfaces.C.Strings.chars_ptr;
        p_function      : Interfaces.C.Strings.chars_ptr;
        p_file          : Interfaces.C.Strings.chars_ptr;
        p_line          : Interfaces.Integer_32;
        p_editor_notify : GDExtensionBool)
     with Convention => C;
   print_error_with_message : GDExtensionInterfacePrintErrorWithMessage;

   --  Logs a warning to Godot's built-in debugger and to the OS terminal.
   --  p_description: The code triggering the warning.
   --  p_function: The function name where the warning occurred.
   --  p_file: The file where the warning occurred.
   --  p_line: The line where the warning occurred.
   --  p_editor_notify: Whether or not to notify the editor.
   --  Since 4.1.
   type GDExtensionInterfacePrintWarning is
     access procedure
       (p_description   : Interfaces.C.Strings.chars_ptr;
        p_function      : Interfaces.C.Strings.chars_ptr;
        p_file          : Interfaces.C.Strings.chars_ptr;
        p_line          : Interfaces.Integer_32;
        p_editor_notify : GDExtensionBool)
     with Convention => C;
   print_warning : GDExtensionInterfacePrintWarning;

   --  Logs a warning with a message to Godot's built-in debugger and to the OS terminal.
   --  p_description: The code triggering the warning.
   --  p_message: The message to show along with the warning.
   --  p_function: The function name where the warning occurred.
   --  p_file: The file where the warning occurred.
   --  p_line: The line where the warning occurred.
   --  p_editor_notify: Whether or not to notify the editor.
   --  Since 4.1.
   type GDExtensionInterfacePrintWarningWithMessage is
     access procedure
       (p_description   : Interfaces.C.Strings.chars_ptr;
        p_message       : Interfaces.C.Strings.chars_ptr;
        p_function      : Interfaces.C.Strings.chars_ptr;
        p_file          : Interfaces.C.Strings.chars_ptr;
        p_line          : Interfaces.Integer_32;
        p_editor_notify : GDExtensionBool)
     with Convention => C;
   print_warning_with_message : GDExtensionInterfacePrintWarningWithMessage;

   --  Logs a script error to Godot's built-in debugger and to the OS terminal.
   --  p_description: The code triggering the error.
   --  p_function: The function name where the error occurred.
   --  p_file: The file where the error occurred.
   --  p_line: The line where the error occurred.
   --  p_editor_notify: Whether or not to notify the editor.
   --  Since 4.1.
   type GDExtensionInterfacePrintScriptError is
     access procedure
       (p_description   : Interfaces.C.Strings.chars_ptr;
        p_function      : Interfaces.C.Strings.chars_ptr;
        p_file          : Interfaces.C.Strings.chars_ptr;
        p_line          : Interfaces.Integer_32;
        p_editor_notify : GDExtensionBool)
     with Convention => C;
   print_script_error : GDExtensionInterfacePrintScriptError;

   --  Logs a script error with a message to Godot's built-in debugger and to the OS terminal.
   --  p_description: The code triggering the error.
   --  p_message: The message to show along with the error.
   --  p_function: The function name where the error occurred.
   --  p_file: The file where the error occurred.
   --  p_line: The line where the error occurred.
   --  p_editor_notify: Whether or not to notify the editor.
   --  Since 4.1.
   type GDExtensionInterfacePrintScriptErrorWithMessage is
     access procedure
       (p_description   : Interfaces.C.Strings.chars_ptr;
        p_message       : Interfaces.C.Strings.chars_ptr;
        p_function      : Interfaces.C.Strings.chars_ptr;
        p_file          : Interfaces.C.Strings.chars_ptr;
        p_line          : Interfaces.Integer_32;
        p_editor_notify : GDExtensionBool)
     with Convention => C;
   print_script_error_with_message : GDExtensionInterfacePrintScriptErrorWithMessage;

   --  Gets the size of a native struct (ex. ObjectID) in bytes.
   --  p_name: A pointer to a StringName identifying the struct name.
   --  Returns: The size in bytes.
   --  Since 4.1.
   type GDExtensionInterfaceGetNativeStructSize is
     access function
       (p_name : GDExtensionConstStringNamePtr)
       return Interfaces.Unsigned_64
     with Convention => C;
   get_native_struct_size : GDExtensionInterfaceGetNativeStructSize;

   --  Copies one Variant into a another.
   --  r_dest: A pointer to the destination Variant.
   --  p_src: A pointer to the source Variant.
   --  Since 4.1.
   type GDExtensionInterfaceVariantNewCopy is
     access procedure
       (r_dest : GDExtensionUninitializedVariantPtr;
        p_src  : GDExtensionConstVariantPtr)
     with Convention => C;
   variant_new_copy : GDExtensionInterfaceVariantNewCopy;

   --  Creates a new Variant containing nil.
   --  r_dest: A pointer to the destination Variant.
   --  Since 4.1.
   type GDExtensionInterfaceVariantNewNil is
     access procedure
       (r_dest : GDExtensionUninitializedVariantPtr)
     with Convention => C;
   variant_new_nil : GDExtensionInterfaceVariantNewNil;

   --  Destroys a Variant.
   --  p_self: A pointer to the Variant to destroy.
   --  Since 4.1.
   type GDExtensionInterfaceVariantDestroy is
     access procedure
       (p_self : GDExtensionVariantPtr)
     with Convention => C;
   variant_destroy : GDExtensionInterfaceVariantDestroy;

   --  Calls a method on a Variant.
   --  p_self: A pointer to the Variant.
   --  p_method: A pointer to a StringName identifying the method.
   --  p_args: A pointer to a C array of Variant.
   --  p_argument_count: The number of arguments.
   --  r_return: A pointer a Variant which will be assigned the return value.
   --  r_error: A pointer the structure which will hold error information.
   --  Since 4.1.
   type GDExtensionInterfaceVariantCall is
     access procedure
       (p_self           : GDExtensionVariantPtr;
        p_method         : GDExtensionConstStringNamePtr;
        p_args           : access constant GDExtensionConstVariantPtr;
        p_argument_count : GDExtensionInt;
        r_return         : GDExtensionUninitializedVariantPtr;
        r_error          : access GDExtensionCallError)
     with Convention => C;
   variant_call : GDExtensionInterfaceVariantCall;

   --  Calls a static method on a Variant.
   --  p_type: The variant type.
   --  p_method: A pointer to a StringName identifying the method.
   --  p_args: A pointer to a C array of Variant.
   --  p_argument_count: The number of arguments.
   --  r_return: A pointer a Variant which will be assigned the return value.
   --  r_error: A pointer the structure which will be updated with error information.
   --  Since 4.1.
   type GDExtensionInterfaceVariantCallStatic is
     access procedure
       (p_type           : GDExtensionVariantType;
        p_method         : GDExtensionConstStringNamePtr;
        p_args           : access constant GDExtensionConstVariantPtr;
        p_argument_count : GDExtensionInt;
        r_return         : GDExtensionUninitializedVariantPtr;
        r_error          : access GDExtensionCallError)
     with Convention => C;
   variant_call_static : GDExtensionInterfaceVariantCallStatic;

   --  Evaluate an operator on two Variants.
   --  p_op: The operator to evaluate.
   --  p_a: The first Variant.
   --  p_b: The second Variant.
   --  r_return: A pointer a Variant which will be assigned the return value.
   --  r_valid: A pointer to a boolean which will be set to false if the operation is invalid.
   --  Since 4.1.
   type GDExtensionInterfaceVariantEvaluate is
     access procedure
       (p_op     : GDExtensionVariantOperator;
        p_a      : GDExtensionConstVariantPtr;
        p_b      : GDExtensionConstVariantPtr;
        r_return : GDExtensionUninitializedVariantPtr;
        r_valid  : access GDExtensionBool)
     with Convention => C;
   variant_evaluate : GDExtensionInterfaceVariantEvaluate;

   --  Sets a key on a Variant to a value.
   --  p_self: A pointer to the Variant.
   --  p_key: A pointer to a Variant representing the key.
   --  p_value: A pointer to a Variant representing the value.
   --  r_valid: A pointer to a boolean which will be set to false if the operation is invalid.
   --  Since 4.1.
   type GDExtensionInterfaceVariantSet is
     access procedure
       (p_self  : GDExtensionVariantPtr;
        p_key   : GDExtensionConstVariantPtr;
        p_value : GDExtensionConstVariantPtr;
        r_valid : access GDExtensionBool)
     with Convention => C;
   variant_set : GDExtensionInterfaceVariantSet;

   --  Sets a named key on a Variant to a value.
   --  p_self: A pointer to the Variant.
   --  p_key: A pointer to a StringName representing the key.
   --  p_value: A pointer to a Variant representing the value.
   --  r_valid: A pointer to a boolean which will be set to false if the operation is invalid.
   --  Since 4.1.
   type GDExtensionInterfaceVariantSetNamed is
     access procedure
       (p_self  : GDExtensionVariantPtr;
        p_key   : GDExtensionConstStringNamePtr;
        p_value : GDExtensionConstVariantPtr;
        r_valid : access GDExtensionBool)
     with Convention => C;
   variant_set_named : GDExtensionInterfaceVariantSetNamed;

   --  Sets a keyed property on a Variant to a value.
   --  p_self: A pointer to the Variant.
   --  p_key: A pointer to a Variant representing the key.
   --  p_value: A pointer to a Variant representing the value.
   --  r_valid: A pointer to a boolean which will be set to false if the operation is invalid.
   --  Since 4.1.
   type GDExtensionInterfaceVariantSetKeyed is
     access procedure
       (p_self  : GDExtensionVariantPtr;
        p_key   : GDExtensionConstVariantPtr;
        p_value : GDExtensionConstVariantPtr;
        r_valid : access GDExtensionBool)
     with Convention => C;
   variant_set_keyed : GDExtensionInterfaceVariantSetKeyed;

   --  Sets an index on a Variant to a value.
   --  p_self: A pointer to the Variant.
   --  p_index: The index.
   --  p_value: A pointer to a Variant representing the value.
   --  r_valid: A pointer to a boolean which will be set to false if the operation is invalid.
   --  r_oob: A pointer to a boolean which will be set to true if the index is out of bounds.
   --  Since 4.1.
   type GDExtensionInterfaceVariantSetIndexed is
     access procedure
       (p_self  : GDExtensionVariantPtr;
        p_index : GDExtensionInt;
        p_value : GDExtensionConstVariantPtr;
        r_valid : access GDExtensionBool;
        r_oob   : access GDExtensionBool)
     with Convention => C;
   variant_set_indexed : GDExtensionInterfaceVariantSetIndexed;

   --  Gets the value of a key from a Variant.
   --  p_self: A pointer to the Variant.
   --  p_key: A pointer to a Variant representing the key.
   --  r_ret: A pointer to a Variant which will be assigned the value.
   --  r_valid: A pointer to a boolean which will be set to false if the operation is invalid.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGet is
     access procedure
       (p_self  : GDExtensionConstVariantPtr;
        p_key   : GDExtensionConstVariantPtr;
        r_ret   : GDExtensionUninitializedVariantPtr;
        r_valid : access GDExtensionBool)
     with Convention => C;
   variant_get : GDExtensionInterfaceVariantGet;

   --  Gets the value of a named key from a Variant.
   --  p_self: A pointer to the Variant.
   --  p_key: A pointer to a StringName representing the key.
   --  r_ret: A pointer to a Variant which will be assigned the value.
   --  r_valid: A pointer to a boolean which will be set to false if the operation is invalid.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetNamed is
     access procedure
       (p_self  : GDExtensionConstVariantPtr;
        p_key   : GDExtensionConstStringNamePtr;
        r_ret   : GDExtensionUninitializedVariantPtr;
        r_valid : access GDExtensionBool)
     with Convention => C;
   variant_get_named : GDExtensionInterfaceVariantGetNamed;

   --  Gets the value of a keyed property from a Variant.
   --  p_self: A pointer to the Variant.
   --  p_key: A pointer to a Variant representing the key.
   --  r_ret: A pointer to a Variant which will be assigned the value.
   --  r_valid: A pointer to a boolean which will be set to false if the operation is invalid.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetKeyed is
     access procedure
       (p_self  : GDExtensionConstVariantPtr;
        p_key   : GDExtensionConstVariantPtr;
        r_ret   : GDExtensionUninitializedVariantPtr;
        r_valid : access GDExtensionBool)
     with Convention => C;
   variant_get_keyed : GDExtensionInterfaceVariantGetKeyed;

   --  Gets the value of an index from a Variant.
   --  p_self: A pointer to the Variant.
   --  p_index: The index.
   --  r_ret: A pointer to a Variant which will be assigned the value.
   --  r_valid: A pointer to a boolean which will be set to false if the operation is invalid.
   --  r_oob: A pointer to a boolean which will be set to true if the index is out of bounds.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetIndexed is
     access procedure
       (p_self  : GDExtensionConstVariantPtr;
        p_index : GDExtensionInt;
        r_ret   : GDExtensionUninitializedVariantPtr;
        r_valid : access GDExtensionBool;
        r_oob   : access GDExtensionBool)
     with Convention => C;
   variant_get_indexed : GDExtensionInterfaceVariantGetIndexed;

   --  Initializes an iterator over a Variant.
   --  p_self: A pointer to the Variant.
   --  r_iter: A pointer to a Variant which will be assigned the iterator.
   --  r_valid: A pointer to a boolean which will be set to false if the operation is invalid.
   --  Returns: true if the operation is valid; otherwise false.
   --  Since 4.1.
   type GDExtensionInterfaceVariantIterInit is
     access function
       (p_self  : GDExtensionConstVariantPtr;
        r_iter  : GDExtensionUninitializedVariantPtr;
        r_valid : access GDExtensionBool)
       return GDExtensionBool
     with Convention => C;
   variant_iter_init : GDExtensionInterfaceVariantIterInit;

   --  Gets the next value for an iterator over a Variant.
   --  p_self: A pointer to the Variant.
   --  r_iter: A pointer to a Variant which will be assigned the iterator.
   --  r_valid: A pointer to a boolean which will be set to false if the operation is invalid.
   --  Returns: true if the operation is valid; otherwise false.
   --  Since 4.1.
   type GDExtensionInterfaceVariantIterNext is
     access function
       (p_self  : GDExtensionConstVariantPtr;
        r_iter  : GDExtensionVariantPtr;
        r_valid : access GDExtensionBool)
       return GDExtensionBool
     with Convention => C;
   variant_iter_next : GDExtensionInterfaceVariantIterNext;

   --  Gets the next value for an iterator over a Variant.
   --  p_self: A pointer to the Variant.
   --  r_iter: A pointer to a Variant which will be assigned the iterator.
   --  r_ret: A pointer to a Variant which will be assigned false if the operation is invalid.
   --  r_valid: A pointer to a boolean which will be set to false if the operation is invalid.
   --  Since 4.1.
   type GDExtensionInterfaceVariantIterGet is
     access procedure
       (p_self  : GDExtensionConstVariantPtr;
        r_iter  : GDExtensionVariantPtr;
        r_ret   : GDExtensionUninitializedVariantPtr;
        r_valid : access GDExtensionBool)
     with Convention => C;
   variant_iter_get : GDExtensionInterfaceVariantIterGet;

   --  Gets the hash of a Variant.
   --  p_self: A pointer to the Variant.
   --  Returns: The hash value.
   --  Since 4.1.
   type GDExtensionInterfaceVariantHash is
     access function
       (p_self : GDExtensionConstVariantPtr)
       return GDExtensionInt
     with Convention => C;
   variant_hash : GDExtensionInterfaceVariantHash;

   --  Gets the recursive hash of a Variant.
   --  p_self: A pointer to the Variant.
   --  p_recursion_count: The number of recursive loops so far.
   --  Returns: The hash value.
   --  Since 4.1.
   type GDExtensionInterfaceVariantRecursiveHash is
     access function
       (p_self            : GDExtensionConstVariantPtr;
        p_recursion_count : GDExtensionInt)
       return GDExtensionInt
     with Convention => C;
   variant_recursive_hash : GDExtensionInterfaceVariantRecursiveHash;

   --  Compares two Variants by their hash.
   --  p_self: A pointer to the Variant.
   --  p_other: A pointer to the other Variant to compare it to.
   --  Returns: The hash value.
   --  Since 4.1.
   type GDExtensionInterfaceVariantHashCompare is
     access function
       (p_self  : GDExtensionConstVariantPtr;
        p_other : GDExtensionConstVariantPtr)
       return GDExtensionBool
     with Convention => C;
   variant_hash_compare : GDExtensionInterfaceVariantHashCompare;

   --  Converts a Variant to a boolean.
   --  p_self: A pointer to the Variant.
   --  Returns: The boolean value of the Variant.
   --  Since 4.1.
   type GDExtensionInterfaceVariantBooleanize is
     access function
       (p_self : GDExtensionConstVariantPtr)
       return GDExtensionBool
     with Convention => C;
   variant_booleanize : GDExtensionInterfaceVariantBooleanize;

   --  Duplicates a Variant.
   --  p_self: A pointer to the Variant.
   --  r_ret: A pointer to a Variant to store the duplicated value.
   --  p_deep: Whether or not to duplicate deeply (when supported by the Variant type).
   --  Since 4.1.
   type GDExtensionInterfaceVariantDuplicate is
     access procedure
       (p_self : GDExtensionConstVariantPtr;
        r_ret  : GDExtensionVariantPtr;
        p_deep : GDExtensionBool)
     with Convention => C;
   variant_duplicate : GDExtensionInterfaceVariantDuplicate;

   --  Converts a Variant to a string.
   --  p_self: A pointer to the Variant.
   --  r_ret: A pointer to a String to store the resulting value.
   --  Since 4.1.
   type GDExtensionInterfaceVariantStringify is
     access procedure
       (p_self : GDExtensionConstVariantPtr;
        r_ret  : GDExtensionStringPtr)
     with Convention => C;
   variant_stringify : GDExtensionInterfaceVariantStringify;

   --  Gets the type of a Variant.
   --  p_self: A pointer to the Variant.
   --  Returns: The variant type.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetType is
     access function
       (p_self : GDExtensionConstVariantPtr)
       return GDExtensionVariantType
     with Convention => C;
   variant_get_type : GDExtensionInterfaceVariantGetType;

   --  Checks if a Variant has the given method.
   --  p_self: A pointer to the Variant.
   --  p_method: A pointer to a StringName with the method name.
   --  Returns: true if the variant has the given method; otherwise false.
   --  Since 4.1.
   type GDExtensionInterfaceVariantHasMethod is
     access function
       (p_self   : GDExtensionConstVariantPtr;
        p_method : GDExtensionConstStringNamePtr)
       return GDExtensionBool
     with Convention => C;
   variant_has_method : GDExtensionInterfaceVariantHasMethod;

   --  Checks if a type of Variant has the given member.
   --  p_type: The Variant type.
   --  p_member: A pointer to a StringName with the member name.
   --  Returns: true if the variant has the given method; otherwise false.
   --  Since 4.1.
   type GDExtensionInterfaceVariantHasMember is
     access function
       (p_type   : GDExtensionVariantType;
        p_member : GDExtensionConstStringNamePtr)
       return GDExtensionBool
     with Convention => C;
   variant_has_member : GDExtensionInterfaceVariantHasMember;

   --  Checks if a Variant has a key.
   --  p_self: A pointer to the Variant.
   --  p_key: A pointer to a Variant representing the key.
   --  r_valid: A pointer to a boolean which will be set to false if the key doesn't exist.
   --  Returns: true if the key exists; otherwise false.
   --  Since 4.1.
   type GDExtensionInterfaceVariantHasKey is
     access function
       (p_self  : GDExtensionConstVariantPtr;
        p_key   : GDExtensionConstVariantPtr;
        r_valid : access GDExtensionBool)
       return GDExtensionBool
     with Convention => C;
   variant_has_key : GDExtensionInterfaceVariantHasKey;

   --  Gets the object instance ID from a variant of type GDEXTENSION_VARIANT_TYPE_OBJECT.
   --  If the variant isn't of type GDEXTENSION_VARIANT_TYPE_OBJECT, then zero will be returned.
   --  The instance ID will be returned even if the object is no longer valid - use `object_get_instance_by_id()`
   --  to check if the object is still valid.
   --  p_self: A pointer to the Variant.
   --  Returns: The instance ID for the contained object.
   --  Since 4.4.
   type GDExtensionInterfaceVariantGetObjectInstanceId is
     access function
       (p_self : GDExtensionConstVariantPtr)
       return GDObjectInstanceID
     with Convention => C;
   variant_get_object_instance_id : GDExtensionInterfaceVariantGetObjectInstanceId;

   --  Gets the name of a Variant type.
   --  p_type: The Variant type.
   --  r_name: A pointer to a String to store the Variant type name.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetTypeName is
     access procedure
       (p_type : GDExtensionVariantType;
        r_name : GDExtensionUninitializedStringPtr)
     with Convention => C;
   variant_get_type_name : GDExtensionInterfaceVariantGetTypeName;

   --  Gets the Variant type by name.
   --  p_type_name: The variant type name.
   --  Returns: The variant type for the given name; otherwise VARIANT_MAX if name is invalid.
   --  Since 4.7.
   type GDExtensionInterfaceVariantGetTypeByName is
     access function
       (p_type_name : GDExtensionConstStringPtr)
       return GDExtensionVariantType
     with Convention => C;
   variant_get_type_by_name : GDExtensionInterfaceVariantGetTypeByName;

   --  Checks if Variants can be converted from one type to another.
   --  p_from: The Variant type to convert from.
   --  p_to: The Variant type to convert to.
   --  Returns: true if the conversion is possible; otherwise false.
   --  Since 4.1.
   type GDExtensionInterfaceVariantCanConvert is
     access function
       (p_from : GDExtensionVariantType;
        p_to   : GDExtensionVariantType)
       return GDExtensionBool
     with Convention => C;
   variant_can_convert : GDExtensionInterfaceVariantCanConvert;

   --  Checks if Variant can be converted from one type to another using stricter rules.
   --  p_from: The Variant type to convert from.
   --  p_to: The Variant type to convert to.
   --  Returns: true if the conversion is possible; otherwise false.
   --  Since 4.1.
   type GDExtensionInterfaceVariantCanConvertStrict is
     access function
       (p_from : GDExtensionVariantType;
        p_to   : GDExtensionVariantType)
       return GDExtensionBool
     with Convention => C;
   variant_can_convert_strict : GDExtensionInterfaceVariantCanConvertStrict;

   --  Gets a pointer to a function that can create a Variant of the given type from a raw value.
   --  p_type: The Variant type.
   --  Returns: A pointer to a function that can create a Variant of the given type from a raw value.
   --  Since 4.1.
   type GDExtensionInterfaceGetVariantFromTypeConstructor is
     access function
       (p_type : GDExtensionVariantType)
       return GDExtensionVariantFromTypeConstructorFunc
     with Convention => C;
   get_variant_from_type_constructor : GDExtensionInterfaceGetVariantFromTypeConstructor;

   --  Gets a pointer to a function that can get the raw value from a Variant of the given type.
   --  p_type: The Variant type.
   --  Returns: A pointer to a function that can get the raw value from a Variant of the given type.
   --  Since 4.1.
   type GDExtensionInterfaceGetVariantToTypeConstructor is
     access function
       (p_type : GDExtensionVariantType)
       return GDExtensionTypeFromVariantConstructorFunc
     with Convention => C;
   get_variant_to_type_constructor : GDExtensionInterfaceGetVariantToTypeConstructor;

   --  Provides a function pointer for retrieving a pointer to a variant's internal value.
   --  Access to a variant's internal value can be used to modify it in-place, or to retrieve its value without
   --  the overhead of variant conversion functions.
   --  It is recommended to cache the getter for all variant types in a function table to avoid retrieval
   --  overhead upon use.
   --
   --  Each function assumes the variant's type has already been determined and matches the function.
   --  Invoking the function with a variant of a mismatched type has undefined behavior, and may lead to a
   --  segmentation fault.
   --  p_type: The Variant type.
   --  Returns: A pointer to a type-specific function that returns a pointer to the internal value of a variant.
   --  Check the implementation of this function (gdextension_variant_get_ptr_internal_getter) for pointee type
   --  info of each variant type.
   --  Since 4.4.
   type GDExtensionInterfaceVariantGetPtrInternalGetter is
     access function
       (p_type : GDExtensionVariantType)
       return GDExtensionVariantGetInternalPtrFunc
     with Convention => C;
   variant_get_ptr_internal_getter : GDExtensionInterfaceVariantGetPtrInternalGetter;

   --  Gets a pointer to a function that can evaluate the given Variant operator on the given Variant types.
   --  p_operator: The variant operator.
   --  p_type_a: The type of the first Variant.
   --  p_type_b: The type of the second Variant.
   --  Returns: A pointer to a function that can evaluate the given Variant operator on the given Variant types.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetPtrOperatorEvaluator is
     access function
       (p_operator : GDExtensionVariantOperator;
        p_type_a   : GDExtensionVariantType;
        p_type_b   : GDExtensionVariantType)
       return GDExtensionPtrOperatorEvaluator
     with Convention => C;
   variant_get_ptr_operator_evaluator : GDExtensionInterfaceVariantGetPtrOperatorEvaluator;

   --  Gets a pointer to a function that can call a builtin method on a type of Variant.
   --  p_type: The Variant type.
   --  p_method: A pointer to a StringName with the method name.
   --  p_hash: A hash representing the method signature.
   --  Returns: A pointer to a function that can call a builtin method on a type of Variant.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetPtrBuiltinMethod is
     access function
       (p_type   : GDExtensionVariantType;
        p_method : GDExtensionConstStringNamePtr;
        p_hash   : GDExtensionInt)
       return GDExtensionPtrBuiltInMethod
     with Convention => C;
   variant_get_ptr_builtin_method : GDExtensionInterfaceVariantGetPtrBuiltinMethod;

   --  Gets a pointer to a function that can call one of the constructors for a type of Variant.
   --  p_type: The Variant type.
   --  p_constructor: The index of the constructor.
   --  Returns: A pointer to a function that can call one of the constructors for a type of Variant.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetPtrConstructor is
     access function
       (p_type        : GDExtensionVariantType;
        p_constructor : Interfaces.Integer_32)
       return GDExtensionPtrConstructor
     with Convention => C;
   variant_get_ptr_constructor : GDExtensionInterfaceVariantGetPtrConstructor;

   --  Gets a pointer to a function than can call the destructor for a type of Variant.
   --  p_type: The Variant type.
   --  Returns: A pointer to a function than can call the destructor for a type of Variant.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetPtrDestructor is
     access function
       (p_type : GDExtensionVariantType)
       return GDExtensionPtrDestructor
     with Convention => C;
   variant_get_ptr_destructor : GDExtensionInterfaceVariantGetPtrDestructor;

   --  Constructs a Variant of the given type, using the first constructor that matches the given arguments.
   --  p_type: The Variant type.
   --  r_base: A pointer to a Variant to store the constructed value.
   --  p_args: A pointer to a C array of Variant pointers representing the arguments for the constructor.
   --  p_argument_count: The number of arguments to pass to the constructor.
   --  r_error: A pointer the structure which will be updated with error information.
   --  Since 4.1.
   type GDExtensionInterfaceVariantConstruct is
     access procedure
       (p_type           : GDExtensionVariantType;
        r_base           : GDExtensionUninitializedVariantPtr;
        p_args           : access constant GDExtensionConstVariantPtr;
        p_argument_count : Interfaces.Integer_32;
        r_error          : access GDExtensionCallError)
     with Convention => C;
   variant_construct : GDExtensionInterfaceVariantConstruct;

   --  Gets a pointer to a function that can call a member's setter on the given Variant type.
   --  p_type: The Variant type.
   --  p_member: A pointer to a StringName with the member name.
   --  Returns: A pointer to a function that can call a member's setter on the given Variant type.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetPtrSetter is
     access function
       (p_type   : GDExtensionVariantType;
        p_member : GDExtensionConstStringNamePtr)
       return GDExtensionPtrSetter
     with Convention => C;
   variant_get_ptr_setter : GDExtensionInterfaceVariantGetPtrSetter;

   --  Gets a pointer to a function that can call a member's getter on the given Variant type.
   --  p_type: The Variant type.
   --  p_member: A pointer to a StringName with the member name.
   --  Returns: A pointer to a function that can call a member's getter on the given Variant type.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetPtrGetter is
     access function
       (p_type   : GDExtensionVariantType;
        p_member : GDExtensionConstStringNamePtr)
       return GDExtensionPtrGetter
     with Convention => C;
   variant_get_ptr_getter : GDExtensionInterfaceVariantGetPtrGetter;

   --  Gets a pointer to a function that can set an index on the given Variant type.
   --  p_type: The Variant type.
   --  Returns: A pointer to a function that can set an index on the given Variant type.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetPtrIndexedSetter is
     access function
       (p_type : GDExtensionVariantType)
       return GDExtensionPtrIndexedSetter
     with Convention => C;
   variant_get_ptr_indexed_setter : GDExtensionInterfaceVariantGetPtrIndexedSetter;

   --  Gets a pointer to a function that can get an index on the given Variant type.
   --  p_type: The Variant type.
   --  Returns: A pointer to a function that can get an index on the given Variant type.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetPtrIndexedGetter is
     access function
       (p_type : GDExtensionVariantType)
       return GDExtensionPtrIndexedGetter
     with Convention => C;
   variant_get_ptr_indexed_getter : GDExtensionInterfaceVariantGetPtrIndexedGetter;

   --  Gets a pointer to a function that can set a key on the given Variant type.
   --  p_type: The Variant type.
   --  Returns: A pointer to a function that can set a key on the given Variant type.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetPtrKeyedSetter is
     access function
       (p_type : GDExtensionVariantType)
       return GDExtensionPtrKeyedSetter
     with Convention => C;
   variant_get_ptr_keyed_setter : GDExtensionInterfaceVariantGetPtrKeyedSetter;

   --  Gets a pointer to a function that can get a key on the given Variant type.
   --  p_type: The Variant type.
   --  Returns: A pointer to a function that can get a key on the given Variant type.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetPtrKeyedGetter is
     access function
       (p_type : GDExtensionVariantType)
       return GDExtensionPtrKeyedGetter
     with Convention => C;
   variant_get_ptr_keyed_getter : GDExtensionInterfaceVariantGetPtrKeyedGetter;

   --  Gets a pointer to a function that can check a key on the given Variant type.
   --  p_type: The Variant type.
   --  Returns: A pointer to a function that can check a key on the given Variant type.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetPtrKeyedChecker is
     access function
       (p_type : GDExtensionVariantType)
       return GDExtensionPtrKeyedChecker
     with Convention => C;
   variant_get_ptr_keyed_checker : GDExtensionInterfaceVariantGetPtrKeyedChecker;

   --  Gets the value of a constant from the given Variant type.
   --  p_type: The Variant type.
   --  p_constant: A pointer to a StringName with the constant name.
   --  r_ret: A pointer to a Variant to store the value.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetConstantValue is
     access procedure
       (p_type     : GDExtensionVariantType;
        p_constant : GDExtensionConstStringNamePtr;
        r_ret      : GDExtensionUninitializedVariantPtr)
     with Convention => C;
   variant_get_constant_value : GDExtensionInterfaceVariantGetConstantValue;

   --  Gets a pointer to a function that can call a Variant utility function.
   --  p_function: A pointer to a StringName with the function name.
   --  p_hash: A hash representing the function signature.
   --  Returns: A pointer to a function that can call a Variant utility function.
   --  Since 4.1.
   type GDExtensionInterfaceVariantGetPtrUtilityFunction is
     access function
       (p_function : GDExtensionConstStringNamePtr;
        p_hash     : GDExtensionInt)
       return GDExtensionPtrUtilityFunction
     with Convention => C;
   variant_get_ptr_utility_function : GDExtensionInterfaceVariantGetPtrUtilityFunction;

   --  Creates a String from a Latin-1 encoded C string.
   --  r_dest: A pointer to a Variant to hold the newly created String.
   --  p_contents: A pointer to a Latin-1 encoded C string (null terminated).
   --  Since 4.1.
   type GDExtensionInterfaceStringNewWithLatin1Chars is
     access procedure
       (r_dest     : GDExtensionUninitializedStringPtr;
        p_contents : Interfaces.C.Strings.chars_ptr)
     with Convention => C;
   string_new_with_latin1_chars : GDExtensionInterfaceStringNewWithLatin1Chars;

   --  Creates a String from a UTF-8 encoded C string.
   --  r_dest: A pointer to a Variant to hold the newly created String.
   --  p_contents: A pointer to a UTF-8 encoded C string (null terminated).
   --  Since 4.1.
   type GDExtensionInterfaceStringNewWithUtf8Chars is
     access procedure
       (r_dest     : GDExtensionUninitializedStringPtr;
        p_contents : Interfaces.C.Strings.chars_ptr)
     with Convention => C;
   string_new_with_utf8_chars : GDExtensionInterfaceStringNewWithUtf8Chars;

   --  Creates a String from a UTF-16 encoded C string.
   --  r_dest: A pointer to a Variant to hold the newly created String.
   --  p_contents: A pointer to a UTF-16 encoded C string (null terminated).
   --  Since 4.1.
   type GDExtensionInterfaceStringNewWithUtf16Chars is
     access procedure
       (r_dest     : GDExtensionUninitializedStringPtr;
        p_contents : access constant Interfaces.C.char16_t)
     with Convention => C;
   string_new_with_utf16_chars : GDExtensionInterfaceStringNewWithUtf16Chars;

   --  Creates a String from a UTF-32 encoded C string.
   --  r_dest: A pointer to a Variant to hold the newly created String.
   --  p_contents: A pointer to a UTF-32 encoded C string (null terminated).
   --  Since 4.1.
   type GDExtensionInterfaceStringNewWithUtf32Chars is
     access procedure
       (r_dest     : GDExtensionUninitializedStringPtr;
        p_contents : access constant Interfaces.C.char32_t)
     with Convention => C;
   string_new_with_utf32_chars : GDExtensionInterfaceStringNewWithUtf32Chars;

   --  Creates a String from a wide C string.
   --  r_dest: A pointer to a Variant to hold the newly created String.
   --  p_contents: A pointer to a wide C string (null terminated).
   --  Since 4.1.
   type GDExtensionInterfaceStringNewWithWideChars is
     access procedure
       (r_dest     : GDExtensionUninitializedStringPtr;
        p_contents : access constant Interfaces.C.wchar_t)
     with Convention => C;
   string_new_with_wide_chars : GDExtensionInterfaceStringNewWithWideChars;

   --  Creates a String from a Latin-1 encoded C string with the given length.
   --  r_dest: A pointer to a Variant to hold the newly created String.
   --  p_contents: A pointer to a Latin-1 encoded C string.
   --  p_size: The number of characters (= number of bytes).
   --  Since 4.1.
   type GDExtensionInterfaceStringNewWithLatin1CharsAndLen is
     access procedure
       (r_dest     : GDExtensionUninitializedStringPtr;
        p_contents : Interfaces.C.Strings.chars_ptr;
        p_size     : GDExtensionInt)
     with Convention => C;
   string_new_with_latin1_chars_and_len : GDExtensionInterfaceStringNewWithLatin1CharsAndLen;

   --  Creates a String from a UTF-8 encoded C string with the given length.
   --  r_dest: A pointer to a Variant to hold the newly created String.
   --  p_contents: A pointer to a UTF-8 encoded C string.
   --  p_size: The number of bytes (not code units).
   --  Returns: Error code signifying if the operation successful.
   --  Since 4.3.
   type GDExtensionInterfaceStringNewWithUtf8CharsAndLen2 is
     access function
       (r_dest     : GDExtensionUninitializedStringPtr;
        p_contents : Interfaces.C.Strings.chars_ptr;
        p_size     : GDExtensionInt)
       return GDExtensionInt
     with Convention => C;
   string_new_with_utf8_chars_and_len2 : GDExtensionInterfaceStringNewWithUtf8CharsAndLen2;

   --  Creates a String from a UTF-16 encoded C string with the given length.
   --  r_dest: A pointer to a Variant to hold the newly created String.
   --  p_contents: A pointer to a UTF-16 encoded C string.
   --  p_char_count: The number of characters (not bytes).
   --  p_default_little_endian: If true, UTF-16 use little endian.
   --  Returns: Error code signifying if the operation successful.
   --  Since 4.3.
   type GDExtensionInterfaceStringNewWithUtf16CharsAndLen2 is
     access function
       (r_dest                  : GDExtensionUninitializedStringPtr;
        p_contents              : access constant Interfaces.C.char16_t;
        p_char_count            : GDExtensionInt;
        p_default_little_endian : GDExtensionBool)
       return GDExtensionInt
     with Convention => C;
   string_new_with_utf16_chars_and_len2 : GDExtensionInterfaceStringNewWithUtf16CharsAndLen2;

   --  Creates a String from a UTF-32 encoded C string with the given length.
   --  r_dest: A pointer to a Variant to hold the newly created String.
   --  p_contents: A pointer to a UTF-32 encoded C string.
   --  p_char_count: The number of characters (not bytes).
   --  Since 4.1.
   type GDExtensionInterfaceStringNewWithUtf32CharsAndLen is
     access procedure
       (r_dest       : GDExtensionUninitializedStringPtr;
        p_contents   : access constant Interfaces.C.char32_t;
        p_char_count : GDExtensionInt)
     with Convention => C;
   string_new_with_utf32_chars_and_len : GDExtensionInterfaceStringNewWithUtf32CharsAndLen;

   --  Creates a String from a wide C string with the given length.
   --  r_dest: A pointer to a Variant to hold the newly created String.
   --  p_contents: A pointer to a wide C string.
   --  p_char_count: The number of characters (not bytes).
   --  Since 4.1.
   type GDExtensionInterfaceStringNewWithWideCharsAndLen is
     access procedure
       (r_dest       : GDExtensionUninitializedStringPtr;
        p_contents   : access constant Interfaces.C.wchar_t;
        p_char_count : GDExtensionInt)
     with Convention => C;
   string_new_with_wide_chars_and_len : GDExtensionInterfaceStringNewWithWideCharsAndLen;

   --  Converts a String to a Latin-1 encoded C string.
   --  It doesn't write a null terminator.
   --  p_self: A pointer to the String.
   --  r_text: A pointer to the buffer to hold the resulting data. If NULL is passed in, only the length will be
   --  computed.
   --  p_max_write_length: The maximum number of characters that can be written to r_text. It has no affect on
   --  the return value.
   --  Returns: The resulting encoded string length in characters, not including a null terminator. Characters
   --  that cannot be converted to Latin-1 are replaced with a space.
   --  Since 4.1.
   type GDExtensionInterfaceStringToLatin1Chars is
     access function
       (p_self             : GDExtensionConstStringPtr;
        r_text             : access Interfaces.C.char;
        p_max_write_length : GDExtensionInt)
       return GDExtensionInt
     with Convention => C;
   string_to_latin1_chars : GDExtensionInterfaceStringToLatin1Chars;

   --  Converts a String to a UTF-8 encoded C string.
   --  It doesn't write a null terminator.
   --  p_self: A pointer to the String.
   --  r_text: A pointer to the buffer to hold the resulting data. If NULL is passed in, only the length will be
   --  computed.
   --  p_max_write_length: The maximum number of characters that can be written to r_text. It has no affect on
   --  the return value.
   --  Returns: The resulting encoded string length in bytes (not characters), not including a null terminator.
   --  Since 4.1.
   type GDExtensionInterfaceStringToUtf8Chars is
     access function
       (p_self             : GDExtensionConstStringPtr;
        r_text             : access Interfaces.C.char;
        p_max_write_length : GDExtensionInt)
       return GDExtensionInt
     with Convention => C;
   string_to_utf8_chars : GDExtensionInterfaceStringToUtf8Chars;

   --  Converts a String to a UTF-16 encoded C string.
   --  It doesn't write a null terminator.
   --  p_self: A pointer to the String.
   --  r_text: A pointer to the buffer to hold the resulting data. If NULL is passed in, only the length will be
   --  computed.
   --  p_max_write_length: The maximum number of characters that can be written to r_text. It has no affect on
   --  the return value.
   --  Returns: The resulting encoded string length in 16-bit code units (not bytes or characters), not including
   --  a null terminator.
   --  Since 4.1.
   type GDExtensionInterfaceStringToUtf16Chars is
     access function
       (p_self             : GDExtensionConstStringPtr;
        r_text             : access Interfaces.C.char16_t;
        p_max_write_length : GDExtensionInt)
       return GDExtensionInt
     with Convention => C;
   string_to_utf16_chars : GDExtensionInterfaceStringToUtf16Chars;

   --  Converts a String to a UTF-32 encoded C string.
   --  It doesn't write a null terminator.
   --  p_self: A pointer to the String.
   --  r_text: A pointer to the buffer to hold the resulting data. If NULL is passed in, only the length will be
   --  computed.
   --  p_max_write_length: The maximum number of characters that can be written to r_text. It has no affect on
   --  the return value.
   --  Returns: The resulting encoded string length in characters (not bytes), not including a null terminator.
   --  Since 4.1.
   type GDExtensionInterfaceStringToUtf32Chars is
     access function
       (p_self             : GDExtensionConstStringPtr;
        r_text             : access Interfaces.C.char32_t;
        p_max_write_length : GDExtensionInt)
       return GDExtensionInt
     with Convention => C;
   string_to_utf32_chars : GDExtensionInterfaceStringToUtf32Chars;

   --  Converts a String to a wide C string.
   --  It doesn't write a null terminator.
   --  p_self: A pointer to the String.
   --  r_text: A pointer to the buffer to hold the resulting data. If NULL is passed in, only the length will be
   --  computed.
   --  p_max_write_length: The maximum number of characters that can be written to r_text. It has no affect on
   --  the return value.
   --  Returns: The resulting encoded string length in characters (for UTF-32) or 16-bit code units (for UTF-16),
   --  depending on the wchar_t representation. Does not include a null terminator.
   --  Since 4.1.
   type GDExtensionInterfaceStringToWideChars is
     access function
       (p_self             : GDExtensionConstStringPtr;
        r_text             : access Interfaces.C.wchar_t;
        p_max_write_length : GDExtensionInt)
       return GDExtensionInt
     with Convention => C;
   string_to_wide_chars : GDExtensionInterfaceStringToWideChars;

   --  Gets a pointer to the character at the given index from a String.
   --  p_self: A pointer to the String.
   --  p_index: The index.
   --  Returns: A pointer to the requested character.
   --  Since 4.1.
   type GDExtensionInterfaceStringOperatorIndex is
     access function
       (p_self  : GDExtensionStringPtr;
        p_index : GDExtensionInt)
       return access Interfaces.C.char32_t
     with Convention => C;
   string_operator_index : GDExtensionInterfaceStringOperatorIndex;

   --  Gets a const pointer to the character at the given index from a String.
   --  p_self: A pointer to the String.
   --  p_index: The index.
   --  Returns: A const pointer to the requested character.
   --  Since 4.1.
   type GDExtensionInterfaceStringOperatorIndexConst is
     access function
       (p_self  : GDExtensionConstStringPtr;
        p_index : GDExtensionInt)
       return access constant Interfaces.C.char32_t
     with Convention => C;
   string_operator_index_const : GDExtensionInterfaceStringOperatorIndexConst;

   --  Appends another String to a String.
   --  p_self: A pointer to the String.
   --  p_b: A pointer to the other String to append.
   --  Since 4.1.
   type GDExtensionInterfaceStringOperatorPlusEqString is
     access procedure
       (p_self : GDExtensionStringPtr;
        p_b    : GDExtensionConstStringPtr)
     with Convention => C;
   string_operator_plus_eq_string : GDExtensionInterfaceStringOperatorPlusEqString;

   --  Appends a character to a String.
   --  p_self: A pointer to the String.
   --  p_b: A pointer to the character to append.
   --  Since 4.1.
   type GDExtensionInterfaceStringOperatorPlusEqChar is
     access procedure
       (p_self : GDExtensionStringPtr;
        p_b    : Interfaces.C.char32_t)
     with Convention => C;
   string_operator_plus_eq_char : GDExtensionInterfaceStringOperatorPlusEqChar;

   --  Appends a Latin-1 encoded C string to a String.
   --  p_self: A pointer to the String.
   --  p_b: A pointer to a Latin-1 encoded C string (null terminated).
   --  Since 4.1.
   type GDExtensionInterfaceStringOperatorPlusEqCstr is
     access procedure
       (p_self : GDExtensionStringPtr;
        p_b    : Interfaces.C.Strings.chars_ptr)
     with Convention => C;
   string_operator_plus_eq_cstr : GDExtensionInterfaceStringOperatorPlusEqCstr;

   --  Appends a wide C string to a String.
   --  p_self: A pointer to the String.
   --  p_b: A pointer to a wide C string (null terminated).
   --  Since 4.1.
   type GDExtensionInterfaceStringOperatorPlusEqWcstr is
     access procedure
       (p_self : GDExtensionStringPtr;
        p_b    : access constant Interfaces.C.wchar_t)
     with Convention => C;
   string_operator_plus_eq_wcstr : GDExtensionInterfaceStringOperatorPlusEqWcstr;

   --  Appends a UTF-32 encoded C string to a String.
   --  p_self: A pointer to the String.
   --  p_b: A pointer to a UTF-32 encoded C string (null terminated).
   --  Since 4.1.
   type GDExtensionInterfaceStringOperatorPlusEqC32str is
     access procedure
       (p_self : GDExtensionStringPtr;
        p_b    : access constant Interfaces.C.char32_t)
     with Convention => C;
   string_operator_plus_eq_c32str : GDExtensionInterfaceStringOperatorPlusEqC32str;

   --  Resizes the underlying string data to the given number of characters.
   --  Space needs to be allocated for the null terminating character ('\0') which
   --  also must be added manually, in order for all string functions to work correctly.
   --
   --  Warning: This is an error-prone operation - only use it if there's no other
   --  efficient way to accomplish your goal.
   --  p_self: A pointer to the String.
   --  p_resize: The new length for the String.
   --  Returns: Error code signifying if the operation successful.
   --  Since 4.2.
   type GDExtensionInterfaceStringResize is
     access function
       (p_self   : GDExtensionStringPtr;
        p_resize : GDExtensionInt)
       return GDExtensionInt
     with Convention => C;
   string_resize : GDExtensionInterfaceStringResize;

   --  Creates a StringName from a Latin-1 encoded C string.
   --  If `p_is_static` is true, then:
   --  - The StringName will reuse the `p_contents` buffer instead of copying it.
   --  - You must guarantee that the buffer remains valid for the duration of the application (e.g. string
   --  literal).
   --  - You must not call a destructor for this StringName. Incrementing the initial reference once should
   --  achieve this.
   --
   --  `p_is_static` is purely an optimization and can easily introduce undefined behavior if used wrong. In case
   --  of doubt, set it to false.
   --  r_dest: A pointer to uninitialized storage, into which the newly created StringName is constructed.
   --  p_contents: A pointer to a C string (null terminated and Latin-1 or ASCII encoded).
   --  p_is_static: Whether the StringName reuses the buffer directly (see above).
   --  Since 4.2.
   type GDExtensionInterfaceStringNameNewWithLatin1Chars is
     access procedure
       (r_dest      : GDExtensionUninitializedStringNamePtr;
        p_contents  : Interfaces.C.Strings.chars_ptr;
        p_is_static : GDExtensionBool)
     with Convention => C;
   string_name_new_with_latin1_chars : GDExtensionInterfaceStringNameNewWithLatin1Chars;

   --  Creates a StringName from a UTF-8 encoded C string.
   --  r_dest: A pointer to uninitialized storage, into which the newly created StringName is constructed.
   --  p_contents: A pointer to a C string (null terminated and UTF-8 encoded).
   --  Since 4.2.
   type GDExtensionInterfaceStringNameNewWithUtf8Chars is
     access procedure
       (r_dest     : GDExtensionUninitializedStringNamePtr;
        p_contents : Interfaces.C.Strings.chars_ptr)
     with Convention => C;
   string_name_new_with_utf8_chars : GDExtensionInterfaceStringNameNewWithUtf8Chars;

   --  Creates a StringName from a UTF-8 encoded string with a given number of characters.
   --  r_dest: A pointer to uninitialized storage, into which the newly created StringName is constructed.
   --  p_contents: A pointer to a C string (null terminated and UTF-8 encoded).
   --  p_size: The number of bytes (not UTF-8 code points).
   --  Since 4.2.
   type GDExtensionInterfaceStringNameNewWithUtf8CharsAndLen is
     access procedure
       (r_dest     : GDExtensionUninitializedStringNamePtr;
        p_contents : Interfaces.C.Strings.chars_ptr;
        p_size     : GDExtensionInt)
     with Convention => C;
   string_name_new_with_utf8_chars_and_len : GDExtensionInterfaceStringNameNewWithUtf8CharsAndLen;

   --  Opens a raw XML buffer on an XMLParser instance.
   --  p_instance: A pointer to an XMLParser object.
   --  p_buffer: A pointer to the buffer.
   --  p_size: The size of the buffer.
   --  Returns: A Godot error code (ex. OK, ERR_INVALID_DATA, etc).
   --  Since 4.1.
   type GDExtensionInterfaceXmlParserOpenBuffer is
     access function
       (p_instance : GDExtensionObjectPtr;
        p_buffer   : access constant Interfaces.Unsigned_8;
        p_size     : Interfaces.C.size_t)
       return GDExtensionInt
     with Convention => C;
   xml_parser_open_buffer : GDExtensionInterfaceXmlParserOpenBuffer;

   --  Stores the given buffer using an instance of FileAccess.
   --  p_instance: A pointer to a FileAccess object.
   --  p_src: A pointer to the buffer.
   --  p_length: The size of the buffer.
   --  Since 4.1.
   type GDExtensionInterfaceFileAccessStoreBuffer is
     access procedure
       (p_instance : GDExtensionObjectPtr;
        p_src      : access constant Interfaces.Unsigned_8;
        p_length   : Interfaces.Unsigned_64)
     with Convention => C;
   file_access_store_buffer : GDExtensionInterfaceFileAccessStoreBuffer;

   --  Reads the next p_length bytes into the given buffer using an instance of FileAccess.
   --  p_instance: A pointer to a FileAccess object.
   --  p_dst: A pointer to the buffer to store the data.
   --  p_length: The requested number of bytes to read.
   --  Returns: The actual number of bytes read (may be less than requested).
   --  Since 4.1.
   type GDExtensionInterfaceFileAccessGetBuffer is
     access function
       (p_instance : GDExtensionConstObjectPtr;
        p_dst      : access Interfaces.Unsigned_8;
        p_length   : Interfaces.Unsigned_64)
       return Interfaces.Unsigned_64
     with Convention => C;
   file_access_get_buffer : GDExtensionInterfaceFileAccessGetBuffer;

   --  Returns writable pointer to internal Image buffer.
   --  p_instance: A pointer to a Image object.
   --  Returns: Pointer to internal Image buffer.
   --  Since 4.3.
   type GDExtensionInterfaceImagePtrw is
     access function
       (p_instance : GDExtensionObjectPtr)
       return access Interfaces.Unsigned_8
     with Convention => C;
   image_ptrw : GDExtensionInterfaceImagePtrw;

   --  Returns read only pointer to internal Image buffer.
   --  p_instance: A pointer to a Image object.
   --  Returns: Pointer to internal Image buffer.
   --  Since 4.3.
   type GDExtensionInterfaceImagePtr is
     access function
       (p_instance : GDExtensionObjectPtr)
       return access constant Interfaces.Unsigned_8
     with Convention => C;
   image_ptr : GDExtensionInterfaceImagePtr;

   --  Adds a group task to an instance of WorkerThreadPool.
   --  p_instance: A pointer to a WorkerThreadPool object.
   --  p_func: A pointer to a function to run in the thread pool.
   --  p_userdata: A pointer to arbitrary data which will be passed to p_func.
   --  p_elements: The number of element needed in the group.
   --  p_tasks: The number of tasks needed in the group.
   --  p_high_priority: Whether or not this is a high priority task.
   --  p_description: A pointer to a String with the task description.
   --  Returns: The task group ID.
   --  Since 4.1.
   type GDExtensionInterfaceWorkerThreadPoolAddNativeGroupTask is
     access function
       (p_instance      : GDExtensionObjectPtr;
        p_func          : GDExtensionWorkerThreadPoolGroupTask;
        p_userdata      : System.Address;
        p_elements      : Interfaces.Integer_32;
        p_tasks         : Interfaces.Integer_32;
        p_high_priority : GDExtensionBool;
        p_description   : GDExtensionConstStringPtr)
       return Interfaces.Integer_64
     with Convention => C;
   worker_thread_pool_add_native_group_task : GDExtensionInterfaceWorkerThreadPoolAddNativeGroupTask;

   --  Adds a task to an instance of WorkerThreadPool.
   --  p_instance: A pointer to a WorkerThreadPool object.
   --  p_func: A pointer to a function to run in the thread pool.
   --  p_userdata: A pointer to arbitrary data which will be passed to p_func.
   --  p_high_priority: Whether or not this is a high priority task.
   --  p_description: A pointer to a String with the task description.
   --  Returns: The task ID.
   --  Since 4.1.
   type GDExtensionInterfaceWorkerThreadPoolAddNativeTask is
     access function
       (p_instance      : GDExtensionObjectPtr;
        p_func          : GDExtensionWorkerThreadPoolTask;
        p_userdata      : System.Address;
        p_high_priority : GDExtensionBool;
        p_description   : GDExtensionConstStringPtr)
       return Interfaces.Integer_64
     with Convention => C;
   worker_thread_pool_add_native_task : GDExtensionInterfaceWorkerThreadPoolAddNativeTask;

   --  Gets a pointer to a byte in a PackedByteArray.
   --  p_self: A pointer to a PackedByteArray object.
   --  p_index: The index of the byte to get.
   --  Returns: A pointer to the requested byte.
   --  Since 4.1.
   type GDExtensionInterfacePackedByteArrayOperatorIndex is
     access function
       (p_self  : GDExtensionTypePtr;
        p_index : GDExtensionInt)
       return access Interfaces.Unsigned_8
     with Convention => C;
   packed_byte_array_operator_index : GDExtensionInterfacePackedByteArrayOperatorIndex;

   --  Gets a const pointer to a byte in a PackedByteArray.
   --  p_self: A const pointer to a PackedByteArray object.
   --  p_index: The index of the byte to get.
   --  Returns: A const pointer to the requested byte.
   --  Since 4.1.
   type GDExtensionInterfacePackedByteArrayOperatorIndexConst is
     access function
       (p_self  : GDExtensionConstTypePtr;
        p_index : GDExtensionInt)
       return access constant Interfaces.Unsigned_8
     with Convention => C;
   packed_byte_array_operator_index_const : GDExtensionInterfacePackedByteArrayOperatorIndexConst;

   --  Gets a pointer to a 32-bit float in a PackedFloat32Array.
   --  p_self: A pointer to a PackedFloat32Array object.
   --  p_index: The index of the float to get.
   --  Returns: A pointer to the requested 32-bit float.
   --  Since 4.1.
   type GDExtensionInterfacePackedFloat32ArrayOperatorIndex is
     access function
       (p_self  : GDExtensionTypePtr;
        p_index : GDExtensionInt)
       return access Interfaces.C.C_float
     with Convention => C;
   packed_float32_array_operator_index : GDExtensionInterfacePackedFloat32ArrayOperatorIndex;

   --  Gets a const pointer to a 32-bit float in a PackedFloat32Array.
   --  p_self: A const pointer to a PackedFloat32Array object.
   --  p_index: The index of the float to get.
   --  Returns: A const pointer to the requested 32-bit float.
   --  Since 4.1.
   type GDExtensionInterfacePackedFloat32ArrayOperatorIndexConst is
     access function
       (p_self  : GDExtensionConstTypePtr;
        p_index : GDExtensionInt)
       return access constant Interfaces.C.C_float
     with Convention => C;
   packed_float32_array_operator_index_const : GDExtensionInterfacePackedFloat32ArrayOperatorIndexConst;

   --  Gets a pointer to a 64-bit float in a PackedFloat64Array.
   --  p_self: A pointer to a PackedFloat64Array object.
   --  p_index: The index of the float to get.
   --  Returns: A pointer to the requested 64-bit float.
   --  Since 4.1.
   type GDExtensionInterfacePackedFloat64ArrayOperatorIndex is
     access function
       (p_self  : GDExtensionTypePtr;
        p_index : GDExtensionInt)
       return access Interfaces.C.double
     with Convention => C;
   packed_float64_array_operator_index : GDExtensionInterfacePackedFloat64ArrayOperatorIndex;

   --  Gets a const pointer to a 64-bit float in a PackedFloat64Array.
   --  p_self: A const pointer to a PackedFloat64Array object.
   --  p_index: The index of the float to get.
   --  Returns: A const pointer to the requested 64-bit float.
   --  Since 4.1.
   type GDExtensionInterfacePackedFloat64ArrayOperatorIndexConst is
     access function
       (p_self  : GDExtensionConstTypePtr;
        p_index : GDExtensionInt)
       return access constant Interfaces.C.double
     with Convention => C;
   packed_float64_array_operator_index_const : GDExtensionInterfacePackedFloat64ArrayOperatorIndexConst;

   --  Gets a pointer to a 32-bit integer in a PackedInt32Array.
   --  p_self: A pointer to a PackedInt32Array object.
   --  p_index: The index of the integer to get.
   --  Returns: A pointer to the requested 32-bit integer.
   --  Since 4.1.
   type GDExtensionInterfacePackedInt32ArrayOperatorIndex is
     access function
       (p_self  : GDExtensionTypePtr;
        p_index : GDExtensionInt)
       return access Interfaces.Integer_32
     with Convention => C;
   packed_int32_array_operator_index : GDExtensionInterfacePackedInt32ArrayOperatorIndex;

   --  Gets a const pointer to a 32-bit integer in a PackedInt32Array.
   --  p_self: A const pointer to a PackedInt32Array object.
   --  p_index: The index of the integer to get.
   --  Returns: A const pointer to the requested 32-bit integer.
   --  Since 4.1.
   type GDExtensionInterfacePackedInt32ArrayOperatorIndexConst is
     access function
       (p_self  : GDExtensionConstTypePtr;
        p_index : GDExtensionInt)
       return access constant Interfaces.Integer_32
     with Convention => C;
   packed_int32_array_operator_index_const : GDExtensionInterfacePackedInt32ArrayOperatorIndexConst;

   --  Gets a pointer to a 64-bit integer in a PackedInt64Array.
   --  p_self: A pointer to a PackedInt64Array object.
   --  p_index: The index of the integer to get.
   --  Returns: A pointer to the requested 64-bit integer.
   --  Since 4.1.
   type GDExtensionInterfacePackedInt64ArrayOperatorIndex is
     access function
       (p_self  : GDExtensionTypePtr;
        p_index : GDExtensionInt)
       return access Interfaces.Integer_64
     with Convention => C;
   packed_int64_array_operator_index : GDExtensionInterfacePackedInt64ArrayOperatorIndex;

   --  Gets a const pointer to a 64-bit integer in a PackedInt64Array.
   --  p_self: A const pointer to a PackedInt64Array object.
   --  p_index: The index of the integer to get.
   --  Returns: A const pointer to the requested 64-bit integer.
   --  Since 4.1.
   type GDExtensionInterfacePackedInt64ArrayOperatorIndexConst is
     access function
       (p_self  : GDExtensionConstTypePtr;
        p_index : GDExtensionInt)
       return access constant Interfaces.Integer_64
     with Convention => C;
   packed_int64_array_operator_index_const : GDExtensionInterfacePackedInt64ArrayOperatorIndexConst;

   --  Gets a pointer to a string in a PackedStringArray.
   --  p_self: A pointer to a PackedStringArray object.
   --  p_index: The index of the String to get.
   --  Returns: A pointer to the requested String.
   --  Since 4.1.
   type GDExtensionInterfacePackedStringArrayOperatorIndex is
     access function
       (p_self  : GDExtensionTypePtr;
        p_index : GDExtensionInt)
       return GDExtensionStringPtr
     with Convention => C;
   packed_string_array_operator_index : GDExtensionInterfacePackedStringArrayOperatorIndex;

   --  Gets a const pointer to a string in a PackedStringArray.
   --  p_self: A const pointer to a PackedStringArray object.
   --  p_index: The index of the String to get.
   --  Returns: A const pointer to the requested String.
   --  Since 4.1.
   type GDExtensionInterfacePackedStringArrayOperatorIndexConst is
     access function
       (p_self  : GDExtensionConstTypePtr;
        p_index : GDExtensionInt)
       return GDExtensionStringPtr
     with Convention => C;
   packed_string_array_operator_index_const : GDExtensionInterfacePackedStringArrayOperatorIndexConst;

   --  Gets a pointer to a Vector2 in a PackedVector2Array.
   --  p_self: A pointer to a PackedVector2Array object.
   --  p_index: The index of the Vector2 to get.
   --  Returns: A pointer to the requested Vector2.
   --  Since 4.1.
   type GDExtensionInterfacePackedVector2ArrayOperatorIndex is
     access function
       (p_self  : GDExtensionTypePtr;
        p_index : GDExtensionInt)
       return GDExtensionTypePtr
     with Convention => C;
   packed_vector2_array_operator_index : GDExtensionInterfacePackedVector2ArrayOperatorIndex;

   --  Gets a const pointer to a Vector2 in a PackedVector2Array.
   --  p_self: A const pointer to a PackedVector2Array object.
   --  p_index: The index of the Vector2 to get.
   --  Returns: A const pointer to the requested Vector2.
   --  Since 4.1.
   type GDExtensionInterfacePackedVector2ArrayOperatorIndexConst is
     access function
       (p_self  : GDExtensionConstTypePtr;
        p_index : GDExtensionInt)
       return GDExtensionTypePtr
     with Convention => C;
   packed_vector2_array_operator_index_const : GDExtensionInterfacePackedVector2ArrayOperatorIndexConst;

   --  Gets a pointer to a Vector3 in a PackedVector3Array.
   --  p_self: A pointer to a PackedVector3Array object.
   --  p_index: The index of the Vector3 to get.
   --  Returns: A pointer to the requested Vector3.
   --  Since 4.1.
   type GDExtensionInterfacePackedVector3ArrayOperatorIndex is
     access function
       (p_self  : GDExtensionTypePtr;
        p_index : GDExtensionInt)
       return GDExtensionTypePtr
     with Convention => C;
   packed_vector3_array_operator_index : GDExtensionInterfacePackedVector3ArrayOperatorIndex;

   --  Gets a const pointer to a Vector3 in a PackedVector3Array.
   --  p_self: A const pointer to a PackedVector3Array object.
   --  p_index: The index of the Vector3 to get.
   --  Returns: A const pointer to the requested Vector3.
   --  Since 4.1.
   type GDExtensionInterfacePackedVector3ArrayOperatorIndexConst is
     access function
       (p_self  : GDExtensionConstTypePtr;
        p_index : GDExtensionInt)
       return GDExtensionTypePtr
     with Convention => C;
   packed_vector3_array_operator_index_const : GDExtensionInterfacePackedVector3ArrayOperatorIndexConst;

   --  Gets a pointer to a Vector4 in a PackedVector4Array.
   --  p_self: A pointer to a PackedVector4Array object.
   --  p_index: The index of the Vector4 to get.
   --  Returns: A pointer to the requested Vector4.
   --  Since 4.3.
   type GDExtensionInterfacePackedVector4ArrayOperatorIndex is
     access function
       (p_self  : GDExtensionTypePtr;
        p_index : GDExtensionInt)
       return GDExtensionTypePtr
     with Convention => C;
   packed_vector4_array_operator_index : GDExtensionInterfacePackedVector4ArrayOperatorIndex;

   --  Gets a const pointer to a Vector4 in a PackedVector4Array.
   --  p_self: A const pointer to a PackedVector4Array object.
   --  p_index: The index of the Vector4 to get.
   --  Returns: A const pointer to the requested Vector4.
   --  Since 4.3.
   type GDExtensionInterfacePackedVector4ArrayOperatorIndexConst is
     access function
       (p_self  : GDExtensionConstTypePtr;
        p_index : GDExtensionInt)
       return GDExtensionTypePtr
     with Convention => C;
   packed_vector4_array_operator_index_const : GDExtensionInterfacePackedVector4ArrayOperatorIndexConst;

   --  Gets a pointer to a color in a PackedColorArray.
   --  p_self: A pointer to a PackedColorArray object.
   --  p_index: The index of the Color to get.
   --  Returns: A pointer to the requested Color.
   --  Since 4.1.
   type GDExtensionInterfacePackedColorArrayOperatorIndex is
     access function
       (p_self  : GDExtensionTypePtr;
        p_index : GDExtensionInt)
       return GDExtensionTypePtr
     with Convention => C;
   packed_color_array_operator_index : GDExtensionInterfacePackedColorArrayOperatorIndex;

   --  Gets a const pointer to a color in a PackedColorArray.
   --  p_self: A const pointer to a PackedColorArray object.
   --  p_index: The index of the Color to get.
   --  Returns: A const pointer to the requested Color.
   --  Since 4.1.
   type GDExtensionInterfacePackedColorArrayOperatorIndexConst is
     access function
       (p_self  : GDExtensionConstTypePtr;
        p_index : GDExtensionInt)
       return GDExtensionTypePtr
     with Convention => C;
   packed_color_array_operator_index_const : GDExtensionInterfacePackedColorArrayOperatorIndexConst;

   --  Gets a pointer to a Variant in an Array.
   --  p_self: A pointer to an Array object.
   --  p_index: The index of the Variant to get.
   --  Returns: A pointer to the requested Variant.
   --  Since 4.1.
   type GDExtensionInterfaceArrayOperatorIndex is
     access function
       (p_self  : GDExtensionTypePtr;
        p_index : GDExtensionInt)
       return GDExtensionVariantPtr
     with Convention => C;
   array_operator_index : GDExtensionInterfaceArrayOperatorIndex;

   --  Gets a const pointer to a Variant in an Array.
   --  p_self: A const pointer to an Array object.
   --  p_index: The index of the Variant to get.
   --  Returns: A const pointer to the requested Variant.
   --  Since 4.1.
   type GDExtensionInterfaceArrayOperatorIndexConst is
     access function
       (p_self  : GDExtensionConstTypePtr;
        p_index : GDExtensionInt)
       return GDExtensionVariantPtr
     with Convention => C;
   array_operator_index_const : GDExtensionInterfaceArrayOperatorIndexConst;

   --  Makes an Array into a typed Array.
   --  p_self: A pointer to the Array.
   --  p_type: The type of Variant the Array will store.
   --  p_class_name: A pointer to a StringName with the name of the object (if p_type is
   --  GDEXTENSION_VARIANT_TYPE_OBJECT).
   --  p_script: A pointer to a Script object (if p_type is GDEXTENSION_VARIANT_TYPE_OBJECT and the base class is
   --  extended by a script).
   --  Since 4.1.
   type GDExtensionInterfaceArraySetTyped is
     access procedure
       (p_self       : GDExtensionTypePtr;
        p_type       : GDExtensionVariantType;
        p_class_name : GDExtensionConstStringNamePtr;
        p_script     : GDExtensionConstVariantPtr)
     with Convention => C;
   array_set_typed : GDExtensionInterfaceArraySetTyped;

   --  Gets a pointer to a Variant in a Dictionary with the given key.
   --  p_self: A pointer to a Dictionary object.
   --  p_key: A pointer to a Variant representing the key.
   --  Returns: A pointer to a Variant representing the value at the given key.
   --  Since 4.1.
   type GDExtensionInterfaceDictionaryOperatorIndex is
     access function
       (p_self : GDExtensionTypePtr;
        p_key  : GDExtensionConstVariantPtr)
       return GDExtensionVariantPtr
     with Convention => C;
   dictionary_operator_index : GDExtensionInterfaceDictionaryOperatorIndex;

   --  Gets a const pointer to a Variant in a Dictionary with the given key.
   --  p_self: A const pointer to a Dictionary object.
   --  p_key: A pointer to a Variant representing the key.
   --  Returns: A const pointer to a Variant representing the value at the given key.
   --  Since 4.1.
   type GDExtensionInterfaceDictionaryOperatorIndexConst is
     access function
       (p_self : GDExtensionConstTypePtr;
        p_key  : GDExtensionConstVariantPtr)
       return GDExtensionVariantPtr
     with Convention => C;
   dictionary_operator_index_const : GDExtensionInterfaceDictionaryOperatorIndexConst;

   --  Makes a Dictionary into a typed Dictionary.
   --  p_self: A pointer to the Dictionary.
   --  p_key_type: The type of Variant the Dictionary key will store.
   --  p_key_class_name: A pointer to a StringName with the name of the object (if p_key_type is
   --  GDEXTENSION_VARIANT_TYPE_OBJECT).
   --  p_key_script: A pointer to a Script object (if p_key_type is GDEXTENSION_VARIANT_TYPE_OBJECT and the base
   --  class is extended by a script).
   --  p_value_type: The type of Variant the Dictionary value will store.
   --  p_value_class_name: A pointer to a StringName with the name of the object (if p_value_type is
   --  GDEXTENSION_VARIANT_TYPE_OBJECT).
   --  p_value_script: A pointer to a Script object (if p_value_type is GDEXTENSION_VARIANT_TYPE_OBJECT and the
   --  base class is extended by a script).
   --  Since 4.4.
   type GDExtensionInterfaceDictionarySetTyped is
     access procedure
       (p_self             : GDExtensionTypePtr;
        p_key_type         : GDExtensionVariantType;
        p_key_class_name   : GDExtensionConstStringNamePtr;
        p_key_script       : GDExtensionConstVariantPtr;
        p_value_type       : GDExtensionVariantType;
        p_value_class_name : GDExtensionConstStringNamePtr;
        p_value_script     : GDExtensionConstVariantPtr)
     with Convention => C;
   dictionary_set_typed : GDExtensionInterfaceDictionarySetTyped;

   --  Calls a method on an Object.
   --  p_method_bind: A pointer to the MethodBind representing the method on the Object's class.
   --  p_instance: A pointer to the Object.
   --  p_args: A pointer to a C array of Variants representing the arguments.
   --  p_arg_count: The number of arguments.
   --  r_ret: A pointer to Variant which will receive the return value.
   --  r_error: A pointer to a GDExtensionCallError struct that will receive error information.
   --  Since 4.1.
   type GDExtensionInterfaceObjectMethodBindCall is
     access procedure
       (p_method_bind : GDExtensionMethodBindPtr;
        p_instance    : GDExtensionObjectPtr;
        p_args        : access constant GDExtensionConstVariantPtr;
        p_arg_count   : GDExtensionInt;
        r_ret         : GDExtensionUninitializedVariantPtr;
        r_error       : access GDExtensionCallError)
     with Convention => C;
   object_method_bind_call : GDExtensionInterfaceObjectMethodBindCall;

   --  Calls a method on an Object (using a "ptrcall").
   --  p_method_bind: A pointer to the MethodBind representing the method on the Object's class.
   --  p_instance: A pointer to the Object.
   --  p_args: A pointer to a C array representing the arguments.
   --  r_ret: A pointer to the Object that will receive the return value.
   --  Since 4.1.
   type GDExtensionInterfaceObjectMethodBindPtrcall is
     access procedure
       (p_method_bind : GDExtensionMethodBindPtr;
        p_instance    : GDExtensionObjectPtr;
        p_args        : access constant GDExtensionConstTypePtr;
        r_ret         : GDExtensionTypePtr)
     with Convention => C;
   object_method_bind_ptrcall : GDExtensionInterfaceObjectMethodBindPtrcall;

   --  Destroys an Object.
   --  p_o: A pointer to the Object.
   --  Since 4.1.
   type GDExtensionInterfaceObjectDestroy is
     access procedure
       (p_o : GDExtensionObjectPtr)
     with Convention => C;
   object_destroy : GDExtensionInterfaceObjectDestroy;

   --  Gets a global singleton by name.
   --  p_name: A pointer to a StringName with the singleton name.
   --  Returns: A pointer to the singleton Object.
   --  Since 4.1.
   type GDExtensionInterfaceGlobalGetSingleton is
     access function
       (p_name : GDExtensionConstStringNamePtr)
       return GDExtensionObjectPtr
     with Convention => C;
   global_get_singleton : GDExtensionInterfaceGlobalGetSingleton;

   --  Gets a pointer representing an Object's instance binding.
   --  p_o: A pointer to the Object.
   --  p_token: A token the library received by the GDExtension's entry point function.
   --  p_callbacks: A pointer to a GDExtensionInstanceBindingCallbacks struct.
   --  Returns: A pointer to the instance binding.
   --  Since 4.1.
   type GDExtensionInterfaceObjectGetInstanceBinding is
     access function
       (p_o         : GDExtensionObjectPtr;
        p_token     : System.Address;
        p_callbacks : access constant GDExtensionInstanceBindingCallbacks)
       return System.Address
     with Convention => C;
   object_get_instance_binding : GDExtensionInterfaceObjectGetInstanceBinding;

   --  Sets an Object's instance binding.
   --  p_o: A pointer to the Object.
   --  p_token: A token the library received by the GDExtension's entry point function.
   --  p_binding: A pointer to the instance binding.
   --  p_callbacks: A pointer to a GDExtensionInstanceBindingCallbacks struct.
   --  Since 4.1.
   type GDExtensionInterfaceObjectSetInstanceBinding is
     access procedure
       (p_o         : GDExtensionObjectPtr;
        p_token     : System.Address;
        p_binding   : System.Address;
        p_callbacks : access constant GDExtensionInstanceBindingCallbacks)
     with Convention => C;
   object_set_instance_binding : GDExtensionInterfaceObjectSetInstanceBinding;

   --  Free an Object's instance binding.
   --  p_o: A pointer to the Object.
   --  p_token: A token the library received by the GDExtension's entry point function.
   --  Since 4.2.
   type GDExtensionInterfaceObjectFreeInstanceBinding is
     access procedure
       (p_o     : GDExtensionObjectPtr;
        p_token : System.Address)
     with Convention => C;
   object_free_instance_binding : GDExtensionInterfaceObjectFreeInstanceBinding;

   --  Sets an extension class instance on a Object.
   --  `p_classname` should be a registered extension class and should extend the `p_o` Object's class.
   --  p_o: A pointer to the Object.
   --  p_classname: A pointer to a StringName with the registered extension class's name.
   --  p_instance: A pointer to the extension class instance.
   --  Since 4.1.
   type GDExtensionInterfaceObjectSetInstance is
     access procedure
       (p_o         : GDExtensionObjectPtr;
        p_classname : GDExtensionConstStringNamePtr;
        p_instance  : GDExtensionClassInstancePtr)
     with Convention => C;
   object_set_instance : GDExtensionInterfaceObjectSetInstance;

   --  Gets the class name of an Object.
   --  If the GDExtension wraps the Godot object in an abstraction specific to its class, this is the
   --  function that should be used to determine which wrapper to use.
   --  p_object: A pointer to the Object.
   --  p_library: A pointer the library received by the GDExtension's entry point function.
   --  r_class_name: A pointer to a String to receive the class name.
   --  Returns: true if successful in getting the class name; otherwise false.
   --  Since 4.1.
   type GDExtensionInterfaceObjectGetClassName is
     access function
       (p_object     : GDExtensionConstObjectPtr;
        p_library    : GDExtensionClassLibraryPtr;
        r_class_name : GDExtensionUninitializedStringNamePtr)
       return GDExtensionBool
     with Convention => C;
   object_get_class_name : GDExtensionInterfaceObjectGetClassName;

   --  Gets an Object by its instance ID.
   --  p_instance_id: The instance ID.
   --  Returns: A pointer to the Object.
   --  Since 4.1.
   type GDExtensionInterfaceObjectGetInstanceFromId is
     access function
       (p_instance_id : GDObjectInstanceID)
       return GDExtensionObjectPtr
     with Convention => C;
   object_get_instance_from_id : GDExtensionInterfaceObjectGetInstanceFromId;

   --  Gets the instance ID from an Object.
   --  p_object: A pointer to the Object.
   --  Returns: The instance ID.
   --  Since 4.1.
   type GDExtensionInterfaceObjectGetInstanceId is
     access function
       (p_object : GDExtensionConstObjectPtr)
       return GDObjectInstanceID
     with Convention => C;
   object_get_instance_id : GDExtensionInterfaceObjectGetInstanceId;

   --  Checks if this object has a script with the given method.
   --  p_object: A pointer to the Object.
   --  p_method: A pointer to a StringName identifying the method.
   --  Returns: true if the object has a script and that script has a method with the given name. Returns false
   --  if the object has no script.
   --  Since 4.3.
   type GDExtensionInterfaceObjectHasScriptMethod is
     access function
       (p_object : GDExtensionConstObjectPtr;
        p_method : GDExtensionConstStringNamePtr)
       return GDExtensionBool
     with Convention => C;
   object_has_script_method : GDExtensionInterfaceObjectHasScriptMethod;

   --  Call the given script method on this object.
   --  p_object: A pointer to the Object.
   --  p_method: A pointer to a StringName identifying the method.
   --  p_args: A pointer to a C array of Variant.
   --  p_argument_count: The number of arguments.
   --  r_return: A pointer a Variant which will be assigned the return value.
   --  r_error: A pointer the structure which will hold error information.
   --  Since 4.3.
   type GDExtensionInterfaceObjectCallScriptMethod is
     access procedure
       (p_object         : GDExtensionObjectPtr;
        p_method         : GDExtensionConstStringNamePtr;
        p_args           : access constant GDExtensionConstVariantPtr;
        p_argument_count : GDExtensionInt;
        r_return         : GDExtensionUninitializedVariantPtr;
        r_error          : access GDExtensionCallError)
     with Convention => C;
   object_call_script_method : GDExtensionInterfaceObjectCallScriptMethod;

   --  Gets the Object from a reference.
   --  p_ref: A pointer to the reference.
   --  Returns: A pointer to the Object from the reference or NULL.
   --  Since 4.1.
   type GDExtensionInterfaceRefGetObject is
     access function
       (p_ref : GDExtensionConstRefPtr)
       return GDExtensionObjectPtr
     with Convention => C;
   ref_get_object : GDExtensionInterfaceRefGetObject;

   --  Sets the Object referred to by a reference.
   --  p_ref: A pointer to the reference.
   --  p_object: A pointer to the Object to refer to.
   --  Since 4.1.
   type GDExtensionInterfaceRefSetObject is
     access procedure
       (p_ref    : GDExtensionRefPtr;
        p_object : GDExtensionObjectPtr)
     with Convention => C;
   ref_set_object : GDExtensionInterfaceRefSetObject;

   --  Creates a script instance that contains the given info and instance data.
   --  p_info: A pointer to a GDExtensionScriptInstanceInfo3 struct.
   --  p_instance_data: A pointer to a data representing the script instance in the GDExtension. This will be
   --  passed to all the function pointers on p_info.
   --  Returns: A pointer to a ScriptInstanceExtension object.
   --  Since 4.3.
   type GDExtensionInterfaceScriptInstanceCreate3 is
     access function
       (p_info          : access constant GDExtensionScriptInstanceInfo3;
        p_instance_data : GDExtensionScriptInstanceDataPtr)
       return GDExtensionScriptInstancePtr
     with Convention => C;
   script_instance_create3 : GDExtensionInterfaceScriptInstanceCreate3;

   --  Creates a placeholder script instance for a given script and instance.
   --  This interface is optional as a custom placeholder could also be created with script_instance_create().
   --  p_language: A pointer to a ScriptLanguage.
   --  p_script: A pointer to a Script.
   --  p_owner: A pointer to an Object.
   --  Returns: A pointer to a PlaceHolderScriptInstance object.
   --  Since 4.2.
   type GDExtensionInterfacePlaceholderScriptInstanceCreate is
     access function
       (p_language : GDExtensionObjectPtr;
        p_script   : GDExtensionObjectPtr;
        p_owner    : GDExtensionObjectPtr)
       return GDExtensionScriptInstancePtr
     with Convention => C;
   placeholder_script_instance_create : GDExtensionInterfacePlaceholderScriptInstanceCreate;

   --  Updates a placeholder script instance with the given properties and values.
   --  The passed in placeholder must be an instance of PlaceHolderScriptInstance
   --  such as the one returned by placeholder_script_instance_create().
   --  p_placeholder: A pointer to a PlaceHolderScriptInstance.
   --  p_properties: A pointer to an Array of Dictionary representing PropertyInfo.
   --  p_values: A pointer to a Dictionary mapping StringName to Variant values.
   --  Since 4.2.
   type GDExtensionInterfacePlaceholderScriptInstanceUpdate is
     access procedure
       (p_placeholder : GDExtensionScriptInstancePtr;
        p_properties  : GDExtensionConstTypePtr;
        p_values      : GDExtensionConstTypePtr)
     with Convention => C;
   placeholder_script_instance_update : GDExtensionInterfacePlaceholderScriptInstanceUpdate;

   --  Get the script instance data attached to this object.
   --  p_object: A pointer to the Object.
   --  p_language: A pointer to the language expected for this script instance.
   --  Returns: A GDExtensionScriptInstanceDataPtr that was attached to this object as part of
   --  script_instance_create.
   --  Since 4.2.
   type GDExtensionInterfaceObjectGetScriptInstance is
     access function
       (p_object   : GDExtensionConstObjectPtr;
        p_language : GDExtensionObjectPtr)
       return GDExtensionScriptInstanceDataPtr
     with Convention => C;
   object_get_script_instance : GDExtensionInterfaceObjectGetScriptInstance;

   --  Set the script instance attached to this object.
   --  p_object: A pointer to the Object.
   --  p_script_instance: A pointer to the script instance to attach to this object. Create a script instance
   --  through the latest version of "script_instance_create()".
   --  Since 4.5.
   type GDExtensionInterfaceObjectSetScriptInstance is
     access procedure
       (p_object          : GDExtensionObjectPtr;
        p_script_instance : GDExtensionScriptInstancePtr)
     with Convention => C;
   object_set_script_instance : GDExtensionInterfaceObjectSetScriptInstance;

   --  Creates a custom Callable object from a function pointer.
   --  Provided struct can be safely freed once the function returns.
   --  r_callable: A pointer that will receive the new Callable.
   --  p_callable_custom_info: The info required to construct a Callable.
   --  Since 4.3.
   type GDExtensionInterfaceCallableCustomCreate2 is
     access procedure
       (r_callable             : GDExtensionUninitializedTypePtr;
        p_callable_custom_info : access GDExtensionCallableCustomInfo2)
     with Convention => C;
   callable_custom_create2 : GDExtensionInterfaceCallableCustomCreate2;

   --  Retrieves the userdata pointer from a custom Callable.
   --  If the Callable is not a custom Callable or the token does not match the one provided to
   --  callable_custom_create() via GDExtensionCallableCustomInfo then NULL will be returned.
   --  p_callable: A pointer to a Callable.
   --  p_token: A pointer to an address that uniquely identifies the GDExtension.
   --  Returns: The userdata pointer given when creating this custom Callable.
   --  Since 4.2.
   type GDExtensionInterfaceCallableCustomGetUserdata is
     access function
       (p_callable : GDExtensionConstTypePtr;
        p_token    : System.Address)
       return System.Address
     with Convention => C;
   callable_custom_get_userdata : GDExtensionInterfaceCallableCustomGetUserdata;

   --  Constructs an Object of the requested class.
   --  The passed class must be a built-in godot class, or an already-registered extension class. In both cases,
   --  object_set_instance() should be called to fully initialize the object.
   --  If the type is a subtype of RefCounted, it already has a refcount of 1. The caller must take ownership the
   --  refcount and is responsible for decrementing it again when the object is no longer needed.
   --
   --  "NOTIFICATION_POSTINITIALIZE" must be sent after construction.
   --  p_classname: A pointer to a StringName with the class name.
   --  Returns: A pointer to the newly created Object.
   --  Since 4.7.
   type GDExtensionInterfaceClassdbConstructObject3 is
     access function
       (p_classname : GDExtensionConstStringNamePtr)
       return GDExtensionObjectPtr
     with Convention => C;
   classdb_construct_object3 : GDExtensionInterfaceClassdbConstructObject3;

   --  Gets a pointer to the MethodBind in ClassDB for the given class, method and hash.
   --  p_classname: A pointer to a StringName with the class name.
   --  p_methodname: A pointer to a StringName with the method name.
   --  p_hash: A hash representing the function signature.
   --  Returns: A pointer to the MethodBind from ClassDB.
   --  Since 4.1.
   type GDExtensionInterfaceClassdbGetMethodBind is
     access function
       (p_classname  : GDExtensionConstStringNamePtr;
        p_methodname : GDExtensionConstStringNamePtr;
        p_hash       : GDExtensionInt)
       return GDExtensionMethodBindPtr
     with Convention => C;
   classdb_get_method_bind : GDExtensionInterfaceClassdbGetMethodBind;

   --  Registers an extension class in the ClassDB.
   --  Provided struct can be safely freed once the function returns.
   --  p_library: A pointer the library received by the GDExtension's entry point function.
   --  p_class_name: A pointer to a StringName with the class name.
   --  p_parent_class_name: A pointer to a StringName with the parent class name.
   --  p_extension_funcs: A pointer to a GDExtensionClassCreationInfo6 struct.
   --  Since 4.7.
   type GDExtensionInterfaceClassdbRegisterExtensionClass6 is
     access procedure
       (p_library           : GDExtensionClassLibraryPtr;
        p_class_name        : GDExtensionConstStringNamePtr;
        p_parent_class_name : GDExtensionConstStringNamePtr;
        p_extension_funcs   : access constant GDExtensionClassCreationInfo6)
     with Convention => C;
   classdb_register_extension_class6 : GDExtensionInterfaceClassdbRegisterExtensionClass6;

   --  Registers a method on an extension class in the ClassDB.
   --  Provided struct can be safely freed once the function returns.
   --  p_library: A pointer the library received by the GDExtension's entry point function.
   --  p_class_name: A pointer to a StringName with the class name.
   --  p_method_info: A pointer to a GDExtensionClassMethodInfo struct.
   --  Since 4.1.
   type GDExtensionInterfaceClassdbRegisterExtensionClassMethod is
     access procedure
       (p_library     : GDExtensionClassLibraryPtr;
        p_class_name  : GDExtensionConstStringNamePtr;
        p_method_info : access constant GDExtensionClassMethodInfo)
     with Convention => C;
   classdb_register_extension_class_method : GDExtensionInterfaceClassdbRegisterExtensionClassMethod;

   --  Registers a virtual method on an extension class in ClassDB, that can be implemented by scripts or other
   --  extensions.
   --  Provided struct can be safely freed once the function returns.
   --  p_library: A pointer the library received by the GDExtension's entry point function.
   --  p_class_name: A pointer to a StringName with the class name.
   --  p_method_info: A pointer to a GDExtensionClassMethodInfo struct.
   --  Since 4.3.
   type GDExtensionInterfaceClassdbRegisterExtensionClassVirtualMethod is
     access procedure
       (p_library     : GDExtensionClassLibraryPtr;
        p_class_name  : GDExtensionConstStringNamePtr;
        p_method_info : access constant GDExtensionClassVirtualMethodInfo)
     with Convention => C;
   classdb_register_extension_class_virtual_method : GDExtensionInterfaceClassdbRegisterExtensionClassVirtualMethod;

   --  Registers an integer constant on an extension class in the ClassDB.
   --  Note about registering bitfield values (if p_is_bitfield is true): even though p_constant_value is signed,
   --  language bindings are
   --  advised to treat bitfields as uint64_t, since this is generally clearer and can prevent mistakes like
   --  using -1 for setting all bits.
   --  Language APIs should thus provide an abstraction that registers bitfields (uint64_t) separately from
   --  regular constants (int64_t).
   --  p_library: A pointer the library received by the GDExtension's entry point function.
   --  p_class_name: A pointer to a StringName with the class name.
   --  p_enum_name: A pointer to a StringName with the enum name.
   --  p_constant_name: A pointer to a StringName with the constant name.
   --  p_constant_value: The constant value.
   --  p_is_bitfield: Whether or not this constant is part of a bitfield.
   --  Since 4.1.
   type GDExtensionInterfaceClassdbRegisterExtensionClassIntegerConstant is
     access procedure
       (p_library        : GDExtensionClassLibraryPtr;
        p_class_name     : GDExtensionConstStringNamePtr;
        p_enum_name      : GDExtensionConstStringNamePtr;
        p_constant_name  : GDExtensionConstStringNamePtr;
        p_constant_value : GDExtensionInt;
        p_is_bitfield    : GDExtensionBool)
     with Convention => C;
   classdb_register_extension_class_integer_constant : GDExtensionInterfaceClassdbRegisterExtensionClassIntegerConstant;

   --  Registers a property on an extension class in the ClassDB.
   --  Provided struct can be safely freed once the function returns.
   --  p_library: A pointer the library received by the GDExtension's entry point function.
   --  p_class_name: A pointer to a StringName with the class name.
   --  p_info: A pointer to a GDExtensionPropertyInfo struct.
   --  p_setter: A pointer to a StringName with the name of the setter method.
   --  p_getter: A pointer to a StringName with the name of the getter method.
   --  Since 4.1.
   type GDExtensionInterfaceClassdbRegisterExtensionClassProperty is
     access procedure
       (p_library    : GDExtensionClassLibraryPtr;
        p_class_name : GDExtensionConstStringNamePtr;
        p_info       : access constant GDExtensionPropertyInfo;
        p_setter     : GDExtensionConstStringNamePtr;
        p_getter     : GDExtensionConstStringNamePtr)
     with Convention => C;
   classdb_register_extension_class_property : GDExtensionInterfaceClassdbRegisterExtensionClassProperty;

   --  Registers an indexed property on an extension class in the ClassDB.
   --  Provided struct can be safely freed once the function returns.
   --  p_library: A pointer the library received by the GDExtension's entry point function.
   --  p_class_name: A pointer to a StringName with the class name.
   --  p_info: A pointer to a GDExtensionPropertyInfo struct.
   --  p_setter: A pointer to a StringName with the name of the setter method.
   --  p_getter: A pointer to a StringName with the name of the getter method.
   --  p_index: The index to pass as the first argument to the getter and setter methods.
   --  Since 4.2.
   type GDExtensionInterfaceClassdbRegisterExtensionClassPropertyIndexed is
     access procedure
       (p_library    : GDExtensionClassLibraryPtr;
        p_class_name : GDExtensionConstStringNamePtr;
        p_info       : access constant GDExtensionPropertyInfo;
        p_setter     : GDExtensionConstStringNamePtr;
        p_getter     : GDExtensionConstStringNamePtr;
        p_index      : GDExtensionInt)
     with Convention => C;
   classdb_register_extension_class_property_indexed : GDExtensionInterfaceClassdbRegisterExtensionClassPropertyIndexed;

   --  Registers a property group on an extension class in the ClassDB.
   --  p_library: A pointer the library received by the GDExtension's entry point function.
   --  p_class_name: A pointer to a StringName with the class name.
   --  p_group_name: A pointer to a String with the group name.
   --  p_prefix: A pointer to a String with the prefix used by properties in this group.
   --  Since 4.1.
   type GDExtensionInterfaceClassdbRegisterExtensionClassPropertyGroup is
     access procedure
       (p_library    : GDExtensionClassLibraryPtr;
        p_class_name : GDExtensionConstStringNamePtr;
        p_group_name : GDExtensionConstStringPtr;
        p_prefix     : GDExtensionConstStringPtr)
     with Convention => C;
   classdb_register_extension_class_property_group : GDExtensionInterfaceClassdbRegisterExtensionClassPropertyGroup;

   --  Registers a property subgroup on an extension class in the ClassDB.
   --  p_library: A pointer the library received by the GDExtension's entry point function.
   --  p_class_name: A pointer to a StringName with the class name.
   --  p_subgroup_name: A pointer to a String with the subgroup name.
   --  p_prefix: A pointer to a String with the prefix used by properties in this subgroup.
   --  Since 4.1.
   type GDExtensionInterfaceClassdbRegisterExtensionClassPropertySubgroup is
     access procedure
       (p_library       : GDExtensionClassLibraryPtr;
        p_class_name    : GDExtensionConstStringNamePtr;
        p_subgroup_name : GDExtensionConstStringPtr;
        p_prefix        : GDExtensionConstStringPtr)
     with Convention => C;
   classdb_register_extension_class_property_subgroup :
     GDExtensionInterfaceClassdbRegisterExtensionClassPropertySubgroup;

   --  Registers a signal on an extension class in the ClassDB.
   --  Provided structs can be safely freed once the function returns.
   --  p_library: A pointer the library received by the GDExtension's entry point function.
   --  p_class_name: A pointer to a StringName with the class name.
   --  p_signal_name: A pointer to a StringName with the signal name.
   --  p_argument_info: A pointer to a GDExtensionPropertyInfo struct.
   --  p_argument_count: The number of arguments the signal receives.
   --  Since 4.1.
   type GDExtensionInterfaceClassdbRegisterExtensionClassSignal is
     access procedure
       (p_library        : GDExtensionClassLibraryPtr;
        p_class_name     : GDExtensionConstStringNamePtr;
        p_signal_name    : GDExtensionConstStringNamePtr;
        p_argument_info  : access constant GDExtensionPropertyInfo;
        p_argument_count : GDExtensionInt)
     with Convention => C;
   classdb_register_extension_class_signal : GDExtensionInterfaceClassdbRegisterExtensionClassSignal;

   --  Unregisters an extension class in the ClassDB.
   --  Unregistering a parent class before a class that inherits it will result in failure. Inheritors must be
   --  unregistered first.
   --  p_library: A pointer the library received by the GDExtension's entry point function.
   --  p_class_name: A pointer to a StringName with the class name.
   --  Since 4.1.
   type GDExtensionInterfaceClassdbUnregisterExtensionClass is
     access procedure
       (p_library    : GDExtensionClassLibraryPtr;
        p_class_name : GDExtensionConstStringNamePtr)
     with Convention => C;
   classdb_unregister_extension_class : GDExtensionInterfaceClassdbUnregisterExtensionClass;

   --  Gets the path to the current GDExtension library.
   --  p_library: A pointer the library received by the GDExtension's entry point function.
   --  r_path: A pointer to a String which will receive the path.
   --  Since 4.1.
   type GDExtensionInterfaceGetLibraryPath is
     access procedure
       (p_library : GDExtensionClassLibraryPtr;
        r_path    : GDExtensionUninitializedStringPtr)
     with Convention => C;
   get_library_path : GDExtensionInterfaceGetLibraryPath;

   --  Adds an editor plugin.
   --  It's safe to call during initialization.
   --  p_class_name: A pointer to a StringName with the name of a class (descending from EditorPlugin) which is
   --  already registered with ClassDB.
   --  Since 4.1.
   type GDExtensionInterfaceEditorAddPlugin is
     access procedure
       (p_class_name : GDExtensionConstStringNamePtr)
     with Convention => C;
   editor_add_plugin : GDExtensionInterfaceEditorAddPlugin;

   --  Removes an editor plugin.
   --  p_class_name: A pointer to a StringName with the name of a class that was previously added as an editor
   --  plugin.
   --  Since 4.1.
   type GDExtensionInterfaceEditorRemovePlugin is
     access procedure
       (p_class_name : GDExtensionConstStringNamePtr)
     with Convention => C;
   editor_remove_plugin : GDExtensionInterfaceEditorRemovePlugin;

   --  Loads new XML-formatted documentation data in the editor.
   --  The provided pointer can be immediately freed once the function returns.
   --  p_data: A pointer to a UTF-8 encoded C string (null terminated).
   --  Since 4.3.
   type GDExtensionInterfaceEditorHelpLoadXmlFromUtf8Chars is
     access procedure
       (p_data : Interfaces.C.Strings.chars_ptr)
     with Convention => C;
   editor_help_load_xml_from_utf8_chars : GDExtensionInterfaceEditorHelpLoadXmlFromUtf8Chars;

   --  Loads new XML-formatted documentation data in the editor.
   --  The provided pointer can be immediately freed once the function returns.
   --  p_data: A pointer to a UTF-8 encoded C string.
   --  p_size: The number of bytes (not code units).
   --  Since 4.3.
   type GDExtensionInterfaceEditorHelpLoadXmlFromUtf8CharsAndLen is
     access procedure
       (p_data : Interfaces.C.Strings.chars_ptr;
        p_size : GDExtensionInt)
     with Convention => C;
   editor_help_load_xml_from_utf8_chars_and_len : GDExtensionInterfaceEditorHelpLoadXmlFromUtf8CharsAndLen;

   --  Registers a callback that Godot can call to get the list of all classes (from ClassDB) that may be used by
   --  the calling GDExtension.
   --  This is used by the editor to generate a build profile (in "Tools" > "Engine Compilation Configuration
   --  Editor..." > "Detect from project"),
   --  in order to recompile Godot with only the classes used.
   --  In the provided callback, the GDExtension should provide the list of classes that _may_ be used
   --  statically, thus the time of invocation shouldn't matter.
   --  If a GDExtension doesn't register a callback, Godot will assume that it could be using any classes.
   --  p_library: A pointer the library received by the GDExtension's entry point function.
   --  p_callback: The callback to retrieve the list of classes used.
   --  Since 4.5.
   type GDExtensionInterfaceEditorRegisterGetClassesUsedCallback is
     access procedure
       (p_library  : GDExtensionClassLibraryPtr;
        p_callback : GDExtensionEditorGetClassesUsedCallback)
     with Convention => C;
   editor_register_get_classes_used_callback : GDExtensionInterfaceEditorRegisterGetClassesUsedCallback;

   --  Registers callbacks to be called at different phases of the main loop.
   --  p_library: A pointer the library received by the GDExtension's entry point function.
   --  p_callbacks: A pointer to the structure that contains the callbacks.
   --  Since 4.5.
   type GDExtensionInterfaceRegisterMainLoopCallbacks is
     access procedure
       (p_library   : GDExtensionClassLibraryPtr;
        p_callbacks : access constant GDExtensionMainLoopCallbacks)
     with Convention => C;
   register_main_loop_callbacks : GDExtensionInterfaceRegisterMainLoopCallbacks;

   --  Fill every interface function above from the engine.
   --  Returns the names of required functions (since <= MINIMUM_GODOT) the engine does not have, separated
   --  by spaces, or an empty string when all were found.
   function Load (Get_Proc_Address : GDExtensionInterfaceGetProcAddress) return String;

end Godot.Thin;
