--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.EditorImportPlugin;
with Godot.Virtuals.ResourceImporter;

package body Godot.EditorImportPlugin is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorImportPlugin.EditorImportPlugin do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorImportPlugin'Class is
   begin
      return EditorImportPlugin'Class (Runtime.Construct_Object ("EditorImportPlugin", EditorImportPlugin'Tag));
   end Create;

   Append_Import_External_Resource_Bind : Runtime.Method_Cache;

   function Append_Import_External_Resource
     (Self                 : Godot.EditorImportPlugin.EditorImportPlugin;
      Path                 : Godot.GString;
      Custom_Options       : Godot.Dictionary := Godot.Empty;
      Custom_Importer      : Godot.GString := "";
      Generator_Parameters : Godot.Variant := Godot.NIL) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Append_Import_External_Resource_Bind, "EditorImportPlugin", "append_import_external_resource",
         320493106, Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address,
         Custom_Options.Value.Native'Address, Custom_Importer.Value.Native'Address,
         Generator_Parameters.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Append_Import_External_Resource;

   procedure Append_Import_External_Resource
     (Self                 : Godot.EditorImportPlugin.EditorImportPlugin;
      Path                 : Godot.GString;
      Custom_Options       : Godot.Dictionary := Godot.Empty;
      Custom_Importer      : Godot.GString := "";
      Generator_Parameters : Godot.Variant := Godot.NIL) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Append_Import_External_Resource (Self => Self,
        Path => Path, Custom_Options => Custom_Options, Custom_Importer => Custom_Importer,
        Generator_Parameters => Generator_Parameters);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "EditorImportPlugin.append_import_external_resource: " & Status_Of_Call'Image;
      end if;
   end Append_Import_External_Resource;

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
      Get_Importer_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Importer_Name;
      procedure Get_Importer_Name_Thunk
        is new Godot.Virtuals.EditorImportPlugin.Get_Importer_Name
          (Extended, Get_Importer_Name_Callback);
      Get_Visible_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Visible_Name;
      procedure Get_Visible_Name_Thunk
        is new Godot.Virtuals.EditorImportPlugin.Get_Visible_Name
          (Extended, Get_Visible_Name_Callback);
      Get_Preset_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Preset_Count;
      procedure Get_Preset_Count_Thunk
        is new Godot.Virtuals.EditorImportPlugin.Get_Preset_Count
          (Extended, Get_Preset_Count_Callback);
      Get_Preset_Name_Callback :
        access function
          (Self         : in out Extended;
           Preset_Index : Integer)
          return Godot.GString := Get_Preset_Name;
      procedure Get_Preset_Name_Thunk
        is new Godot.Virtuals.EditorImportPlugin.Get_Preset_Name
          (Extended, Get_Preset_Name_Callback);
      Get_Recognized_Extensions_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Recognized_Extensions;
      procedure Get_Recognized_Extensions_Thunk
        is new Godot.Virtuals.EditorImportPlugin.Get_Recognized_Extensions
          (Extended, Get_Recognized_Extensions_Callback);
      Get_Import_Options_Callback :
        access function
          (Self         : in out Extended;
           Path         : Godot.GString;
           Preset_Index : Integer)
          return Godot.GArray := Get_Import_Options;
      procedure Get_Import_Options_Thunk
        is new Godot.Virtuals.EditorImportPlugin.Get_Import_Options
          (Extended, Get_Import_Options_Callback);
      Get_Save_Extension_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Save_Extension;
      procedure Get_Save_Extension_Thunk
        is new Godot.Virtuals.EditorImportPlugin.Get_Save_Extension
          (Extended, Get_Save_Extension_Callback);
      Get_Resource_Type_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Resource_Type;
      procedure Get_Resource_Type_Thunk
        is new Godot.Virtuals.EditorImportPlugin.Get_Resource_Type
          (Extended, Get_Resource_Type_Callback);
      Get_Priority_Callback :
        access function
          (Self : in out Extended)
          return Float := Get_Priority;
      procedure Get_Priority_Thunk
        is new Godot.Virtuals.EditorImportPlugin.Get_Priority
          (Extended, Get_Priority_Callback);
      Get_Import_Order_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Import_Order;
      procedure Get_Import_Order_Thunk
        is new Godot.Virtuals.EditorImportPlugin.Get_Import_Order
          (Extended, Get_Import_Order_Callback);
      Get_Format_Version_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Format_Version;
      procedure Get_Format_Version_Thunk
        is new Godot.Virtuals.EditorImportPlugin.Get_Format_Version
          (Extended, Get_Format_Version_Callback);
      Get_Option_Visibility_Callback :
        access function
          (Self        : in out Extended;
           Path        : Godot.GString;
           Option_Name : Godot.StringName;
           Options     : Godot.Dictionary)
          return Boolean := Get_Option_Visibility;
      procedure Get_Option_Visibility_Thunk
        is new Godot.Virtuals.EditorImportPlugin.Get_Option_Visibility
          (Extended, Get_Option_Visibility_Callback);
      Import_Callback :
        access function
          (Self              : in out Extended;
           Source_File       : Godot.GString;
           Save_Path         : Godot.GString;
           Options           : Godot.Dictionary;
           Platform_Variants : Godot.GArray;
           Gen_Files         : Godot.GArray)
          return Godot.Global_Scope.Error := Import;
      procedure Import_Thunk
        is new Godot.Virtuals.EditorImportPlugin.Import
          (Extended, Import_Callback);
      Can_Import_Threaded_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Can_Import_Threaded;
      procedure Can_Import_Threaded_Thunk
        is new Godot.Virtuals.EditorImportPlugin.Can_Import_Threaded
          (Extended, Can_Import_Threaded_Callback);
      Get_Build_Dependencies_Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.PackedStringArray := Get_Build_Dependencies;
      procedure Get_Build_Dependencies_Thunk
        is new Godot.Virtuals.ResourceImporter.Get_Build_Dependencies
          (Extended, Get_Build_Dependencies_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorImportPlugin", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Importer_Name /= null then
            Registry.Add_Virtual (Class, "_get_importer_name", Get_Importer_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Visible_Name /= null then
            Registry.Add_Virtual (Class, "_get_visible_name", Get_Visible_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Preset_Count /= null then
            Registry.Add_Virtual (Class, "_get_preset_count", Get_Preset_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Preset_Name /= null then
            Registry.Add_Virtual (Class, "_get_preset_name", Get_Preset_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Recognized_Extensions /= null then
            Registry.Add_Virtual (Class, "_get_recognized_extensions",
              Get_Recognized_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Get_Import_Options /= null then
            Registry.Add_Virtual (Class, "_get_import_options", Get_Import_Options_Thunk'Unrestricted_Access);
         end if;
         if Get_Save_Extension /= null then
            Registry.Add_Virtual (Class, "_get_save_extension", Get_Save_Extension_Thunk'Unrestricted_Access);
         end if;
         if Get_Resource_Type /= null then
            Registry.Add_Virtual (Class, "_get_resource_type", Get_Resource_Type_Thunk'Unrestricted_Access);
         end if;
         if Get_Priority /= null then
            Registry.Add_Virtual (Class, "_get_priority", Get_Priority_Thunk'Unrestricted_Access);
         end if;
         if Get_Import_Order /= null then
            Registry.Add_Virtual (Class, "_get_import_order", Get_Import_Order_Thunk'Unrestricted_Access);
         end if;
         if Get_Format_Version /= null then
            Registry.Add_Virtual (Class, "_get_format_version", Get_Format_Version_Thunk'Unrestricted_Access);
         end if;
         if Get_Option_Visibility /= null then
            Registry.Add_Virtual (Class, "_get_option_visibility", Get_Option_Visibility_Thunk'Unrestricted_Access);
         end if;
         if Import /= null then
            Registry.Add_Virtual (Class, "_import", Import_Thunk'Unrestricted_Access);
         end if;
         if Can_Import_Threaded /= null then
            Registry.Add_Virtual (Class, "_can_import_threaded", Can_Import_Threaded_Thunk'Unrestricted_Access);
         end if;
         if Get_Build_Dependencies /= null then
            Registry.Add_Virtual (Class, "_get_build_dependencies", Get_Build_Dependencies_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("EditorImportPlugin", Godot.EditorImportPlugin.EditorImportPlugin'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.EditorImportPlugin;
