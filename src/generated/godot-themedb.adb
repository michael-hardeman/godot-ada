--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
with Godot.Font;
with Godot.Runtime;
with Godot.StyleBox;
with Godot.Texture2D;
with Godot.Theme;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ThemeDB is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ThemeDB.ThemeDB do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return ThemeDB is
   begin
      return ThemeDB (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "ThemeDB"), ThemeDB'Tag, Owned => False));
   end Singleton;

   function Create return ThemeDB'Class is
   begin
      return ThemeDB'Class (Runtime.Construct_Object ("ThemeDB", ThemeDB'Tag));
   end Create;

   Get_Default_Theme_Bind : Runtime.Method_Cache;

   function Get_Default_Theme (Self : Godot.ThemeDB.ThemeDB) return Godot.Theme.Theme'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Default_Theme_Bind, "ThemeDB", "get_default_theme", 754276358,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Theme.Theme'Class (Runtime.Wrap (Result, Godot.Theme.Theme'Tag, Owned => True));
   end Get_Default_Theme;

   Get_Project_Theme_Bind : Runtime.Method_Cache;

   function Get_Project_Theme (Self : Godot.ThemeDB.ThemeDB) return Godot.Theme.Theme'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Project_Theme_Bind, "ThemeDB", "get_project_theme", 754276358,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Theme.Theme'Class (Runtime.Wrap (Result, Godot.Theme.Theme'Tag, Owned => True));
   end Get_Project_Theme;

   Set_Fallback_Base_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Fallback_Base_Scale (Self : Godot.ThemeDB.ThemeDB; Base_Scale : Float) is
      Base_Scale_Argument : aliased constant Long_Float := Long_Float (Base_Scale);
   begin
      Runtime.Call (Set_Fallback_Base_Scale_Bind, "ThemeDB", "set_fallback_base_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Base_Scale_Argument'Address], System.Null_Address);
   end Set_Fallback_Base_Scale;

   Get_Fallback_Base_Scale_Bind : Runtime.Method_Cache;

   function Get_Fallback_Base_Scale (Self : Godot.ThemeDB.ThemeDB) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fallback_Base_Scale_Bind, "ThemeDB", "get_fallback_base_scale", 191475506,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fallback_Base_Scale;

   Set_Fallback_Font_Bind : Runtime.Method_Cache;

   procedure Set_Fallback_Font (Self : Godot.ThemeDB.ThemeDB; Font_Value : Godot.Font.Font'Class) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
   begin
      Runtime.Call (Set_Fallback_Font_Bind, "ThemeDB", "set_fallback_font", 1262170328,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Value_Argument'Address], System.Null_Address);
   end Set_Fallback_Font;

   Get_Fallback_Font_Bind : Runtime.Method_Cache;

   function Get_Fallback_Font (Self : Godot.ThemeDB.ThemeDB) return Godot.Font.Font'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Fallback_Font_Bind, "ThemeDB", "get_fallback_font", 3656929885,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Font.Font'Class (Runtime.Wrap (Result, Godot.Font.Font'Tag, Owned => True));
   end Get_Fallback_Font;

   Set_Fallback_Font_Size_Bind : Runtime.Method_Cache;

   procedure Set_Fallback_Font_Size (Self : Godot.ThemeDB.ThemeDB; Font_Size : Integer) is
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
   begin
      Runtime.Call (Set_Fallback_Font_Size_Bind, "ThemeDB", "set_fallback_font_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Size_Argument'Address], System.Null_Address);
   end Set_Fallback_Font_Size;

   Get_Fallback_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Fallback_Font_Size (Self : Godot.ThemeDB.ThemeDB) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Fallback_Font_Size_Bind, "ThemeDB", "get_fallback_font_size", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Fallback_Font_Size;

   Set_Fallback_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Fallback_Icon (Self : Godot.ThemeDB.ThemeDB; Icon : Godot.Texture2D.Texture2D'Class) is
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
   begin
      Runtime.Call (Set_Fallback_Icon_Bind, "ThemeDB", "set_fallback_icon", 4051416890,
         Runtime.Not_Null (Godot.Handle (Self)), [Icon_Argument'Address], System.Null_Address);
   end Set_Fallback_Icon;

   Get_Fallback_Icon_Bind : Runtime.Method_Cache;

   function Get_Fallback_Icon (Self : Godot.ThemeDB.ThemeDB) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Fallback_Icon_Bind, "ThemeDB", "get_fallback_icon", 255860311,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Fallback_Icon;

   Set_Fallback_Stylebox_Bind : Runtime.Method_Cache;

   procedure Set_Fallback_Stylebox (Self : Godot.ThemeDB.ThemeDB; Stylebox_Value : Godot.StyleBox.StyleBox'Class) is
      Stylebox_Value_Argument : aliased constant System.Address := Godot.Handle (Stylebox_Value);
   begin
      Runtime.Call (Set_Fallback_Stylebox_Bind, "ThemeDB", "set_fallback_stylebox", 2797200388,
         Runtime.Not_Null (Godot.Handle (Self)), [Stylebox_Value_Argument'Address], System.Null_Address);
   end Set_Fallback_Stylebox;

   Get_Fallback_Stylebox_Bind : Runtime.Method_Cache;

   function Get_Fallback_Stylebox (Self : Godot.ThemeDB.ThemeDB) return Godot.StyleBox.StyleBox'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Fallback_Stylebox_Bind, "ThemeDB", "get_fallback_stylebox", 496040854,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.StyleBox.StyleBox'Class (Runtime.Wrap (Result, Godot.StyleBox.StyleBox'Tag, Owned => True));
   end Get_Fallback_Stylebox;

   Set_Fallback_Sound_Bind : Runtime.Method_Cache;

   procedure Set_Fallback_Sound (Self : Godot.ThemeDB.ThemeDB; Audio : Godot.AudioStream.AudioStream'Class) is
      Audio_Argument : aliased constant System.Address := Godot.Handle (Audio);
   begin
      Runtime.Call (Set_Fallback_Sound_Bind, "ThemeDB", "set_fallback_sound", 2210767741,
         Runtime.Not_Null (Godot.Handle (Self)), [Audio_Argument'Address], System.Null_Address);
   end Set_Fallback_Sound;

   Get_Fallback_Sound_Bind : Runtime.Method_Cache;

   function Get_Fallback_Sound (Self : Godot.ThemeDB.ThemeDB) return Godot.AudioStream.AudioStream'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Fallback_Sound_Bind, "ThemeDB", "get_fallback_sound", 1183832186,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioStream.AudioStream'Class (Runtime.Wrap (Result, Godot.AudioStream.AudioStream'Tag,
         Owned => True));
   end Get_Fallback_Sound;

   function Get_Default_Theme return Godot.Theme.Theme'Class is
   begin
      return Get_Default_Theme (Singleton);
   end Get_Default_Theme;

   function Get_Project_Theme return Godot.Theme.Theme'Class is
   begin
      return Get_Project_Theme (Singleton);
   end Get_Project_Theme;

   procedure Set_Fallback_Base_Scale (Base_Scale : Float) is
   begin
      Set_Fallback_Base_Scale (Singleton, Base_Scale => Base_Scale);
   end Set_Fallback_Base_Scale;

   function Get_Fallback_Base_Scale return Float is
   begin
      return Get_Fallback_Base_Scale (Singleton);
   end Get_Fallback_Base_Scale;

   procedure Set_Fallback_Font (Font_Value : Godot.Font.Font'Class) is
   begin
      Set_Fallback_Font (Singleton, Font_Value => Font_Value);
   end Set_Fallback_Font;

   function Get_Fallback_Font return Godot.Font.Font'Class is
   begin
      return Get_Fallback_Font (Singleton);
   end Get_Fallback_Font;

   procedure Set_Fallback_Font_Size (Font_Size : Integer) is
   begin
      Set_Fallback_Font_Size (Singleton, Font_Size => Font_Size);
   end Set_Fallback_Font_Size;

   function Get_Fallback_Font_Size return Integer is
   begin
      return Get_Fallback_Font_Size (Singleton);
   end Get_Fallback_Font_Size;

   procedure Set_Fallback_Icon (Icon : Godot.Texture2D.Texture2D'Class) is
   begin
      Set_Fallback_Icon (Singleton, Icon => Icon);
   end Set_Fallback_Icon;

   function Get_Fallback_Icon return Godot.Texture2D.Texture2D'Class is
   begin
      return Get_Fallback_Icon (Singleton);
   end Get_Fallback_Icon;

   procedure Set_Fallback_Stylebox (Stylebox_Value : Godot.StyleBox.StyleBox'Class) is
   begin
      Set_Fallback_Stylebox (Singleton, Stylebox_Value => Stylebox_Value);
   end Set_Fallback_Stylebox;

   function Get_Fallback_Stylebox return Godot.StyleBox.StyleBox'Class is
   begin
      return Get_Fallback_Stylebox (Singleton);
   end Get_Fallback_Stylebox;

   procedure Set_Fallback_Sound (Audio : Godot.AudioStream.AudioStream'Class) is
   begin
      Set_Fallback_Sound (Singleton, Audio => Audio);
   end Set_Fallback_Sound;

   function Get_Fallback_Sound return Godot.AudioStream.AudioStream'Class is
   begin
      return Get_Fallback_Sound (Singleton);
   end Get_Fallback_Sound;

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
         Class := Registry.New_Class (Name, "ThemeDB", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("ThemeDB", Godot.ThemeDB.ThemeDB'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.ThemeDB;
