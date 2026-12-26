--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RDFramebufferPass is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDFramebufferPass.RDFramebufferPass do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDFramebufferPass'Class is
   begin
      return RDFramebufferPass'Class (Runtime.Construct_Object ("RDFramebufferPass", RDFramebufferPass'Tag));
   end Create;

   Set_Color_Attachments_Bind : Runtime.Method_Cache;

   procedure Set_Color_Attachments
     (Self     : Godot.RDFramebufferPass.RDFramebufferPass;
      P_Member : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Color_Attachments_Bind, "RDFramebufferPass", "set_color_attachments", 3614634198,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member.Value.Native'Address], System.Null_Address);
   end Set_Color_Attachments;

   Get_Color_Attachments_Bind : Runtime.Method_Cache;

   function Get_Color_Attachments (Self : Godot.RDFramebufferPass.RDFramebufferPass) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Color_Attachments_Bind, "RDFramebufferPass", "get_color_attachments", 1930428628,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Color_Attachments;

   Set_Input_Attachments_Bind : Runtime.Method_Cache;

   procedure Set_Input_Attachments
     (Self     : Godot.RDFramebufferPass.RDFramebufferPass;
      P_Member : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Input_Attachments_Bind, "RDFramebufferPass", "set_input_attachments", 3614634198,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member.Value.Native'Address], System.Null_Address);
   end Set_Input_Attachments;

   Get_Input_Attachments_Bind : Runtime.Method_Cache;

   function Get_Input_Attachments (Self : Godot.RDFramebufferPass.RDFramebufferPass) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Input_Attachments_Bind, "RDFramebufferPass", "get_input_attachments", 1930428628,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Input_Attachments;

   Set_Resolve_Attachments_Bind : Runtime.Method_Cache;

   procedure Set_Resolve_Attachments
     (Self     : Godot.RDFramebufferPass.RDFramebufferPass;
      P_Member : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Resolve_Attachments_Bind, "RDFramebufferPass", "set_resolve_attachments", 3614634198,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member.Value.Native'Address], System.Null_Address);
   end Set_Resolve_Attachments;

   Get_Resolve_Attachments_Bind : Runtime.Method_Cache;

   function Get_Resolve_Attachments (Self : Godot.RDFramebufferPass.RDFramebufferPass) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Resolve_Attachments_Bind, "RDFramebufferPass", "get_resolve_attachments", 1930428628,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Resolve_Attachments;

   Set_Preserve_Attachments_Bind : Runtime.Method_Cache;

   procedure Set_Preserve_Attachments
     (Self     : Godot.RDFramebufferPass.RDFramebufferPass;
      P_Member : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Preserve_Attachments_Bind, "RDFramebufferPass", "set_preserve_attachments", 3614634198,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member.Value.Native'Address], System.Null_Address);
   end Set_Preserve_Attachments;

   Get_Preserve_Attachments_Bind : Runtime.Method_Cache;

   function Get_Preserve_Attachments (Self : Godot.RDFramebufferPass.RDFramebufferPass) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Preserve_Attachments_Bind, "RDFramebufferPass", "get_preserve_attachments", 1930428628,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Preserve_Attachments;

   Set_Depth_Attachment_Bind : Runtime.Method_Cache;

   procedure Set_Depth_Attachment (Self : Godot.RDFramebufferPass.RDFramebufferPass; P_Member : Integer) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Depth_Attachment_Bind, "RDFramebufferPass", "set_depth_attachment", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Depth_Attachment;

   Get_Depth_Attachment_Bind : Runtime.Method_Cache;

   function Get_Depth_Attachment (Self : Godot.RDFramebufferPass.RDFramebufferPass) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Depth_Attachment_Bind, "RDFramebufferPass", "get_depth_attachment", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Depth_Attachment;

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
         Class := Registry.New_Class (Name, "RDFramebufferPass", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("RDFramebufferPass", Godot.RDFramebufferPass.RDFramebufferPass'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.RDFramebufferPass;
