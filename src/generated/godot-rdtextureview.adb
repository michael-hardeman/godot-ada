--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.RenderingDevice;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RDTextureView is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDTextureView.RDTextureView do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDTextureView'Class is
   begin
      return RDTextureView'Class (Runtime.Construct_Object ("RDTextureView", RDTextureView'Tag));
   end Create;

   Set_Format_Override_Bind : Runtime.Method_Cache;

   procedure Set_Format_Override
     (Self     : Godot.RDTextureView.RDTextureView;
      P_Member : Godot.RenderingDevice.DataFormat) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.DataFormat'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Format_Override_Bind, "RDTextureView", "set_format_override", 565531219,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Format_Override;

   Get_Format_Override_Bind : Runtime.Method_Cache;

   function Get_Format_Override (Self : Godot.RDTextureView.RDTextureView) return Godot.RenderingDevice.DataFormat is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Format_Override_Bind, "RDTextureView", "get_format_override", 2235804183,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.DataFormat'Enum_Val (Result);
   end Get_Format_Override;

   Set_Swizzle_R_Bind : Runtime.Method_Cache;

   procedure Set_Swizzle_R
     (Self     : Godot.RDTextureView.RDTextureView;
      P_Member : Godot.RenderingDevice.TextureSwizzle) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSwizzle'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Swizzle_R_Bind, "RDTextureView", "set_swizzle_r", 3833362581,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Swizzle_R;

   Get_Swizzle_R_Bind : Runtime.Method_Cache;

   function Get_Swizzle_R (Self : Godot.RDTextureView.RDTextureView) return Godot.RenderingDevice.TextureSwizzle is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Swizzle_R_Bind, "RDTextureView", "get_swizzle_r", 4150792614,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.TextureSwizzle'Enum_Val (Result);
   end Get_Swizzle_R;

   Set_Swizzle_G_Bind : Runtime.Method_Cache;

   procedure Set_Swizzle_G
     (Self     : Godot.RDTextureView.RDTextureView;
      P_Member : Godot.RenderingDevice.TextureSwizzle) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSwizzle'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Swizzle_G_Bind, "RDTextureView", "set_swizzle_g", 3833362581,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Swizzle_G;

   Get_Swizzle_G_Bind : Runtime.Method_Cache;

   function Get_Swizzle_G (Self : Godot.RDTextureView.RDTextureView) return Godot.RenderingDevice.TextureSwizzle is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Swizzle_G_Bind, "RDTextureView", "get_swizzle_g", 4150792614,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.TextureSwizzle'Enum_Val (Result);
   end Get_Swizzle_G;

   Set_Swizzle_B_Bind : Runtime.Method_Cache;

   procedure Set_Swizzle_B
     (Self     : Godot.RDTextureView.RDTextureView;
      P_Member : Godot.RenderingDevice.TextureSwizzle) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSwizzle'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Swizzle_B_Bind, "RDTextureView", "set_swizzle_b", 3833362581,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Swizzle_B;

   Get_Swizzle_B_Bind : Runtime.Method_Cache;

   function Get_Swizzle_B (Self : Godot.RDTextureView.RDTextureView) return Godot.RenderingDevice.TextureSwizzle is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Swizzle_B_Bind, "RDTextureView", "get_swizzle_b", 4150792614,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.TextureSwizzle'Enum_Val (Result);
   end Get_Swizzle_B;

   Set_Swizzle_A_Bind : Runtime.Method_Cache;

   procedure Set_Swizzle_A
     (Self     : Godot.RDTextureView.RDTextureView;
      P_Member : Godot.RenderingDevice.TextureSwizzle) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSwizzle'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Swizzle_A_Bind, "RDTextureView", "set_swizzle_a", 3833362581,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Swizzle_A;

   Get_Swizzle_A_Bind : Runtime.Method_Cache;

   function Get_Swizzle_A (Self : Godot.RDTextureView.RDTextureView) return Godot.RenderingDevice.TextureSwizzle is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Swizzle_A_Bind, "RDTextureView", "get_swizzle_a", 4150792614,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.TextureSwizzle'Enum_Val (Result);
   end Get_Swizzle_A;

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
         Class := Registry.New_Class (Name, "RDTextureView", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("RDTextureView", Godot.RDTextureView.RDTextureView'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.RDTextureView;
