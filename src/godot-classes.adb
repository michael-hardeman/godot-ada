with Ada.Characters.Handling;
with Ada.Strings.Fixed;
with Ada.Unchecked_Deallocation;
with Interfaces;
with System.Address_To_Access_Conversions;
with Godot.Object;
with Godot.Registry;

package body Godot.Classes is

   package Conversions is new System.Address_To_Access_Conversions (Extended);
   procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

   Class : Registry.Class_Access;

   --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
   type Registration is access procedure;
   type Queued;
   type Queued_Access is access Queued;
   type Queued is record
      Run  : Registration;
      Next : Queued_Access;
   end record;
   First_Queued, Last_Queued : Queued_Access;

   procedure Enqueue (Run : Registration) is
      Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
   begin
      if Last_Queued = null then
         First_Queued := Item;
      else
         Last_Queued.Next := Item;
      end if;
      Last_Queued := Item;
      if Registry."/=" (Class, null) then
         Run.all;
      end if;
   end Enqueue;

   procedure Run_Queued is
      Item : Queued_Access := First_Queued;
   begin
      while Item /= null loop
         Item.Run.all;
         Item := Item.Next;
      end loop;
   end Run_Queued;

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

   --  Emit the signal Signal_Name of Self, raising Godot_Error if Godot refuses.
   procedure Emit_Named (Self : Wrapper'Class; Signal_Name : Standard.String; Arguments : Godot.Variant_Array) is
   begin
      Godot.Object.Emit_Signal (Godot.Object.Object'Class (Self), +Signal_Name, Arguments);
   end Emit_Named;

   --  Variables, not the formals: GNAT warns about a call through a formal instantiated with a static null.
   pragma Warnings (Off, "*is not modified, could be declared constant");
   Image_Callback : access function (Self : Extended) return Standard.String := Image;
   Revert_Callback : access function
     (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := Revert_Property;
   Validate_Callback : access procedure
     (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags) :=
     Validate_Property;
   Get_Callback : access function
     (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := Get_Property;
   Set_Callback : access function
     (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := Set_Property;
   List_Callback : access function (Self : Extended) return Godot.Properties.Property_List := Property_List;
   pragma Warnings (On, "*is not modified, could be declared constant");

   function Image_Thunk (Instance : System.Address) return Standard.String is
     (Image_Callback (Conversions.To_Pointer (Instance).all));

   function Revert_Thunk (Instance : System.Address; Property : Standard.String; Value : out Godot.Variant)
     return Boolean is (Revert_Callback (Conversions.To_Pointer (Instance).all, Property, Value));

   procedure Validate_Thunk
     (Instance : System.Address; Property : Standard.String; Usage : in out Interfaces.Unsigned_64)
   is
      Flags : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PropertyUsageFlags (Usage);
   begin
      Validate_Callback (Conversions.To_Pointer (Instance).all, Property, Flags);
      Usage := Interfaces.Unsigned_64 (Flags);
   end Validate_Thunk;

   function Dynamic_Get_Thunk (Instance : System.Address; Property : Standard.String; Value : out Godot.Variant)
     return Boolean is (Get_Callback (Conversions.To_Pointer (Instance).all, Property, Value));

   function Dynamic_Set_Thunk (Instance : System.Address; Property : Standard.String; Value : Godot.Variant)
     return Boolean is (Set_Callback (Conversions.To_Pointer (Instance).all, Property, Value));

   function List_Thunk (Instance : System.Address) return Godot.Properties.Property_List is
     (List_Callback (Conversions.To_Pointer (Instance).all));

   procedure Start_Class is
   begin
      Class := Registry.New_Class
        (Name, Parent, New_Instance'Unrestricted_Access, Free_Instance'Unrestricted_Access, Runs_In_Editor);
      Registry.Set_Options
        (Class,
         Is_Abstract  => Is_Abstract,
         Is_Virtual   => Is_Virtual,
         Icon         => Icon,
         Image        => (if Image = null then null else Image_Thunk'Unrestricted_Access),
         Revert       => (if Revert_Property = null then null else Revert_Thunk'Unrestricted_Access),
         Validate     => (if Validate_Property = null then null else Validate_Thunk'Unrestricted_Access),
         Get_Property => (if Get_Property = null then null else Dynamic_Get_Thunk'Unrestricted_Access),
         Set_Property => (if Set_Property = null then null else Dynamic_Set_Thunk'Unrestricted_Access),
         List         => (if Property_List = null then null else List_Thunk'Unrestricted_Access));
   end Start_Class;

   procedure Add_Virtual (Virtual_Name : Standard.String; Thunk : not null Virtual_Thunk) is
   begin
      Registry.Add_Virtual (Class, Virtual_Name, Registry.Virtual_Thunk (Thunk));
   end Add_Virtual;

   procedure Finish_Class is
   begin
      if Notification /= null then
         Registry.Set_Notification (Class, Notify'Unrestricted_Access);
      end if;
      Registry.Register (Class);
      Run_Queued;
   end Finish_Class;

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

   --  The property Property, read by Get and written by Set (null: read-only), as get_<Property> and set_<Property>.
   procedure Add_Bound_Property
     (Property    : Standard.String;
      Kind        : Godot.Variant_Type;
      Get         : not null Registry.Binding_Access;
      Set         : Registry.Binding_Access;
      Hint        : Godot.Global_Scope.PropertyHint;
      Hint_String : Standard.String;
      Usage       : Godot.Global_Scope.PropertyUsageFlags)
   is
      use type Registry.Binding_Access;
   begin
      Registry.Add_Method
        (Class, "get_" & Property, Get, Godot.Signals.NO_ARGUMENTS, Returns => True, Result => Kind);
      if Set /= null then
         Registry.Add_Method
           (Class, "set_" & Property, Set, [("value", Kind)], Returns => False, Result => Godot.TYPE_NIL);
      end if;
      Registry.Add_Property
        (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
         Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
         "get_" & Property);
   end Add_Bound_Property;

   procedure Add_Property
     (Property    : Standard.String;
      Kind        : Godot.Variant_Type;
      Get         : not null Getter;
      Set         : Setter := null;
      Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
      Hint_String : Standard.String := "";
      Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
   begin
      Add_Bound_Property
        (Property, Kind, new Getter_Binding'(Get => Get),
         (if Set = null then null else new Setter_Binding'(Set => Set)), Hint, Hint_String, Usage);
   end Add_Property;

   package body Typed is

      type Pointer is access all Value;

      type Reader_Binding is new Registry.Method_Binding with record
         Get : Reader;
      end record;

      overriding procedure Invoke
        (Self      : Reader_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Reader_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := To_Variant (Self.Get (Conversions.To_Pointer (Instance).all));
      end Invoke;

      type Writer_Binding is new Registry.Method_Binding with record
         Set : Writer;
      end record;

      overriding procedure Invoke
        (Self      : Writer_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Writer_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, From_Variant (Arguments (Arguments'First)));
      end Invoke;

      procedure Property
        (Property_Name : Standard.String;
         Get           : not null Reader;
         Set           : not null Writer;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Add_Bound_Property
           (Property_Name, Kind_Of (Pointer'(null)), new Reader_Binding'(Get => Get),
            new Writer_Binding'(Set => Set), Hint, Hint_String, Usage);
      end Property;

      procedure Read_Only
        (Property_Name : Standard.String;
         Get           : not null Reader;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY)) is
      begin
         Add_Bound_Property
           (Property_Name, Kind_Of (Pointer'(null)), new Reader_Binding'(Get => Get), null, Hint, Hint_String,
            Usage);
      end Read_Only;

   end Typed;

   function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
     (Godot.Callables.To_Callable
        (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

   function Get (Item : Godot.Wrapper'Class) return access Extended is
     (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   package body Property is

      type Pointer_1 is access all Value;

      function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

      procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
      begin
         Set (Self, From_Variant (Item));
      end Set_Thunk;

      procedure Add_To_Class is
      begin
         Add_Property
           (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
            Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Property;

   package body Read_Only_Property is

      type Pointer_1 is access all Value;

      function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

      procedure Add_To_Class is
      begin
         Add_Property
           (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
            null, Hint, Hint_String, Usage);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Read_Only_Property;

   package body Indexed_Property is

      type Pointer_1 is access all Value;

      function Which (Arguments : Godot.Variant_Array) return Index is
         Number : constant Long_Long_Integer := Godot.To_Integer (Arguments (Arguments'First));
      begin
         for Item in Index loop
            if Index'Enum_Rep (Item) = Number then
               return Item;
            end if;
         end loop;
         raise Godot.Godot_Error with Property_Name & ": no index" & Number'Image;
      end Which;

      procedure Get_Thunk
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant) is
      begin
         Result := To_Variant (Get (Self, Which (Arguments)));
      end Get_Thunk;

      procedure Set_Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
      begin
         Set (Self, Which (Arguments), From_Variant (Arguments (Arguments'First + 1)));
      end Set_Thunk;

      procedure Add_To_Class is
         Kind : constant Godot.Variant_Type := Kind_Of (Pointer_1'(null));
      begin
         Add_Method ("get_" & Property_Name, Get_Thunk'Unrestricted_Access, [(+"index", Godot.TYPE_INT)],
           Result => Kind);
         Add_Method ("set_" & Property_Name, Set_Thunk'Unrestricted_Access,
           [(+"index", Godot.TYPE_INT), (+"value", Kind)]);
         for Item in Index loop
            Registry.Add_Property
              (Class, Property_Name & "_" & Ada.Characters.Handling.To_Lower
                 (Ada.Strings.Fixed.Trim (Index'Image (Item), Ada.Strings.Both)),
               Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)), Hint_String,
               Interfaces.Unsigned_32 (Usage), "set_" & Property_Name, "get_" & Property_Name,
               Index => Long_Long_Integer (Index'Enum_Rep (Item)));
         end loop;
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Indexed_Property;

   package body Function_0 is

      type Pointer_0 is access all Result_Type;

      procedure Thunk
        (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         pragma Unreferenced (Arguments);
      begin
         Value := To_Variant (Result_Type'(Call (Self)));
      end Thunk;

      procedure Add_To_Class is
      begin
         Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
           Result => Kind_Of (Pointer_0'(null)));
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Function_0;

   package body Function_1 is

      type Pointer_1 is access all Argument_1;
      type Pointer_0 is access all Result_Type;

      procedure Thunk
        (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
      begin
         Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
      end Thunk;

      procedure Add_To_Class is
      begin
         Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
           Result => Kind_Of (Pointer_0'(null)));
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Function_1;

   package body Function_2 is

      type Pointer_1 is access all Argument_1;
      type Pointer_2 is access all Argument_2;
      type Pointer_0 is access all Result_Type;

      procedure Thunk
        (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
      begin
         Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
           From_Variant (Arguments (Arguments'First + 1)))));
      end Thunk;

      procedure Add_To_Class is
      begin
         Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
           Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Function_2;

   package body Function_3 is

      type Pointer_1 is access all Argument_1;
      type Pointer_2 is access all Argument_2;
      type Pointer_3 is access all Argument_3;
      type Pointer_0 is access all Result_Type;

      procedure Thunk
        (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
      begin
         Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
           From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
      end Thunk;

      procedure Add_To_Class is
      begin
         Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
           Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
           Result => Kind_Of (Pointer_0'(null)));
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Function_3;

   package body Function_4 is

      type Pointer_1 is access all Argument_1;
      type Pointer_2 is access all Argument_2;
      type Pointer_3 is access all Argument_3;
      type Pointer_4 is access all Argument_4;
      type Pointer_0 is access all Result_Type;

      procedure Thunk
        (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
      begin
         Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
           From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
           From_Variant (Arguments (Arguments'First + 3)))));
      end Thunk;

      procedure Add_To_Class is
      begin
         Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
           Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
           Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Function_4;

   package body Procedure_0 is

      procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         pragma Unreferenced (Arguments);
      begin
         Call (Self);
      end Thunk;

      procedure Add_To_Class is
      begin
         Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Procedure_0;

   package body Procedure_1 is

      type Pointer_1 is access all Argument_1;

      procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
      begin
         Call (Self, From_Variant (Arguments (Arguments'First + 0)));
      end Thunk;

      procedure Add_To_Class is
      begin
         Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Procedure_1;

   package body Procedure_2 is

      type Pointer_1 is access all Argument_1;
      type Pointer_2 is access all Argument_2;

      procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
      begin
         Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
      end Thunk;

      procedure Add_To_Class is
      begin
         Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
           Kind_Of (Pointer_2'(null)))]);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Procedure_2;

   package body Procedure_3 is

      type Pointer_1 is access all Argument_1;
      type Pointer_2 is access all Argument_2;
      type Pointer_3 is access all Argument_3;

      procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
      begin
         Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
           From_Variant (Arguments (Arguments'First + 2)));
      end Thunk;

      procedure Add_To_Class is
      begin
         Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
           Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Procedure_3;

   package body Procedure_4 is

      type Pointer_1 is access all Argument_1;
      type Pointer_2 is access all Argument_2;
      type Pointer_3 is access all Argument_3;
      type Pointer_4 is access all Argument_4;

      procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
      begin
         Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
           From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
      end Thunk;

      procedure Add_To_Class is
      begin
         Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
           Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
           Kind_Of (Pointer_4'(null)))]);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Procedure_4;

   package body Signal_0 is

      procedure Emit (Self : Extended) is
      begin
         Emit_Named (Self, Signal_Name, Godot.NO_VARIANTS);
      end Emit;

      procedure Add_To_Class is
      begin
         Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Signal_0;

   package body Signal_1 is

      type Pointer_1 is access all Argument_1;

      procedure Emit (Self : Extended; Item_1 : Argument_1) is
      begin
         Emit_Named (Self, Signal_Name, [To_Variant (Item_1)]);
      end Emit;

      procedure Add_To_Class is
      begin
         Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Signal_1;

   package body Signal_2 is

      type Pointer_1 is access all Argument_1;
      type Pointer_2 is access all Argument_2;

      procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
      begin
         Emit_Named (Self, Signal_Name, [To_Variant (Item_1), To_Variant (Item_2)]);
      end Emit;

      procedure Add_To_Class is
      begin
         Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Signal_2;

   package body Signal_3 is

      type Pointer_1 is access all Argument_1;
      type Pointer_2 is access all Argument_2;
      type Pointer_3 is access all Argument_3;

      procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
      begin
         Emit_Named
           (Self, Signal_Name, [To_Variant (Item_1), To_Variant (Item_2), To_Variant (Item_3)]);
      end Emit;

      procedure Add_To_Class is
      begin
         Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
           (+Name_3, Kind_Of (Pointer_3'(null)))]);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Signal_3;

   package body Signal_4 is

      type Pointer_1 is access all Argument_1;
      type Pointer_2 is access all Argument_2;
      type Pointer_3 is access all Argument_3;
      type Pointer_4 is access all Argument_4;

      procedure Emit
        (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
      begin
         Emit_Named
           (Self, Signal_Name, [To_Variant (Item_1), To_Variant (Item_2), To_Variant (Item_3), To_Variant (Item_4)]);
      end Emit;

      procedure Add_To_Class is
      begin
         Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
           (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Signal_4;

   ---------------------------------
   -- Constants, groups, plugins --
   ---------------------------------

   procedure Add_Constant
     (Constant_Name : Standard.String;
      Value         : Long_Long_Integer;
      Enum_Name     : Standard.String := "";
      Bitfield      : Boolean := False) is
   begin
      Registry.Add_Constant (Class, Enum_Name, Constant_Name, Interfaces.Integer_64 (Value), Bitfield);
   end Add_Constant;

   procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "") is
   begin
      Registry.Add_Group (Class, Group_Name, Prefix, Subgroup => False);
   end Add_Group;

   procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "") is
   begin
      Registry.Add_Group (Class, Subgroup_Name, Prefix, Subgroup => True);
   end Add_Subgroup;

   procedure Add_Editor_Plugin is
   begin
      Registry.Add_Editor_Plugin (Class);
   end Add_Editor_Plugin;

   package body Enumeration is

      pragma Warnings (Off, "formal parameter ""Item"" is not referenced");
      function Kind_Of (Item : access Enum) return Godot.Variant_Type is (Godot.TYPE_INT);
      pragma Warnings (On, "formal parameter ""Item"" is not referenced");

      function To_Variant (Item : Enum) return Godot.Variant is
        (Godot.To_Variant (Long_Long_Integer (Enum'Enum_Rep (Item))));

      function From_Variant (Item : Godot.Variant) return Enum is
         Value : constant Long_Long_Integer := Godot.From_Variant (Item);
      begin
         for Literal in Enum loop
            if Long_Long_Integer (Enum'Enum_Rep (Literal)) = Value then
               return Literal;
            end if;
         end loop;
         raise Godot_Error with Value'Image & " is no " & Enum_Name;
      end From_Variant;

      function Hint_String return Standard.String is
         function Items (From : Enum) return Standard.String is
           (Enum'Image (From) & ":" & Long_Long_Integer'Image (Long_Long_Integer (Enum'Enum_Rep (From)))
              (2 .. Long_Long_Integer'Image (Long_Long_Integer (Enum'Enum_Rep (From)))'Last)
            & (if From = Enum'Last then "" else "," & Items (Enum'Succ (From))));
      begin
         return Items (Enum'First);
      end Hint_String;

      procedure Add_To_Class is
      begin
         for Literal in Enum loop
            Add_Constant (Enum'Image (Literal), Long_Long_Integer (Enum'Enum_Rep (Literal)), Enum_Name);
         end loop;
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Enumeration;

   package body Group is

      procedure Add_To_Class is
      begin
         Add_Group (Group_Name, Prefix);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Group;

   package body Subgroup is

      procedure Add_To_Class is
      begin
         Add_Subgroup (Subgroup_Name, Prefix);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Subgroup;

   --------------------
   -- Script methods --
   --------------------

   function Script_Overrides (Self : Extended; Method_Name : Standard.String) return Boolean is
     (Registry.Has_Script_Method (Godot.Handle (Self), Method_Name));

   function Call_Script (Self : Extended; Method_Name : Standard.String; Arguments : Godot.Variant_Array)
     return Godot.Variant is (Registry.Call_Script_Method (Godot.Handle (Self), Method_Name, Arguments));

   package body Script_Procedure_0 is

      function Overridden (Self : Extended) return Boolean is (Script_Overrides (Self, Method_Name));

      procedure Call (Self : Extended) is
      begin
         if Overridden (Self) then
            declare
               Ignored : constant Godot.Variant := Call_Script (Self, Method_Name, Godot.NO_VARIANTS);
               pragma Unreferenced (Ignored);
            begin
               null;
            end;
         end if;
      end Call;

      procedure Add_To_Class is
      begin
         Registry.Add_Script_Method
           (Class, Method_Name, Godot.Signals.NO_ARGUMENTS,
            False, Godot.TYPE_NIL);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Script_Procedure_0;

   package body Script_Procedure_1 is

      type Pointer_1 is access all Argument_1;

      function Overridden (Self : Extended) return Boolean is (Script_Overrides (Self, Method_Name));

      procedure Call (Self : Extended; Item_1 : Argument_1) is
      begin
         if Overridden (Self) then
            declare
               Ignored : constant Godot.Variant := Call_Script (Self, Method_Name, [To_Variant (Item_1)]);
               pragma Unreferenced (Ignored);
            begin
               null;
            end;
         end if;
      end Call;

      procedure Add_To_Class is
      begin
         Registry.Add_Script_Method
           (Class, Method_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))],
            False, Godot.TYPE_NIL);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Script_Procedure_1;

   package body Script_Procedure_2 is

      type Pointer_1 is access all Argument_1;
      type Pointer_2 is access all Argument_2;

      function Overridden (Self : Extended) return Boolean is (Script_Overrides (Self, Method_Name));

      procedure Call (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
      begin
         if Overridden (Self) then
            declare
               Ignored : constant Godot.Variant := Call_Script (Self, Method_Name, [To_Variant (Item_1),
                 To_Variant (Item_2)]);
               pragma Unreferenced (Ignored);
            begin
               null;
            end;
         end if;
      end Call;

      procedure Add_To_Class is
      begin
         Registry.Add_Script_Method
           (Class, Method_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))],
            False, Godot.TYPE_NIL);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Script_Procedure_2;

   package body Script_Procedure_3 is

      type Pointer_1 is access all Argument_1;
      type Pointer_2 is access all Argument_2;
      type Pointer_3 is access all Argument_3;

      function Overridden (Self : Extended) return Boolean is (Script_Overrides (Self, Method_Name));

      procedure Call (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
      begin
         if Overridden (Self) then
            declare
               Ignored : constant Godot.Variant := Call_Script (Self, Method_Name, [To_Variant (Item_1),
                 To_Variant (Item_2), To_Variant (Item_3)]);
               pragma Unreferenced (Ignored);
            begin
               null;
            end;
         end if;
      end Call;

      procedure Add_To_Class is
      begin
         Registry.Add_Script_Method
           (Class, Method_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
             (+Name_3, Kind_Of (Pointer_3'(null)))],
            False, Godot.TYPE_NIL);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Script_Procedure_3;

   package body Script_Procedure_4 is

      type Pointer_1 is access all Argument_1;
      type Pointer_2 is access all Argument_2;
      type Pointer_3 is access all Argument_3;
      type Pointer_4 is access all Argument_4;

      function Overridden (Self : Extended) return Boolean is (Script_Overrides (Self, Method_Name));

      procedure Call
        (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
      begin
         if Overridden (Self) then
            declare
               Ignored : constant Godot.Variant := Call_Script (Self, Method_Name, [To_Variant (Item_1),
                 To_Variant (Item_2), To_Variant (Item_3), To_Variant (Item_4)]);
               pragma Unreferenced (Ignored);
            begin
               null;
            end;
         end if;
      end Call;

      procedure Add_To_Class is
      begin
         Registry.Add_Script_Method
           (Class, Method_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
             (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))],
            False, Godot.TYPE_NIL);
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Script_Procedure_4;

   package body Script_Function_0 is

      type Result_Pointer is access all Result_Type;

      function Overridden (Self : Extended) return Boolean is (Script_Overrides (Self, Method_Name));

      function Call
        (Self    : Extended;
         Default : Result_Type)
        return Result_Type is
      begin
         if Overridden (Self) then
            return From_Variant (Call_Script (Self, Method_Name, Godot.NO_VARIANTS));
         end if;
         return Default;
      end Call;

      procedure Add_To_Class is
      begin
         Registry.Add_Script_Method
           (Class, Method_Name, Godot.Signals.NO_ARGUMENTS,
            True, Kind_Of (Result_Pointer'(null)));
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Script_Function_0;

   package body Script_Function_1 is

      type Pointer_1 is access all Argument_1;
      type Result_Pointer is access all Result_Type;

      function Overridden (Self : Extended) return Boolean is (Script_Overrides (Self, Method_Name));

      function Call
        (Self    : Extended;
         Item_1  : Argument_1;
         Default : Result_Type)
        return Result_Type is
      begin
         if Overridden (Self) then
            return From_Variant (Call_Script (Self, Method_Name, [To_Variant (Item_1)]));
         end if;
         return Default;
      end Call;

      procedure Add_To_Class is
      begin
         Registry.Add_Script_Method
           (Class, Method_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))],
            True, Kind_Of (Result_Pointer'(null)));
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Script_Function_1;

   package body Script_Function_2 is

      type Pointer_1 is access all Argument_1;
      type Pointer_2 is access all Argument_2;
      type Result_Pointer is access all Result_Type;

      function Overridden (Self : Extended) return Boolean is (Script_Overrides (Self, Method_Name));

      function Call
        (Self    : Extended;
         Item_1  : Argument_1;
         Item_2  : Argument_2;
         Default : Result_Type)
        return Result_Type is
      begin
         if Overridden (Self) then
            return From_Variant (Call_Script (Self, Method_Name, [To_Variant (Item_1), To_Variant (Item_2)]));
         end if;
         return Default;
      end Call;

      procedure Add_To_Class is
      begin
         Registry.Add_Script_Method
           (Class, Method_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))],
            True, Kind_Of (Result_Pointer'(null)));
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Script_Function_2;

   package body Script_Function_3 is

      type Pointer_1 is access all Argument_1;
      type Pointer_2 is access all Argument_2;
      type Pointer_3 is access all Argument_3;
      type Result_Pointer is access all Result_Type;

      function Overridden (Self : Extended) return Boolean is (Script_Overrides (Self, Method_Name));

      function Call
        (Self    : Extended;
         Item_1  : Argument_1;
         Item_2  : Argument_2;
         Item_3  : Argument_3;
         Default : Result_Type)
        return Result_Type is
      begin
         if Overridden (Self) then
            return From_Variant (Call_Script (Self, Method_Name, [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]));
         end if;
         return Default;
      end Call;

      procedure Add_To_Class is
      begin
         Registry.Add_Script_Method
           (Class, Method_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
             (+Name_3, Kind_Of (Pointer_3'(null)))],
            True, Kind_Of (Result_Pointer'(null)));
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Script_Function_3;

   package body Script_Function_4 is

      type Pointer_1 is access all Argument_1;
      type Pointer_2 is access all Argument_2;
      type Pointer_3 is access all Argument_3;
      type Pointer_4 is access all Argument_4;
      type Result_Pointer is access all Result_Type;

      function Overridden (Self : Extended) return Boolean is (Script_Overrides (Self, Method_Name));

      function Call
        (Self    : Extended;
         Item_1  : Argument_1;
         Item_2  : Argument_2;
         Item_3  : Argument_3;
         Item_4  : Argument_4;
         Default : Result_Type)
        return Result_Type is
      begin
         if Overridden (Self) then
            return From_Variant (Call_Script (Self, Method_Name, [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]));
         end if;
         return Default;
      end Call;

      procedure Add_To_Class is
      begin
         Registry.Add_Script_Method
           (Class, Method_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
             (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))],
            True, Kind_Of (Result_Pointer'(null)));
      end Add_To_Class;

   begin
      Enqueue (Add_To_Class'Unrestricted_Access);
   end Script_Function_4;

end Godot.Classes;
