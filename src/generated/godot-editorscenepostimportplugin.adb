--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Node;
with Godot.Resource;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.EditorScenePostImportPlugin;

package body Godot.EditorScenePostImportPlugin is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorScenePostImportPlugin'Class is
   begin
      return EditorScenePostImportPlugin'Class (Runtime.Construct_Object ("EditorScenePostImportPlugin",
        EditorScenePostImportPlugin'Tag));
   end Create;

   Get_Option_Value_Bind : Runtime.Method_Cache;

   function Get_Option_Value
     (Self : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin;
      Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Option_Value_Bind, "EditorScenePostImportPlugin", "get_option_value", 2760726917,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Option_Value;

   Add_Import_Option_Bind : Runtime.Method_Cache;

   procedure Add_Import_Option
     (Self  : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin;
      Name  : Godot.GString;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Add_Import_Option_Bind, "EditorScenePostImportPlugin", "add_import_option", 402577236,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Add_Import_Option;

   Add_Import_Option_Advanced_Bind : Runtime.Method_Cache;

   procedure Add_Import_Option_Advanced
     (Self          : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin;
      Type_Value    : Godot.Variant_Type;
      Name          : Godot.GString;
      Default_Value : Godot.Variant;
      Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
      Hint_String   : Godot.GString := "";
      Usage_Flags   : Integer := 6) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Variant_Type'Enum_Rep (Type_Value);
      Hint_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.PropertyHint'Enum_Rep (Hint);
      Usage_Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Usage_Flags);
   begin
      Runtime.Call (Add_Import_Option_Advanced_Bind, "EditorScenePostImportPlugin", "add_import_option_advanced",
         3674075649, Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address, Name.Value.Native'Address,
         Default_Value.Value.Native'Address, Hint_Argument'Address, Hint_String.Value.Native'Address,
         Usage_Flags_Argument'Address], System.Null_Address);
   end Add_Import_Option_Advanced;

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
      Get_Internal_Import_Options_Callback :
        access procedure
          (Self     : in out Extended;
           Category : Integer) := Get_Internal_Import_Options;
      procedure Get_Internal_Import_Options_Thunk
        is new Godot.Virtuals.EditorScenePostImportPlugin.Get_Internal_Import_Options
          (Extended, Get_Internal_Import_Options_Callback);
      Get_Internal_Option_Visibility_Callback :
        access function
          (Self          : in out Extended;
           Category      : Integer;
           For_Animation : Boolean;
           Option        : Godot.GString)
          return Godot.Variant := Get_Internal_Option_Visibility;
      procedure Get_Internal_Option_Visibility_Thunk
        is new Godot.Virtuals.EditorScenePostImportPlugin.Get_Internal_Option_Visibility
          (Extended, Get_Internal_Option_Visibility_Callback);
      Get_Internal_Option_Update_View_Required_Callback :
        access function
          (Self     : in out Extended;
           Category : Integer;
           Option   : Godot.GString)
          return Godot.Variant := Get_Internal_Option_Update_View_Required;
      procedure Get_Internal_Option_Update_View_Required_Thunk
        is new Godot.Virtuals.EditorScenePostImportPlugin.Get_Internal_Option_Update_View_Required
          (Extended, Get_Internal_Option_Update_View_Required_Callback);
      Internal_Process_Callback :
        access procedure
          (Self           : in out Extended;
           Category       : Integer;
           Base_Node      : Godot.Node.Node'Class;
           Node_Value     : Godot.Node.Node'Class;
           Resource_Value : Godot.Resource.Resource'Class) := Internal_Process;
      procedure Internal_Process_Thunk
        is new Godot.Virtuals.EditorScenePostImportPlugin.Internal_Process
          (Extended, Internal_Process_Callback);
      Get_Import_Options_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Get_Import_Options;
      procedure Get_Import_Options_Thunk
        is new Godot.Virtuals.EditorScenePostImportPlugin.Get_Import_Options
          (Extended, Get_Import_Options_Callback);
      Get_Option_Visibility_Callback :
        access function
          (Self          : in out Extended;
           Path          : Godot.GString;
           For_Animation : Boolean;
           Option        : Godot.GString)
          return Godot.Variant := Get_Option_Visibility;
      procedure Get_Option_Visibility_Thunk
        is new Godot.Virtuals.EditorScenePostImportPlugin.Get_Option_Visibility
          (Extended, Get_Option_Visibility_Callback);
      Pre_Process_Callback :
        access procedure
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class) := Pre_Process;
      procedure Pre_Process_Thunk
        is new Godot.Virtuals.EditorScenePostImportPlugin.Pre_Process
          (Extended, Pre_Process_Callback);
      Post_Process_Callback :
        access procedure
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class) := Post_Process;
      procedure Post_Process_Thunk
        is new Godot.Virtuals.EditorScenePostImportPlugin.Post_Process
          (Extended, Post_Process_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorScenePostImportPlugin", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Internal_Import_Options /= null then
            Registry.Add_Virtual (Class, "_get_internal_import_options",
              Get_Internal_Import_Options_Thunk'Unrestricted_Access);
         end if;
         if Get_Internal_Option_Visibility /= null then
            Registry.Add_Virtual (Class, "_get_internal_option_visibility",
              Get_Internal_Option_Visibility_Thunk'Unrestricted_Access);
         end if;
         if Get_Internal_Option_Update_View_Required /= null then
            Registry.Add_Virtual (Class, "_get_internal_option_update_view_required",
              Get_Internal_Option_Update_View_Required_Thunk'Unrestricted_Access);
         end if;
         if Internal_Process /= null then
            Registry.Add_Virtual (Class, "_internal_process", Internal_Process_Thunk'Unrestricted_Access);
         end if;
         if Get_Import_Options /= null then
            Registry.Add_Virtual (Class, "_get_import_options", Get_Import_Options_Thunk'Unrestricted_Access);
         end if;
         if Get_Option_Visibility /= null then
            Registry.Add_Virtual (Class, "_get_option_visibility", Get_Option_Visibility_Thunk'Unrestricted_Access);
         end if;
         if Pre_Process /= null then
            Registry.Add_Virtual (Class, "_pre_process", Pre_Process_Thunk'Unrestricted_Access);
         end if;
         if Post_Process /= null then
            Registry.Add_Virtual (Class, "_post_process", Post_Process_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("EditorScenePostImportPlugin",
        Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.EditorScenePostImportPlugin;
