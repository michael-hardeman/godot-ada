--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.ResourceFormatLoader;

package body Godot.ResourceFormatLoader is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ResourceFormatLoader.ResourceFormatLoader do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ResourceFormatLoader'Class is
   begin
      return ResourceFormatLoader'Class (Runtime.Construct_Object ("ResourceFormatLoader", ResourceFormatLoader'Tag));
   end Create;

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
      Get_Recognized_Extensions_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Recognized_Extensions;
      procedure Get_Recognized_Extensions_Thunk
        is new Godot.Virtuals.ResourceFormatLoader.Get_Recognized_Extensions
          (Extended, Get_Recognized_Extensions_Callback);
      Recognize_Path_Callback :
        access function
          (Self       : in out Extended;
           Path       : Godot.GString;
           Type_Value : Godot.StringName)
          return Boolean := Recognize_Path;
      procedure Recognize_Path_Thunk
        is new Godot.Virtuals.ResourceFormatLoader.Recognize_Path
          (Extended, Recognize_Path_Callback);
      Handles_Type_Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.StringName)
          return Boolean := Handles_Type;
      procedure Handles_Type_Thunk
        is new Godot.Virtuals.ResourceFormatLoader.Handles_Type
          (Extended, Handles_Type_Callback);
      Get_Resource_Type_Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.GString := Get_Resource_Type;
      procedure Get_Resource_Type_Thunk
        is new Godot.Virtuals.ResourceFormatLoader.Get_Resource_Type
          (Extended, Get_Resource_Type_Callback);
      Get_Resource_Script_Class_Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.GString := Get_Resource_Script_Class;
      procedure Get_Resource_Script_Class_Thunk
        is new Godot.Virtuals.ResourceFormatLoader.Get_Resource_Script_Class
          (Extended, Get_Resource_Script_Class_Callback);
      Get_Resource_Uid_Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Long_Long_Integer := Get_Resource_Uid;
      procedure Get_Resource_Uid_Thunk
        is new Godot.Virtuals.ResourceFormatLoader.Get_Resource_Uid
          (Extended, Get_Resource_Uid_Callback);
      Get_Dependencies_Callback :
        access function
          (Self      : in out Extended;
           Path      : Godot.GString;
           Add_Types : Boolean)
          return Godot.PackedStringArray := Get_Dependencies;
      procedure Get_Dependencies_Thunk
        is new Godot.Virtuals.ResourceFormatLoader.Get_Dependencies
          (Extended, Get_Dependencies_Callback);
      Rename_Dependencies_Callback :
        access function
          (Self          : in out Extended;
           Path          : Godot.GString;
           Renames_Value : Godot.Dictionary)
          return Godot.Global_Scope.Error := Rename_Dependencies;
      procedure Rename_Dependencies_Thunk
        is new Godot.Virtuals.ResourceFormatLoader.Rename_Dependencies
          (Extended, Rename_Dependencies_Callback);
      Exists_Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Boolean := Exists;
      procedure Exists_Thunk
        is new Godot.Virtuals.ResourceFormatLoader.Exists
          (Extended, Exists_Callback);
      Get_Classes_Used_Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.PackedStringArray := Get_Classes_Used;
      procedure Get_Classes_Used_Thunk
        is new Godot.Virtuals.ResourceFormatLoader.Get_Classes_Used
          (Extended, Get_Classes_Used_Callback);
      Load_Callback :
        access function
          (Self            : in out Extended;
           Path            : Godot.GString;
           Original_Path   : Godot.GString;
           Use_Sub_Threads : Boolean;
           Cache_Mode      : Integer)
          return Godot.Variant := Load;
      procedure Load_Thunk
        is new Godot.Virtuals.ResourceFormatLoader.Load
          (Extended, Load_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "ResourceFormatLoader", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Recognized_Extensions /= null then
            Registry.Add_Virtual (Class, "_get_recognized_extensions",
              Get_Recognized_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Recognize_Path /= null then
            Registry.Add_Virtual (Class, "_recognize_path", Recognize_Path_Thunk'Unrestricted_Access);
         end if;
         if Handles_Type /= null then
            Registry.Add_Virtual (Class, "_handles_type", Handles_Type_Thunk'Unrestricted_Access);
         end if;
         if Get_Resource_Type /= null then
            Registry.Add_Virtual (Class, "_get_resource_type", Get_Resource_Type_Thunk'Unrestricted_Access);
         end if;
         if Get_Resource_Script_Class /= null then
            Registry.Add_Virtual (Class, "_get_resource_script_class",
              Get_Resource_Script_Class_Thunk'Unrestricted_Access);
         end if;
         if Get_Resource_Uid /= null then
            Registry.Add_Virtual (Class, "_get_resource_uid", Get_Resource_Uid_Thunk'Unrestricted_Access);
         end if;
         if Get_Dependencies /= null then
            Registry.Add_Virtual (Class, "_get_dependencies", Get_Dependencies_Thunk'Unrestricted_Access);
         end if;
         if Rename_Dependencies /= null then
            Registry.Add_Virtual (Class, "_rename_dependencies", Rename_Dependencies_Thunk'Unrestricted_Access);
         end if;
         if Exists /= null then
            Registry.Add_Virtual (Class, "_exists", Exists_Thunk'Unrestricted_Access);
         end if;
         if Get_Classes_Used /= null then
            Registry.Add_Virtual (Class, "_get_classes_used", Get_Classes_Used_Thunk'Unrestricted_Access);
         end if;
         if Load /= null then
            Registry.Add_Virtual (Class, "_load", Load_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("ResourceFormatLoader", Godot.ResourceFormatLoader.ResourceFormatLoader'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.ResourceFormatLoader;
