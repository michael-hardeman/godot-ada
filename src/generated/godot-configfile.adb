--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ConfigFile is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ConfigFile.ConfigFile do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ConfigFile'Class is
   begin
      return ConfigFile'Class (Runtime.Construct_Object ("ConfigFile", ConfigFile'Tag));
   end Create;

   Set_Value_Bind : Runtime.Method_Cache;

   procedure Set_Value
     (Self    : Godot.ConfigFile.ConfigFile;
      Section : Godot.GString;
      Key     : Godot.GString;
      Value   : Godot.Variant) is
   begin
      Runtime.Call (Set_Value_Bind, "ConfigFile", "set_value", 2504492430, Runtime.Not_Null (Godot.Handle (Self)),
         [Section.Value.Native'Address, Key.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Set_Value;

   Get_Value_Bind : Runtime.Method_Cache;

   function Get_Value
     (Self    : Godot.ConfigFile.ConfigFile;
      Section : Godot.GString;
      Key     : Godot.GString;
      Default : Godot.Variant := Godot.NIL) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Value_Bind, "ConfigFile", "get_value", 89809366, Runtime.Not_Null (Godot.Handle (Self)),
         [Section.Value.Native'Address, Key.Value.Native'Address, Default.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Value;

   Has_Section_Bind : Runtime.Method_Cache;

   function Has_Section (Self : Godot.ConfigFile.ConfigFile; Section : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Section_Bind, "ConfigFile", "has_section", 3927539163, Runtime.Not_Null (Godot.Handle (Self)),
         [Section.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Section;

   Has_Section_Key_Bind : Runtime.Method_Cache;

   function Has_Section_Key
     (Self    : Godot.ConfigFile.ConfigFile;
      Section : Godot.GString;
      Key     : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Section_Key_Bind, "ConfigFile", "has_section_key", 820780508,
         Runtime.Not_Null (Godot.Handle (Self)), [Section.Value.Native'Address, Key.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Has_Section_Key;

   Get_Sections_Bind : Runtime.Method_Cache;

   function Get_Sections (Self : Godot.ConfigFile.ConfigFile) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Sections_Bind, "ConfigFile", "get_sections", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Sections;

   Get_Section_Keys_Bind : Runtime.Method_Cache;

   function Get_Section_Keys
     (Self    : Godot.ConfigFile.ConfigFile;
      Section : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Section_Keys_Bind, "ConfigFile", "get_section_keys", 4291131558,
         Runtime.Not_Null (Godot.Handle (Self)), [Section.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Section_Keys;

   Erase_Section_Bind : Runtime.Method_Cache;

   procedure Erase_Section (Self : Godot.ConfigFile.ConfigFile; Section : Godot.GString) is
   begin
      Runtime.Call (Erase_Section_Bind, "ConfigFile", "erase_section", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Section.Value.Native'Address], System.Null_Address);
   end Erase_Section;

   Erase_Section_Key_Bind : Runtime.Method_Cache;

   procedure Erase_Section_Key
     (Self    : Godot.ConfigFile.ConfigFile;
      Section : Godot.GString;
      Key     : Godot.GString) is
   begin
      Runtime.Call (Erase_Section_Key_Bind, "ConfigFile", "erase_section_key", 3186203200,
         Runtime.Not_Null (Godot.Handle (Self)), [Section.Value.Native'Address, Key.Value.Native'Address],
         System.Null_Address);
   end Erase_Section_Key;

   Load_Bind : Runtime.Method_Cache;

   function Load (Self : Godot.ConfigFile.ConfigFile; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Bind, "ConfigFile", "load", 166001499, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load;

   procedure Load (Self : Godot.ConfigFile.ConfigFile; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ConfigFile.load: " & Status_Of_Call'Image;
      end if;
   end Load;

   Parse_Bind : Runtime.Method_Cache;

   function Parse (Self : Godot.ConfigFile.ConfigFile; Data : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Parse_Bind, "ConfigFile", "parse", 166001499, Runtime.Not_Null (Godot.Handle (Self)),
         [Data.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Parse;

   procedure Parse (Self : Godot.ConfigFile.ConfigFile; Data : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Parse (Self => Self, Data => Data);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ConfigFile.parse: " & Status_Of_Call'Image;
      end if;
   end Parse;

   Save_Bind : Runtime.Method_Cache;

   function Save (Self : Godot.ConfigFile.ConfigFile; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Bind, "ConfigFile", "save", 166001499, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save;

   procedure Save (Self : Godot.ConfigFile.ConfigFile; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Save (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ConfigFile.save: " & Status_Of_Call'Image;
      end if;
   end Save;

   Encode_To_Text_Bind : Runtime.Method_Cache;

   function Encode_To_Text (Self : Godot.ConfigFile.ConfigFile) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Encode_To_Text_Bind, "ConfigFile", "encode_to_text", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Encode_To_Text;

   Load_Encrypted_Bind : Runtime.Method_Cache;

   function Load_Encrypted
     (Self : Godot.ConfigFile.ConfigFile;
      Path : Godot.GString;
      Key  : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Encrypted_Bind, "ConfigFile", "load_encrypted", 887037711,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, Key.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Encrypted;

   procedure Load_Encrypted
     (Self : Godot.ConfigFile.ConfigFile;
      Path : Godot.GString;
      Key  : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load_Encrypted (Self => Self, Path => Path, Key => Key);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ConfigFile.load_encrypted: " & Status_Of_Call'Image;
      end if;
   end Load_Encrypted;

   Load_Encrypted_Pass_Bind : Runtime.Method_Cache;

   function Load_Encrypted_Pass
     (Self     : Godot.ConfigFile.ConfigFile;
      Path     : Godot.GString;
      Password : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Encrypted_Pass_Bind, "ConfigFile", "load_encrypted_pass", 852856452,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, Password.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Encrypted_Pass;

   procedure Load_Encrypted_Pass
     (Self     : Godot.ConfigFile.ConfigFile;
      Path     : Godot.GString;
      Password : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load_Encrypted_Pass (Self => Self, Path => Path,
        Password => Password);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ConfigFile.load_encrypted_pass: " & Status_Of_Call'Image;
      end if;
   end Load_Encrypted_Pass;

   Save_Encrypted_Bind : Runtime.Method_Cache;

   function Save_Encrypted
     (Self : Godot.ConfigFile.ConfigFile;
      Path : Godot.GString;
      Key  : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Encrypted_Bind, "ConfigFile", "save_encrypted", 887037711,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, Key.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save_Encrypted;

   procedure Save_Encrypted
     (Self : Godot.ConfigFile.ConfigFile;
      Path : Godot.GString;
      Key  : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Save_Encrypted (Self => Self, Path => Path, Key => Key);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ConfigFile.save_encrypted: " & Status_Of_Call'Image;
      end if;
   end Save_Encrypted;

   Save_Encrypted_Pass_Bind : Runtime.Method_Cache;

   function Save_Encrypted_Pass
     (Self     : Godot.ConfigFile.ConfigFile;
      Path     : Godot.GString;
      Password : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Encrypted_Pass_Bind, "ConfigFile", "save_encrypted_pass", 852856452,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, Password.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save_Encrypted_Pass;

   procedure Save_Encrypted_Pass
     (Self     : Godot.ConfigFile.ConfigFile;
      Path     : Godot.GString;
      Password : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Save_Encrypted_Pass (Self => Self, Path => Path,
        Password => Password);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ConfigFile.save_encrypted_pass: " & Status_Of_Call'Image;
      end if;
   end Save_Encrypted_Pass;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.ConfigFile.ConfigFile) is
   begin
      Runtime.Call (Clear_Bind, "ConfigFile", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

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
         Class := Registry.New_Class (Name, "ConfigFile", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("ConfigFile", Godot.ConfigFile.ConfigFile'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.ConfigFile;
