--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
with Godot.ResourceFormatSaver;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ResourceSaver is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ResourceSaver.ResourceSaver do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return ResourceSaver is
   begin
      return ResourceSaver (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "ResourceSaver"), ResourceSaver'Tag,
        Owned => False));
   end Singleton;

   function Create return ResourceSaver'Class is
   begin
      return ResourceSaver'Class (Runtime.Construct_Object ("ResourceSaver", ResourceSaver'Tag));
   end Create;

   Save_Bind : Runtime.Method_Cache;

   function Save
     (Self           : Godot.ResourceSaver.ResourceSaver;
      Resource_Value : Godot.Resource.Resource'Class;
      Path           : Godot.GString := "";
      Flags          : Godot.ResourceSaver.SaverFlags := Godot.ResourceSaver.SaverFlags (0))
     return Godot.Global_Scope.Error is
      Resource_Value_Argument : aliased constant System.Address := Godot.Handle (Resource_Value);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Bind, "ResourceSaver", "save", 2983274697, Runtime.Not_Null (Godot.Handle (Self)),
         [Resource_Value_Argument'Address, Path.Value.Native'Address, Flags_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save;

   procedure Save
     (Self           : Godot.ResourceSaver.ResourceSaver;
      Resource_Value : Godot.Resource.Resource'Class;
      Path           : Godot.GString := "";
      Flags          : Godot.ResourceSaver.SaverFlags := Godot.ResourceSaver.SaverFlags (0)) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Save (Self => Self, Resource_Value => Resource_Value,
        Path => Path, Flags => Flags);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ResourceSaver.save: " & Status_Of_Call'Image;
      end if;
   end Save;

   Set_Uid_Bind : Runtime.Method_Cache;

   function Set_Uid
     (Self     : Godot.ResourceSaver.ResourceSaver;
      Resource : Godot.GString;
      Uid      : Long_Long_Integer) return Godot.Global_Scope.Error is
      Uid_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Uid);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Uid_Bind, "ResourceSaver", "set_uid", 993915709, Runtime.Not_Null (Godot.Handle (Self)),
         [Resource.Value.Native'Address, Uid_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Set_Uid;

   procedure Set_Uid
     (Self     : Godot.ResourceSaver.ResourceSaver;
      Resource : Godot.GString;
      Uid      : Long_Long_Integer) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Set_Uid (Self => Self, Resource => Resource, Uid => Uid);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ResourceSaver.set_uid: " & Status_Of_Call'Image;
      end if;
   end Set_Uid;

   Get_Recognized_Extensions_Bind : Runtime.Method_Cache;

   function Get_Recognized_Extensions
     (Self       : Godot.ResourceSaver.ResourceSaver;
      Type_Value : Godot.Resource.Resource'Class) return Godot.PackedStringArray is
      Type_Value_Argument : aliased constant System.Address := Godot.Handle (Type_Value);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Recognized_Extensions_Bind, "ResourceSaver", "get_recognized_extensions", 4223597960,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Recognized_Extensions;

   Add_Resource_Format_Saver_Bind : Runtime.Method_Cache;

   procedure Add_Resource_Format_Saver
     (Self         : Godot.ResourceSaver.ResourceSaver;
      Format_Saver : Godot.ResourceFormatSaver.ResourceFormatSaver'Class;
      At_Front     : Boolean := False) is
      Format_Saver_Argument : aliased constant System.Address := Godot.Handle (Format_Saver);
      At_Front_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (At_Front);
   begin
      Runtime.Call (Add_Resource_Format_Saver_Bind, "ResourceSaver", "add_resource_format_saver", 362894272,
         Runtime.Not_Null (Godot.Handle (Self)), [Format_Saver_Argument'Address, At_Front_Argument'Address],
         System.Null_Address);
   end Add_Resource_Format_Saver;

   Remove_Resource_Format_Saver_Bind : Runtime.Method_Cache;

   procedure Remove_Resource_Format_Saver
     (Self         : Godot.ResourceSaver.ResourceSaver;
      Format_Saver : Godot.ResourceFormatSaver.ResourceFormatSaver'Class) is
      Format_Saver_Argument : aliased constant System.Address := Godot.Handle (Format_Saver);
   begin
      Runtime.Call (Remove_Resource_Format_Saver_Bind, "ResourceSaver", "remove_resource_format_saver", 3373026878,
         Runtime.Not_Null (Godot.Handle (Self)), [Format_Saver_Argument'Address], System.Null_Address);
   end Remove_Resource_Format_Saver;

   Get_Resource_Id_For_Path_Bind : Runtime.Method_Cache;

   function Get_Resource_Id_For_Path
     (Self     : Godot.ResourceSaver.ResourceSaver;
      Path     : Godot.GString;
      Generate : Boolean := False) return Long_Long_Integer is
      Generate_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Generate);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Resource_Id_For_Path_Bind, "ResourceSaver", "get_resource_id_for_path", 150756522,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, Generate_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Get_Resource_Id_For_Path;

   function Save
     (Resource_Value : Godot.Resource.Resource'Class;
      Path           : Godot.GString := "";
      Flags          : Godot.ResourceSaver.SaverFlags := Godot.ResourceSaver.SaverFlags (0))
     return Godot.Global_Scope.Error is
   begin
      return Save (Singleton, Resource_Value => Resource_Value, Path => Path, Flags => Flags);
   end Save;

   procedure Save
     (Resource_Value : Godot.Resource.Resource'Class;
      Path           : Godot.GString := "";
      Flags          : Godot.ResourceSaver.SaverFlags := Godot.ResourceSaver.SaverFlags (0)) is
   begin
      Save (Singleton, Resource_Value => Resource_Value, Path => Path, Flags => Flags);
   end Save;

   function Set_Uid (Resource : Godot.GString; Uid : Long_Long_Integer) return Godot.Global_Scope.Error is
   begin
      return Set_Uid (Singleton, Resource => Resource, Uid => Uid);
   end Set_Uid;

   procedure Set_Uid (Resource : Godot.GString; Uid : Long_Long_Integer) is
   begin
      Set_Uid (Singleton, Resource => Resource, Uid => Uid);
   end Set_Uid;

   function Get_Recognized_Extensions (Type_Value : Godot.Resource.Resource'Class) return Godot.PackedStringArray is
   begin
      return Get_Recognized_Extensions (Singleton, Type_Value => Type_Value);
   end Get_Recognized_Extensions;

   procedure Add_Resource_Format_Saver
     (Format_Saver : Godot.ResourceFormatSaver.ResourceFormatSaver'Class;
      At_Front     : Boolean := False) is
   begin
      Add_Resource_Format_Saver (Singleton, Format_Saver => Format_Saver, At_Front => At_Front);
   end Add_Resource_Format_Saver;

   procedure Remove_Resource_Format_Saver (Format_Saver : Godot.ResourceFormatSaver.ResourceFormatSaver'Class) is
   begin
      Remove_Resource_Format_Saver (Singleton, Format_Saver => Format_Saver);
   end Remove_Resource_Format_Saver;

   function Get_Resource_Id_For_Path (Path : Godot.GString; Generate : Boolean := False) return Long_Long_Integer is
   begin
      return Get_Resource_Id_For_Path (Singleton, Path => Path, Generate => Generate);
   end Get_Resource_Id_For_Path;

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
         Class := Registry.New_Class (Name, "ResourceSaver", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("ResourceSaver", Godot.ResourceSaver.ResourceSaver'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.ResourceSaver;
