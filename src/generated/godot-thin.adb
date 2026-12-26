--  GENERATED from gdextension_interface.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Ada.Strings.Unbounded;
with Ada.Unchecked_Conversion;

package body Godot.Thin is

   function Load (Get_Proc_Address : GDExtensionInterfaceGetProcAddress) return String is

      Missing : Ada.Strings.Unbounded.Unbounded_String;

      generic
         type Function_Access is private;
      procedure Bind (Target : out Function_Access; Name : String; Required : Boolean);

      procedure Bind (Target : out Function_Access; Name : String; Required : Boolean) is
         function Convert is new Ada.Unchecked_Conversion
           (Source => GDExtensionInterfaceFunctionPtr, Target => Function_Access);
         C_Name : aliased Interfaces.C.char_array := Interfaces.C.To_C (Name);
         Found  : constant GDExtensionInterfaceFunctionPtr :=
           Get_Proc_Address (Interfaces.C.Strings.To_Chars_Ptr (C_Name'Unchecked_Access));
      begin
         Target := Convert (Found);
         if Found = null and then Required then
            if Ada.Strings.Unbounded.Length (Missing) > 0 then
               Ada.Strings.Unbounded.Append (Missing, ' ');
            end if;
            Ada.Strings.Unbounded.Append (Missing, Name);
         end if;
      end Bind;

      procedure Bind_get_godot_version2 is new Bind
        (GDExtensionInterfaceGetGodotVersion2);
      procedure Bind_mem_alloc2 is new Bind
        (GDExtensionInterfaceMemAlloc2);
      procedure Bind_mem_realloc2 is new Bind
        (GDExtensionInterfaceMemRealloc2);
      procedure Bind_mem_free2 is new Bind
        (GDExtensionInterfaceMemFree2);
      procedure Bind_print_error is new Bind
        (GDExtensionInterfacePrintError);
      procedure Bind_print_error_with_message is new Bind
        (GDExtensionInterfacePrintErrorWithMessage);
      procedure Bind_print_warning is new Bind
        (GDExtensionInterfacePrintWarning);
      procedure Bind_print_warning_with_message is new Bind
        (GDExtensionInterfacePrintWarningWithMessage);
      procedure Bind_print_script_error is new Bind
        (GDExtensionInterfacePrintScriptError);
      procedure Bind_print_script_error_with_message is new Bind
        (GDExtensionInterfacePrintScriptErrorWithMessage);
      procedure Bind_get_native_struct_size is new Bind
        (GDExtensionInterfaceGetNativeStructSize);
      procedure Bind_variant_new_copy is new Bind
        (GDExtensionInterfaceVariantNewCopy);
      procedure Bind_variant_new_nil is new Bind
        (GDExtensionInterfaceVariantNewNil);
      procedure Bind_variant_destroy is new Bind
        (GDExtensionInterfaceVariantDestroy);
      procedure Bind_variant_call is new Bind
        (GDExtensionInterfaceVariantCall);
      procedure Bind_variant_call_static is new Bind
        (GDExtensionInterfaceVariantCallStatic);
      procedure Bind_variant_evaluate is new Bind
        (GDExtensionInterfaceVariantEvaluate);
      procedure Bind_variant_set is new Bind
        (GDExtensionInterfaceVariantSet);
      procedure Bind_variant_set_named is new Bind
        (GDExtensionInterfaceVariantSetNamed);
      procedure Bind_variant_set_keyed is new Bind
        (GDExtensionInterfaceVariantSetKeyed);
      procedure Bind_variant_set_indexed is new Bind
        (GDExtensionInterfaceVariantSetIndexed);
      procedure Bind_variant_get is new Bind
        (GDExtensionInterfaceVariantGet);
      procedure Bind_variant_get_named is new Bind
        (GDExtensionInterfaceVariantGetNamed);
      procedure Bind_variant_get_keyed is new Bind
        (GDExtensionInterfaceVariantGetKeyed);
      procedure Bind_variant_get_indexed is new Bind
        (GDExtensionInterfaceVariantGetIndexed);
      procedure Bind_variant_iter_init is new Bind
        (GDExtensionInterfaceVariantIterInit);
      procedure Bind_variant_iter_next is new Bind
        (GDExtensionInterfaceVariantIterNext);
      procedure Bind_variant_iter_get is new Bind
        (GDExtensionInterfaceVariantIterGet);
      procedure Bind_variant_hash is new Bind
        (GDExtensionInterfaceVariantHash);
      procedure Bind_variant_recursive_hash is new Bind
        (GDExtensionInterfaceVariantRecursiveHash);
      procedure Bind_variant_hash_compare is new Bind
        (GDExtensionInterfaceVariantHashCompare);
      procedure Bind_variant_booleanize is new Bind
        (GDExtensionInterfaceVariantBooleanize);
      procedure Bind_variant_duplicate is new Bind
        (GDExtensionInterfaceVariantDuplicate);
      procedure Bind_variant_stringify is new Bind
        (GDExtensionInterfaceVariantStringify);
      procedure Bind_variant_get_type is new Bind
        (GDExtensionInterfaceVariantGetType);
      procedure Bind_variant_has_method is new Bind
        (GDExtensionInterfaceVariantHasMethod);
      procedure Bind_variant_has_member is new Bind
        (GDExtensionInterfaceVariantHasMember);
      procedure Bind_variant_has_key is new Bind
        (GDExtensionInterfaceVariantHasKey);
      procedure Bind_variant_get_object_instance_id is new Bind
        (GDExtensionInterfaceVariantGetObjectInstanceId);
      procedure Bind_variant_get_type_name is new Bind
        (GDExtensionInterfaceVariantGetTypeName);
      procedure Bind_variant_get_type_by_name is new Bind
        (GDExtensionInterfaceVariantGetTypeByName);
      procedure Bind_variant_can_convert is new Bind
        (GDExtensionInterfaceVariantCanConvert);
      procedure Bind_variant_can_convert_strict is new Bind
        (GDExtensionInterfaceVariantCanConvertStrict);
      procedure Bind_get_variant_from_type_constructor is new Bind
        (GDExtensionInterfaceGetVariantFromTypeConstructor);
      procedure Bind_get_variant_to_type_constructor is new Bind
        (GDExtensionInterfaceGetVariantToTypeConstructor);
      procedure Bind_variant_get_ptr_internal_getter is new Bind
        (GDExtensionInterfaceVariantGetPtrInternalGetter);
      procedure Bind_variant_get_ptr_operator_evaluator is new Bind
        (GDExtensionInterfaceVariantGetPtrOperatorEvaluator);
      procedure Bind_variant_get_ptr_builtin_method is new Bind
        (GDExtensionInterfaceVariantGetPtrBuiltinMethod);
      procedure Bind_variant_get_ptr_constructor is new Bind
        (GDExtensionInterfaceVariantGetPtrConstructor);
      procedure Bind_variant_get_ptr_destructor is new Bind
        (GDExtensionInterfaceVariantGetPtrDestructor);
      procedure Bind_variant_construct is new Bind
        (GDExtensionInterfaceVariantConstruct);
      procedure Bind_variant_get_ptr_setter is new Bind
        (GDExtensionInterfaceVariantGetPtrSetter);
      procedure Bind_variant_get_ptr_getter is new Bind
        (GDExtensionInterfaceVariantGetPtrGetter);
      procedure Bind_variant_get_ptr_indexed_setter is new Bind
        (GDExtensionInterfaceVariantGetPtrIndexedSetter);
      procedure Bind_variant_get_ptr_indexed_getter is new Bind
        (GDExtensionInterfaceVariantGetPtrIndexedGetter);
      procedure Bind_variant_get_ptr_keyed_setter is new Bind
        (GDExtensionInterfaceVariantGetPtrKeyedSetter);
      procedure Bind_variant_get_ptr_keyed_getter is new Bind
        (GDExtensionInterfaceVariantGetPtrKeyedGetter);
      procedure Bind_variant_get_ptr_keyed_checker is new Bind
        (GDExtensionInterfaceVariantGetPtrKeyedChecker);
      procedure Bind_variant_get_constant_value is new Bind
        (GDExtensionInterfaceVariantGetConstantValue);
      procedure Bind_variant_get_ptr_utility_function is new Bind
        (GDExtensionInterfaceVariantGetPtrUtilityFunction);
      procedure Bind_string_new_with_latin1_chars is new Bind
        (GDExtensionInterfaceStringNewWithLatin1Chars);
      procedure Bind_string_new_with_utf8_chars is new Bind
        (GDExtensionInterfaceStringNewWithUtf8Chars);
      procedure Bind_string_new_with_utf16_chars is new Bind
        (GDExtensionInterfaceStringNewWithUtf16Chars);
      procedure Bind_string_new_with_utf32_chars is new Bind
        (GDExtensionInterfaceStringNewWithUtf32Chars);
      procedure Bind_string_new_with_wide_chars is new Bind
        (GDExtensionInterfaceStringNewWithWideChars);
      procedure Bind_string_new_with_latin1_chars_and_len is new Bind
        (GDExtensionInterfaceStringNewWithLatin1CharsAndLen);
      procedure Bind_string_new_with_utf8_chars_and_len2 is new Bind
        (GDExtensionInterfaceStringNewWithUtf8CharsAndLen2);
      procedure Bind_string_new_with_utf16_chars_and_len2 is new Bind
        (GDExtensionInterfaceStringNewWithUtf16CharsAndLen2);
      procedure Bind_string_new_with_utf32_chars_and_len is new Bind
        (GDExtensionInterfaceStringNewWithUtf32CharsAndLen);
      procedure Bind_string_new_with_wide_chars_and_len is new Bind
        (GDExtensionInterfaceStringNewWithWideCharsAndLen);
      procedure Bind_string_to_latin1_chars is new Bind
        (GDExtensionInterfaceStringToLatin1Chars);
      procedure Bind_string_to_utf8_chars is new Bind
        (GDExtensionInterfaceStringToUtf8Chars);
      procedure Bind_string_to_utf16_chars is new Bind
        (GDExtensionInterfaceStringToUtf16Chars);
      procedure Bind_string_to_utf32_chars is new Bind
        (GDExtensionInterfaceStringToUtf32Chars);
      procedure Bind_string_to_wide_chars is new Bind
        (GDExtensionInterfaceStringToWideChars);
      procedure Bind_string_operator_index is new Bind
        (GDExtensionInterfaceStringOperatorIndex);
      procedure Bind_string_operator_index_const is new Bind
        (GDExtensionInterfaceStringOperatorIndexConst);
      procedure Bind_string_operator_plus_eq_string is new Bind
        (GDExtensionInterfaceStringOperatorPlusEqString);
      procedure Bind_string_operator_plus_eq_char is new Bind
        (GDExtensionInterfaceStringOperatorPlusEqChar);
      procedure Bind_string_operator_plus_eq_cstr is new Bind
        (GDExtensionInterfaceStringOperatorPlusEqCstr);
      procedure Bind_string_operator_plus_eq_wcstr is new Bind
        (GDExtensionInterfaceStringOperatorPlusEqWcstr);
      procedure Bind_string_operator_plus_eq_c32str is new Bind
        (GDExtensionInterfaceStringOperatorPlusEqC32str);
      procedure Bind_string_resize is new Bind
        (GDExtensionInterfaceStringResize);
      procedure Bind_string_name_new_with_latin1_chars is new Bind
        (GDExtensionInterfaceStringNameNewWithLatin1Chars);
      procedure Bind_string_name_new_with_utf8_chars is new Bind
        (GDExtensionInterfaceStringNameNewWithUtf8Chars);
      procedure Bind_string_name_new_with_utf8_chars_and_len is new Bind
        (GDExtensionInterfaceStringNameNewWithUtf8CharsAndLen);
      procedure Bind_xml_parser_open_buffer is new Bind
        (GDExtensionInterfaceXmlParserOpenBuffer);
      procedure Bind_file_access_store_buffer is new Bind
        (GDExtensionInterfaceFileAccessStoreBuffer);
      procedure Bind_file_access_get_buffer is new Bind
        (GDExtensionInterfaceFileAccessGetBuffer);
      procedure Bind_image_ptrw is new Bind
        (GDExtensionInterfaceImagePtrw);
      procedure Bind_image_ptr is new Bind
        (GDExtensionInterfaceImagePtr);
      procedure Bind_worker_thread_pool_add_native_group_task is new Bind
        (GDExtensionInterfaceWorkerThreadPoolAddNativeGroupTask);
      procedure Bind_worker_thread_pool_add_native_task is new Bind
        (GDExtensionInterfaceWorkerThreadPoolAddNativeTask);
      procedure Bind_packed_byte_array_operator_index is new Bind
        (GDExtensionInterfacePackedByteArrayOperatorIndex);
      procedure Bind_packed_byte_array_operator_index_const is new Bind
        (GDExtensionInterfacePackedByteArrayOperatorIndexConst);
      procedure Bind_packed_float32_array_operator_index is new Bind
        (GDExtensionInterfacePackedFloat32ArrayOperatorIndex);
      procedure Bind_packed_float32_array_operator_index_const is new Bind
        (GDExtensionInterfacePackedFloat32ArrayOperatorIndexConst);
      procedure Bind_packed_float64_array_operator_index is new Bind
        (GDExtensionInterfacePackedFloat64ArrayOperatorIndex);
      procedure Bind_packed_float64_array_operator_index_const is new Bind
        (GDExtensionInterfacePackedFloat64ArrayOperatorIndexConst);
      procedure Bind_packed_int32_array_operator_index is new Bind
        (GDExtensionInterfacePackedInt32ArrayOperatorIndex);
      procedure Bind_packed_int32_array_operator_index_const is new Bind
        (GDExtensionInterfacePackedInt32ArrayOperatorIndexConst);
      procedure Bind_packed_int64_array_operator_index is new Bind
        (GDExtensionInterfacePackedInt64ArrayOperatorIndex);
      procedure Bind_packed_int64_array_operator_index_const is new Bind
        (GDExtensionInterfacePackedInt64ArrayOperatorIndexConst);
      procedure Bind_packed_string_array_operator_index is new Bind
        (GDExtensionInterfacePackedStringArrayOperatorIndex);
      procedure Bind_packed_string_array_operator_index_const is new Bind
        (GDExtensionInterfacePackedStringArrayOperatorIndexConst);
      procedure Bind_packed_vector2_array_operator_index is new Bind
        (GDExtensionInterfacePackedVector2ArrayOperatorIndex);
      procedure Bind_packed_vector2_array_operator_index_const is new Bind
        (GDExtensionInterfacePackedVector2ArrayOperatorIndexConst);
      procedure Bind_packed_vector3_array_operator_index is new Bind
        (GDExtensionInterfacePackedVector3ArrayOperatorIndex);
      procedure Bind_packed_vector3_array_operator_index_const is new Bind
        (GDExtensionInterfacePackedVector3ArrayOperatorIndexConst);
      procedure Bind_packed_vector4_array_operator_index is new Bind
        (GDExtensionInterfacePackedVector4ArrayOperatorIndex);
      procedure Bind_packed_vector4_array_operator_index_const is new Bind
        (GDExtensionInterfacePackedVector4ArrayOperatorIndexConst);
      procedure Bind_packed_color_array_operator_index is new Bind
        (GDExtensionInterfacePackedColorArrayOperatorIndex);
      procedure Bind_packed_color_array_operator_index_const is new Bind
        (GDExtensionInterfacePackedColorArrayOperatorIndexConst);
      procedure Bind_array_operator_index is new Bind
        (GDExtensionInterfaceArrayOperatorIndex);
      procedure Bind_array_operator_index_const is new Bind
        (GDExtensionInterfaceArrayOperatorIndexConst);
      procedure Bind_array_set_typed is new Bind
        (GDExtensionInterfaceArraySetTyped);
      procedure Bind_dictionary_operator_index is new Bind
        (GDExtensionInterfaceDictionaryOperatorIndex);
      procedure Bind_dictionary_operator_index_const is new Bind
        (GDExtensionInterfaceDictionaryOperatorIndexConst);
      procedure Bind_dictionary_set_typed is new Bind
        (GDExtensionInterfaceDictionarySetTyped);
      procedure Bind_object_method_bind_call is new Bind
        (GDExtensionInterfaceObjectMethodBindCall);
      procedure Bind_object_method_bind_ptrcall is new Bind
        (GDExtensionInterfaceObjectMethodBindPtrcall);
      procedure Bind_object_destroy is new Bind
        (GDExtensionInterfaceObjectDestroy);
      procedure Bind_global_get_singleton is new Bind
        (GDExtensionInterfaceGlobalGetSingleton);
      procedure Bind_object_get_instance_binding is new Bind
        (GDExtensionInterfaceObjectGetInstanceBinding);
      procedure Bind_object_set_instance_binding is new Bind
        (GDExtensionInterfaceObjectSetInstanceBinding);
      procedure Bind_object_free_instance_binding is new Bind
        (GDExtensionInterfaceObjectFreeInstanceBinding);
      procedure Bind_object_set_instance is new Bind
        (GDExtensionInterfaceObjectSetInstance);
      procedure Bind_object_get_class_name is new Bind
        (GDExtensionInterfaceObjectGetClassName);
      procedure Bind_object_get_instance_from_id is new Bind
        (GDExtensionInterfaceObjectGetInstanceFromId);
      procedure Bind_object_get_instance_id is new Bind
        (GDExtensionInterfaceObjectGetInstanceId);
      procedure Bind_object_has_script_method is new Bind
        (GDExtensionInterfaceObjectHasScriptMethod);
      procedure Bind_object_call_script_method is new Bind
        (GDExtensionInterfaceObjectCallScriptMethod);
      procedure Bind_ref_get_object is new Bind
        (GDExtensionInterfaceRefGetObject);
      procedure Bind_ref_set_object is new Bind
        (GDExtensionInterfaceRefSetObject);
      procedure Bind_script_instance_create3 is new Bind
        (GDExtensionInterfaceScriptInstanceCreate3);
      procedure Bind_placeholder_script_instance_create is new Bind
        (GDExtensionInterfacePlaceholderScriptInstanceCreate);
      procedure Bind_placeholder_script_instance_update is new Bind
        (GDExtensionInterfacePlaceholderScriptInstanceUpdate);
      procedure Bind_object_get_script_instance is new Bind
        (GDExtensionInterfaceObjectGetScriptInstance);
      procedure Bind_object_set_script_instance is new Bind
        (GDExtensionInterfaceObjectSetScriptInstance);
      procedure Bind_callable_custom_create2 is new Bind
        (GDExtensionInterfaceCallableCustomCreate2);
      procedure Bind_callable_custom_get_userdata is new Bind
        (GDExtensionInterfaceCallableCustomGetUserdata);
      procedure Bind_classdb_construct_object3 is new Bind
        (GDExtensionInterfaceClassdbConstructObject3);
      procedure Bind_classdb_get_method_bind is new Bind
        (GDExtensionInterfaceClassdbGetMethodBind);
      procedure Bind_classdb_register_extension_class6 is new Bind
        (GDExtensionInterfaceClassdbRegisterExtensionClass6);
      procedure Bind_classdb_register_extension_class_method is new Bind
        (GDExtensionInterfaceClassdbRegisterExtensionClassMethod);
      procedure Bind_classdb_register_extension_class_virtual_method is new Bind
        (GDExtensionInterfaceClassdbRegisterExtensionClassVirtualMethod);
      procedure Bind_classdb_register_extension_class_integer_constant is new Bind
        (GDExtensionInterfaceClassdbRegisterExtensionClassIntegerConstant);
      procedure Bind_classdb_register_extension_class_property is new Bind
        (GDExtensionInterfaceClassdbRegisterExtensionClassProperty);
      procedure Bind_classdb_register_extension_class_property_indexed is new Bind
        (GDExtensionInterfaceClassdbRegisterExtensionClassPropertyIndexed);
      procedure Bind_classdb_register_extension_class_property_group is new Bind
        (GDExtensionInterfaceClassdbRegisterExtensionClassPropertyGroup);
      procedure Bind_classdb_register_extension_class_property_subgroup is new Bind
        (GDExtensionInterfaceClassdbRegisterExtensionClassPropertySubgroup);
      procedure Bind_classdb_register_extension_class_signal is new Bind
        (GDExtensionInterfaceClassdbRegisterExtensionClassSignal);
      procedure Bind_classdb_unregister_extension_class is new Bind
        (GDExtensionInterfaceClassdbUnregisterExtensionClass);
      procedure Bind_get_library_path is new Bind
        (GDExtensionInterfaceGetLibraryPath);
      procedure Bind_editor_add_plugin is new Bind
        (GDExtensionInterfaceEditorAddPlugin);
      procedure Bind_editor_remove_plugin is new Bind
        (GDExtensionInterfaceEditorRemovePlugin);
      procedure Bind_editor_help_load_xml_from_utf8_chars is new Bind
        (GDExtensionInterfaceEditorHelpLoadXmlFromUtf8Chars);
      procedure Bind_editor_help_load_xml_from_utf8_chars_and_len is new Bind
        (GDExtensionInterfaceEditorHelpLoadXmlFromUtf8CharsAndLen);
      procedure Bind_editor_register_get_classes_used_callback is new Bind
        (GDExtensionInterfaceEditorRegisterGetClassesUsedCallback);
      procedure Bind_register_main_loop_callbacks is new Bind
        (GDExtensionInterfaceRegisterMainLoopCallbacks);

   begin
      Bind_get_godot_version2 (get_godot_version2, "get_godot_version2", Required => True);
      Bind_mem_alloc2 (mem_alloc2, "mem_alloc2", Required => True);
      Bind_mem_realloc2 (mem_realloc2, "mem_realloc2", Required => True);
      Bind_mem_free2 (mem_free2, "mem_free2", Required => True);
      Bind_print_error (print_error, "print_error", Required => True);
      Bind_print_error_with_message (print_error_with_message, "print_error_with_message", Required => True);
      Bind_print_warning (print_warning, "print_warning", Required => True);
      Bind_print_warning_with_message (print_warning_with_message, "print_warning_with_message", Required => True);
      Bind_print_script_error (print_script_error, "print_script_error", Required => True);
      Bind_print_script_error_with_message
        (print_script_error_with_message,
         "print_script_error_with_message",
         Required => True);
      Bind_get_native_struct_size (get_native_struct_size, "get_native_struct_size", Required => True);
      Bind_variant_new_copy (variant_new_copy, "variant_new_copy", Required => True);
      Bind_variant_new_nil (variant_new_nil, "variant_new_nil", Required => True);
      Bind_variant_destroy (variant_destroy, "variant_destroy", Required => True);
      Bind_variant_call (variant_call, "variant_call", Required => True);
      Bind_variant_call_static (variant_call_static, "variant_call_static", Required => True);
      Bind_variant_evaluate (variant_evaluate, "variant_evaluate", Required => True);
      Bind_variant_set (variant_set, "variant_set", Required => True);
      Bind_variant_set_named (variant_set_named, "variant_set_named", Required => True);
      Bind_variant_set_keyed (variant_set_keyed, "variant_set_keyed", Required => True);
      Bind_variant_set_indexed (variant_set_indexed, "variant_set_indexed", Required => True);
      Bind_variant_get (variant_get, "variant_get", Required => True);
      Bind_variant_get_named (variant_get_named, "variant_get_named", Required => True);
      Bind_variant_get_keyed (variant_get_keyed, "variant_get_keyed", Required => True);
      Bind_variant_get_indexed (variant_get_indexed, "variant_get_indexed", Required => True);
      Bind_variant_iter_init (variant_iter_init, "variant_iter_init", Required => True);
      Bind_variant_iter_next (variant_iter_next, "variant_iter_next", Required => True);
      Bind_variant_iter_get (variant_iter_get, "variant_iter_get", Required => True);
      Bind_variant_hash (variant_hash, "variant_hash", Required => True);
      Bind_variant_recursive_hash (variant_recursive_hash, "variant_recursive_hash", Required => True);
      Bind_variant_hash_compare (variant_hash_compare, "variant_hash_compare", Required => True);
      Bind_variant_booleanize (variant_booleanize, "variant_booleanize", Required => True);
      Bind_variant_duplicate (variant_duplicate, "variant_duplicate", Required => True);
      Bind_variant_stringify (variant_stringify, "variant_stringify", Required => True);
      Bind_variant_get_type (variant_get_type, "variant_get_type", Required => True);
      Bind_variant_has_method (variant_has_method, "variant_has_method", Required => True);
      Bind_variant_has_member (variant_has_member, "variant_has_member", Required => True);
      Bind_variant_has_key (variant_has_key, "variant_has_key", Required => True);
      Bind_variant_get_object_instance_id
        (variant_get_object_instance_id,
         "variant_get_object_instance_id",
         Required => True);
      Bind_variant_get_type_name (variant_get_type_name, "variant_get_type_name", Required => True);
      Bind_variant_get_type_by_name (variant_get_type_by_name, "variant_get_type_by_name", Required => True);
      Bind_variant_can_convert (variant_can_convert, "variant_can_convert", Required => True);
      Bind_variant_can_convert_strict (variant_can_convert_strict, "variant_can_convert_strict", Required => True);
      Bind_get_variant_from_type_constructor
        (get_variant_from_type_constructor,
         "get_variant_from_type_constructor",
         Required => True);
      Bind_get_variant_to_type_constructor
        (get_variant_to_type_constructor,
         "get_variant_to_type_constructor",
         Required => True);
      Bind_variant_get_ptr_internal_getter
        (variant_get_ptr_internal_getter,
         "variant_get_ptr_internal_getter",
         Required => True);
      Bind_variant_get_ptr_operator_evaluator
        (variant_get_ptr_operator_evaluator,
         "variant_get_ptr_operator_evaluator",
         Required => True);
      Bind_variant_get_ptr_builtin_method
        (variant_get_ptr_builtin_method,
         "variant_get_ptr_builtin_method",
         Required => True);
      Bind_variant_get_ptr_constructor (variant_get_ptr_constructor, "variant_get_ptr_constructor", Required => True);
      Bind_variant_get_ptr_destructor (variant_get_ptr_destructor, "variant_get_ptr_destructor", Required => True);
      Bind_variant_construct (variant_construct, "variant_construct", Required => True);
      Bind_variant_get_ptr_setter (variant_get_ptr_setter, "variant_get_ptr_setter", Required => True);
      Bind_variant_get_ptr_getter (variant_get_ptr_getter, "variant_get_ptr_getter", Required => True);
      Bind_variant_get_ptr_indexed_setter
        (variant_get_ptr_indexed_setter,
         "variant_get_ptr_indexed_setter",
         Required => True);
      Bind_variant_get_ptr_indexed_getter
        (variant_get_ptr_indexed_getter,
         "variant_get_ptr_indexed_getter",
         Required => True);
      Bind_variant_get_ptr_keyed_setter
        (variant_get_ptr_keyed_setter,
         "variant_get_ptr_keyed_setter",
         Required => True);
      Bind_variant_get_ptr_keyed_getter
        (variant_get_ptr_keyed_getter,
         "variant_get_ptr_keyed_getter",
         Required => True);
      Bind_variant_get_ptr_keyed_checker
        (variant_get_ptr_keyed_checker,
         "variant_get_ptr_keyed_checker",
         Required => True);
      Bind_variant_get_constant_value (variant_get_constant_value, "variant_get_constant_value", Required => True);
      Bind_variant_get_ptr_utility_function
        (variant_get_ptr_utility_function,
         "variant_get_ptr_utility_function",
         Required => True);
      Bind_string_new_with_latin1_chars
        (string_new_with_latin1_chars,
         "string_new_with_latin1_chars",
         Required => True);
      Bind_string_new_with_utf8_chars (string_new_with_utf8_chars, "string_new_with_utf8_chars", Required => True);
      Bind_string_new_with_utf16_chars (string_new_with_utf16_chars, "string_new_with_utf16_chars", Required => True);
      Bind_string_new_with_utf32_chars (string_new_with_utf32_chars, "string_new_with_utf32_chars", Required => True);
      Bind_string_new_with_wide_chars (string_new_with_wide_chars, "string_new_with_wide_chars", Required => True);
      Bind_string_new_with_latin1_chars_and_len
        (string_new_with_latin1_chars_and_len,
         "string_new_with_latin1_chars_and_len",
         Required => True);
      Bind_string_new_with_utf8_chars_and_len2
        (string_new_with_utf8_chars_and_len2,
         "string_new_with_utf8_chars_and_len2",
         Required => True);
      Bind_string_new_with_utf16_chars_and_len2
        (string_new_with_utf16_chars_and_len2,
         "string_new_with_utf16_chars_and_len2",
         Required => True);
      Bind_string_new_with_utf32_chars_and_len
        (string_new_with_utf32_chars_and_len,
         "string_new_with_utf32_chars_and_len",
         Required => True);
      Bind_string_new_with_wide_chars_and_len
        (string_new_with_wide_chars_and_len,
         "string_new_with_wide_chars_and_len",
         Required => True);
      Bind_string_to_latin1_chars (string_to_latin1_chars, "string_to_latin1_chars", Required => True);
      Bind_string_to_utf8_chars (string_to_utf8_chars, "string_to_utf8_chars", Required => True);
      Bind_string_to_utf16_chars (string_to_utf16_chars, "string_to_utf16_chars", Required => True);
      Bind_string_to_utf32_chars (string_to_utf32_chars, "string_to_utf32_chars", Required => True);
      Bind_string_to_wide_chars (string_to_wide_chars, "string_to_wide_chars", Required => True);
      Bind_string_operator_index (string_operator_index, "string_operator_index", Required => True);
      Bind_string_operator_index_const (string_operator_index_const, "string_operator_index_const", Required => True);
      Bind_string_operator_plus_eq_string
        (string_operator_plus_eq_string,
         "string_operator_plus_eq_string",
         Required => True);
      Bind_string_operator_plus_eq_char
        (string_operator_plus_eq_char,
         "string_operator_plus_eq_char",
         Required => True);
      Bind_string_operator_plus_eq_cstr
        (string_operator_plus_eq_cstr,
         "string_operator_plus_eq_cstr",
         Required => True);
      Bind_string_operator_plus_eq_wcstr
        (string_operator_plus_eq_wcstr,
         "string_operator_plus_eq_wcstr",
         Required => True);
      Bind_string_operator_plus_eq_c32str
        (string_operator_plus_eq_c32str,
         "string_operator_plus_eq_c32str",
         Required => True);
      Bind_string_resize (string_resize, "string_resize", Required => True);
      Bind_string_name_new_with_latin1_chars
        (string_name_new_with_latin1_chars,
         "string_name_new_with_latin1_chars",
         Required => True);
      Bind_string_name_new_with_utf8_chars
        (string_name_new_with_utf8_chars,
         "string_name_new_with_utf8_chars",
         Required => True);
      Bind_string_name_new_with_utf8_chars_and_len
        (string_name_new_with_utf8_chars_and_len,
         "string_name_new_with_utf8_chars_and_len",
         Required => True);
      Bind_xml_parser_open_buffer (xml_parser_open_buffer, "xml_parser_open_buffer", Required => True);
      Bind_file_access_store_buffer (file_access_store_buffer, "file_access_store_buffer", Required => True);
      Bind_file_access_get_buffer (file_access_get_buffer, "file_access_get_buffer", Required => True);
      Bind_image_ptrw (image_ptrw, "image_ptrw", Required => True);
      Bind_image_ptr (image_ptr, "image_ptr", Required => True);
      Bind_worker_thread_pool_add_native_group_task
        (worker_thread_pool_add_native_group_task,
         "worker_thread_pool_add_native_group_task",
         Required => True);
      Bind_worker_thread_pool_add_native_task
        (worker_thread_pool_add_native_task,
         "worker_thread_pool_add_native_task",
         Required => True);
      Bind_packed_byte_array_operator_index
        (packed_byte_array_operator_index,
         "packed_byte_array_operator_index",
         Required => True);
      Bind_packed_byte_array_operator_index_const
        (packed_byte_array_operator_index_const,
         "packed_byte_array_operator_index_const",
         Required => True);
      Bind_packed_float32_array_operator_index
        (packed_float32_array_operator_index,
         "packed_float32_array_operator_index",
         Required => True);
      Bind_packed_float32_array_operator_index_const
        (packed_float32_array_operator_index_const,
         "packed_float32_array_operator_index_const",
         Required => True);
      Bind_packed_float64_array_operator_index
        (packed_float64_array_operator_index,
         "packed_float64_array_operator_index",
         Required => True);
      Bind_packed_float64_array_operator_index_const
        (packed_float64_array_operator_index_const,
         "packed_float64_array_operator_index_const",
         Required => True);
      Bind_packed_int32_array_operator_index
        (packed_int32_array_operator_index,
         "packed_int32_array_operator_index",
         Required => True);
      Bind_packed_int32_array_operator_index_const
        (packed_int32_array_operator_index_const,
         "packed_int32_array_operator_index_const",
         Required => True);
      Bind_packed_int64_array_operator_index
        (packed_int64_array_operator_index,
         "packed_int64_array_operator_index",
         Required => True);
      Bind_packed_int64_array_operator_index_const
        (packed_int64_array_operator_index_const,
         "packed_int64_array_operator_index_const",
         Required => True);
      Bind_packed_string_array_operator_index
        (packed_string_array_operator_index,
         "packed_string_array_operator_index",
         Required => True);
      Bind_packed_string_array_operator_index_const
        (packed_string_array_operator_index_const,
         "packed_string_array_operator_index_const",
         Required => True);
      Bind_packed_vector2_array_operator_index
        (packed_vector2_array_operator_index,
         "packed_vector2_array_operator_index",
         Required => True);
      Bind_packed_vector2_array_operator_index_const
        (packed_vector2_array_operator_index_const,
         "packed_vector2_array_operator_index_const",
         Required => True);
      Bind_packed_vector3_array_operator_index
        (packed_vector3_array_operator_index,
         "packed_vector3_array_operator_index",
         Required => True);
      Bind_packed_vector3_array_operator_index_const
        (packed_vector3_array_operator_index_const,
         "packed_vector3_array_operator_index_const",
         Required => True);
      Bind_packed_vector4_array_operator_index
        (packed_vector4_array_operator_index,
         "packed_vector4_array_operator_index",
         Required => True);
      Bind_packed_vector4_array_operator_index_const
        (packed_vector4_array_operator_index_const,
         "packed_vector4_array_operator_index_const",
         Required => True);
      Bind_packed_color_array_operator_index
        (packed_color_array_operator_index,
         "packed_color_array_operator_index",
         Required => True);
      Bind_packed_color_array_operator_index_const
        (packed_color_array_operator_index_const,
         "packed_color_array_operator_index_const",
         Required => True);
      Bind_array_operator_index (array_operator_index, "array_operator_index", Required => True);
      Bind_array_operator_index_const (array_operator_index_const, "array_operator_index_const", Required => True);
      Bind_array_set_typed (array_set_typed, "array_set_typed", Required => True);
      Bind_dictionary_operator_index (dictionary_operator_index, "dictionary_operator_index", Required => True);
      Bind_dictionary_operator_index_const
        (dictionary_operator_index_const,
         "dictionary_operator_index_const",
         Required => True);
      Bind_dictionary_set_typed (dictionary_set_typed, "dictionary_set_typed", Required => True);
      Bind_object_method_bind_call (object_method_bind_call, "object_method_bind_call", Required => True);
      Bind_object_method_bind_ptrcall (object_method_bind_ptrcall, "object_method_bind_ptrcall", Required => True);
      Bind_object_destroy (object_destroy, "object_destroy", Required => True);
      Bind_global_get_singleton (global_get_singleton, "global_get_singleton", Required => True);
      Bind_object_get_instance_binding (object_get_instance_binding, "object_get_instance_binding", Required => True);
      Bind_object_set_instance_binding (object_set_instance_binding, "object_set_instance_binding", Required => True);
      Bind_object_free_instance_binding
        (object_free_instance_binding,
         "object_free_instance_binding",
         Required => True);
      Bind_object_set_instance (object_set_instance, "object_set_instance", Required => True);
      Bind_object_get_class_name (object_get_class_name, "object_get_class_name", Required => True);
      Bind_object_get_instance_from_id (object_get_instance_from_id, "object_get_instance_from_id", Required => True);
      Bind_object_get_instance_id (object_get_instance_id, "object_get_instance_id", Required => True);
      Bind_object_has_script_method (object_has_script_method, "object_has_script_method", Required => True);
      Bind_object_call_script_method (object_call_script_method, "object_call_script_method", Required => True);
      Bind_ref_get_object (ref_get_object, "ref_get_object", Required => True);
      Bind_ref_set_object (ref_set_object, "ref_set_object", Required => True);
      Bind_script_instance_create3 (script_instance_create3, "script_instance_create3", Required => True);
      Bind_placeholder_script_instance_create
        (placeholder_script_instance_create,
         "placeholder_script_instance_create",
         Required => True);
      Bind_placeholder_script_instance_update
        (placeholder_script_instance_update,
         "placeholder_script_instance_update",
         Required => True);
      Bind_object_get_script_instance (object_get_script_instance, "object_get_script_instance", Required => True);
      Bind_object_set_script_instance (object_set_script_instance, "object_set_script_instance", Required => True);
      Bind_callable_custom_create2 (callable_custom_create2, "callable_custom_create2", Required => True);
      Bind_callable_custom_get_userdata
        (callable_custom_get_userdata,
         "callable_custom_get_userdata",
         Required => True);
      Bind_classdb_construct_object3 (classdb_construct_object3, "classdb_construct_object3", Required => True);
      Bind_classdb_get_method_bind (classdb_get_method_bind, "classdb_get_method_bind", Required => True);
      Bind_classdb_register_extension_class6
        (classdb_register_extension_class6,
         "classdb_register_extension_class6",
         Required => True);
      Bind_classdb_register_extension_class_method
        (classdb_register_extension_class_method,
         "classdb_register_extension_class_method",
         Required => True);
      Bind_classdb_register_extension_class_virtual_method
        (classdb_register_extension_class_virtual_method,
         "classdb_register_extension_class_virtual_method",
         Required => True);
      Bind_classdb_register_extension_class_integer_constant
        (classdb_register_extension_class_integer_constant,
         "classdb_register_extension_class_integer_constant",
         Required => True);
      Bind_classdb_register_extension_class_property
        (classdb_register_extension_class_property,
         "classdb_register_extension_class_property",
         Required => True);
      Bind_classdb_register_extension_class_property_indexed
        (classdb_register_extension_class_property_indexed,
         "classdb_register_extension_class_property_indexed",
         Required => True);
      Bind_classdb_register_extension_class_property_group
        (classdb_register_extension_class_property_group,
         "classdb_register_extension_class_property_group",
         Required => True);
      Bind_classdb_register_extension_class_property_subgroup
        (classdb_register_extension_class_property_subgroup,
         "classdb_register_extension_class_property_subgroup",
         Required => True);
      Bind_classdb_register_extension_class_signal
        (classdb_register_extension_class_signal,
         "classdb_register_extension_class_signal",
         Required => True);
      Bind_classdb_unregister_extension_class
        (classdb_unregister_extension_class,
         "classdb_unregister_extension_class",
         Required => True);
      Bind_get_library_path (get_library_path, "get_library_path", Required => True);
      Bind_editor_add_plugin (editor_add_plugin, "editor_add_plugin", Required => True);
      Bind_editor_remove_plugin (editor_remove_plugin, "editor_remove_plugin", Required => True);
      Bind_editor_help_load_xml_from_utf8_chars
        (editor_help_load_xml_from_utf8_chars,
         "editor_help_load_xml_from_utf8_chars",
         Required => True);
      Bind_editor_help_load_xml_from_utf8_chars_and_len
        (editor_help_load_xml_from_utf8_chars_and_len,
         "editor_help_load_xml_from_utf8_chars_and_len",
         Required => True);
      Bind_editor_register_get_classes_used_callback
        (editor_register_get_classes_used_callback,
         "editor_register_get_classes_used_callback",
         Required => True);
      Bind_register_main_loop_callbacks
        (register_main_loop_callbacks,
         "register_main_loop_callbacks",
         Required => True);
      return Ada.Strings.Unbounded.To_String (Missing);
   end Load;

end Godot.Thin;
