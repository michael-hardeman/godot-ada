--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.OpenXRAction;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.OpenXRInteractionProfileMetadata is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRInteractionProfileMetadata'Class is
   begin
      return OpenXRInteractionProfileMetadata'Class (Runtime.Construct_Object ("OpenXRInteractionProfileMetadata",
        OpenXRInteractionProfileMetadata'Tag));
   end Create;

   Register_Profile_Rename_Bind : Runtime.Method_Cache;

   procedure Register_Profile_Rename
     (Self     : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Old_Name : Godot.GString;
      New_Name : Godot.GString) is
   begin
      Runtime.Call (Register_Profile_Rename_Bind, "OpenXRInteractionProfileMetadata", "register_profile_rename",
         3186203200, Runtime.Not_Null (Godot.Handle (Self)), [Old_Name.Value.Native'Address,
         New_Name.Value.Native'Address], System.Null_Address);
   end Register_Profile_Rename;

   Register_Path_Rename_Bind : Runtime.Method_Cache;

   procedure Register_Path_Rename
     (Self     : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Old_Name : Godot.GString;
      New_Name : Godot.GString) is
   begin
      Runtime.Call (Register_Path_Rename_Bind, "OpenXRInteractionProfileMetadata", "register_path_rename", 3186203200,
         Runtime.Not_Null (Godot.Handle (Self)), [Old_Name.Value.Native'Address, New_Name.Value.Native'Address],
         System.Null_Address);
   end Register_Path_Rename;

   Register_Top_Level_Path_Bind : Runtime.Method_Cache;

   procedure Register_Top_Level_Path
     (Self                   : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Display_Name           : Godot.GString;
      Openxr_Path            : Godot.GString;
      Openxr_Extension_Names : Godot.GString) is
   begin
      Runtime.Call (Register_Top_Level_Path_Bind, "OpenXRInteractionProfileMetadata", "register_top_level_path",
         254767734, Runtime.Not_Null (Godot.Handle (Self)), [Display_Name.Value.Native'Address,
         Openxr_Path.Value.Native'Address, Openxr_Extension_Names.Value.Native'Address], System.Null_Address);
   end Register_Top_Level_Path;

   Register_Interaction_Profile_Bind : Runtime.Method_Cache;

   procedure Register_Interaction_Profile
     (Self                   : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Display_Name           : Godot.GString;
      Openxr_Path            : Godot.GString;
      Openxr_Extension_Names : Godot.GString) is
   begin
      Runtime.Call (Register_Interaction_Profile_Bind, "OpenXRInteractionProfileMetadata",
         "register_interaction_profile", 254767734, Runtime.Not_Null (Godot.Handle (Self)),
         [Display_Name.Value.Native'Address, Openxr_Path.Value.Native'Address,
         Openxr_Extension_Names.Value.Native'Address], System.Null_Address);
   end Register_Interaction_Profile;

   Register_Io_Path_Bind : Runtime.Method_Cache;

   procedure Register_Io_Path
     (Self                   : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Interaction_Profile    : Godot.GString;
      Display_Name           : Godot.GString;
      Toplevel_Path          : Godot.GString;
      Openxr_Path            : Godot.GString;
      Openxr_Extension_Names : Godot.GString;
      Action_Type            : Godot.OpenXRAction.ActionType) is
      Action_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OpenXRAction.ActionType'Enum_Rep (Action_Type);
   begin
      Runtime.Call (Register_Io_Path_Bind, "OpenXRInteractionProfileMetadata", "register_io_path", 3443511926,
         Runtime.Not_Null (Godot.Handle (Self)), [Interaction_Profile.Value.Native'Address,
         Display_Name.Value.Native'Address, Toplevel_Path.Value.Native'Address, Openxr_Path.Value.Native'Address,
         Openxr_Extension_Names.Value.Native'Address, Action_Type_Argument'Address], System.Null_Address);
   end Register_Io_Path;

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
         Class := Registry.New_Class (Name, "OpenXRInteractionProfileMetadata", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("OpenXRInteractionProfileMetadata",
        Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.OpenXRInteractionProfileMetadata;
