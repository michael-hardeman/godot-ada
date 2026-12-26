with Ada.Containers.Hashed_Maps;
with Ada.Containers.Indefinite_Hashed_Maps;
with Ada.Strings.Hash;
with Ada.Unchecked_Conversion;
with Interfaces.C.Strings;
with Godot.Engine_Hashes;

package body Godot.Runtime is

   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_64;
   use type Thin.GDExtensionBool;
   use type Thin.GDExtensionCallErrorType;
   use type Thin.GDExtensionMethodBindPtr;
   use type Thin.GDExtensionPtrBuiltInMethod;
   use type Thin.GDExtensionPtrConstructor;
   use type Thin.GDExtensionPtrDestructor;
   use type Thin.GDExtensionPtrOperatorEvaluator;
   use type Thin.GDExtensionPtrUtilityFunction;
   use type Thin.GDExtensionTypeFromVariantConstructorFunc;
   use type Thin.GDExtensionVariantFromTypeConstructorFunc;
   use type Thin.GDExtensionInterfacePrintError;

   function To_Chars is new Ada.Unchecked_Conversion (System.Address, Interfaces.C.Strings.chars_ptr);

   ---------------
   -- Reporting --
   ---------------

   procedure Print (Description, Location : Standard.String) is
      use Interfaces.C;
      C_Description : aliased char_array := To_C (Description);
      C_Location    : aliased char_array := To_C (Location);
      C_Empty       : aliased char_array := To_C ("");
   begin
      if Thin.print_error /= null then
         Thin.print_error
           (p_description   => Strings.To_Chars_Ptr (C_Description'Unchecked_Access),
            p_function      => Strings.To_Chars_Ptr (C_Empty'Unchecked_Access),
            p_file          => Strings.To_Chars_Ptr (C_Location'Unchecked_Access),
            p_line          => 0,
            p_editor_notify => 1);
      end if;
   end Print;

   procedure Report (Occurrence : Ada.Exceptions.Exception_Occurrence) is
   begin
      Print (Ada.Exceptions.Exception_Name (Occurrence) & ": " & Ada.Exceptions.Exception_Message (Occurrence),
             Ada.Exceptions.Exception_Information (Occurrence));
   exception
      when others =>
         null;  --  Nothing left to report with; an exception must not reach the engine.
   end Report;

   procedure Report_Error (Message : Standard.String) is
   begin
      Print (Message, "godot_ada");
   exception
      when others =>
         null;
   end Report_Error;

   procedure Require_Engine is
   begin
      if not Loaded then
         raise Program_Error with "Godot values and objects only exist while the engine has the library loaded; "
           & "do not declare them at library level";
      end if;
   end Require_Engine;

   ---------------
   -- Arguments --
   ---------------

   function Signed is new Ada.Unchecked_Conversion (Interfaces.Unsigned_64, Interfaces.Integer_64);
   function Unsigned is new Ada.Unchecked_Conversion (Interfaces.Integer_64, Interfaces.Unsigned_64);

   function To_Integer_64 (Value : Interfaces.Unsigned_64) return Interfaces.Integer_64 is (Signed (Value));
   function To_Unsigned_64 (Value : Interfaces.Integer_64) return Interfaces.Unsigned_64 is (Unsigned (Value));

   type Thin_Arguments is array (Positive range <>) of aliased Thin.GDExtensionConstTypePtr;

   function To_Thin (Arguments : Address_Array) return Thin_Arguments is
      Result : Thin_Arguments (Arguments'Range);
   begin
      for Index in Arguments'Range loop
         Result (Index) := Thin.GDExtensionConstTypePtr (Arguments (Index));
      end loop;
      return Result;
   end To_Thin;

   type Thin_Variants is array (Positive range <>) of aliased Thin.GDExtensionConstVariantPtr;

   function To_Variants (Arguments : Address_Array) return Thin_Variants is
      Result : Thin_Variants (Arguments'Range);
   begin
      for Index in Arguments'Range loop
         Result (Index) := Thin.GDExtensionConstVariantPtr (Arguments (Index));
      end loop;
      return Result;
   end To_Variants;

   ------------------
   -- String names --
   ------------------

   --  The storage of a StringName. Tagged, so that parameters pass by reference and Pointer gives the address of
   --  the caller's object.
   type Name is tagged record
      Bits : aliased Interfaces.Unsigned_64 := 0;
   end record;

   function Make_Name (Text : Standard.String) return Name is
      Result : Name;
   begin
      Require_Engine;
      Thin.string_name_new_with_utf8_chars_and_len
        (Thin.GDExtensionUninitializedStringNamePtr (Result.Bits'Address), To_Chars (Text'Address), Text'Length);
      return Result;
   end Make_Name;

   String_Name_Destructor : Thin.GDExtensionPtrDestructor with Atomic;

   procedure Free (Item : in out Name) is
   begin
      if Item.Bits /= 0 then
         if String_Name_Destructor = null then
            String_Name_Destructor := Thin.variant_get_ptr_destructor (Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME);
         end if;
         String_Name_Destructor (Thin.GDExtensionTypePtr (Item.Bits'Address));
         Item.Bits := 0;
      end if;
   end Free;

   function Pointer (Item : Name) return Thin.GDExtensionConstStringNamePtr is
     (Thin.GDExtensionConstStringNamePtr (Item.Bits'Address));

   --------------------
   -- Engine methods --
   --------------------

   function Bind (Cache : in out Method_Cache; Class, Method : Standard.String; Hash : Interfaces.Integer_64)
     return Thin.GDExtensionMethodBindPtr is
   begin
      if Cache.Bind = Thin.GDExtensionMethodBindPtr (System.Null_Address) then
         declare
            Class_Name  : Name := Make_Name (Class);
            Method_Name : Name := Make_Name (Method);
         begin
            Cache.Bind := Thin.classdb_get_method_bind (Pointer (Class_Name), Pointer (Method_Name), Hash);
            Free (Class_Name);
            Free (Method_Name);
         end;
         if Cache.Bind = Thin.GDExtensionMethodBindPtr (System.Null_Address) then
            raise Program_Error with "this Godot has no method " & Class & "." & Method & " with hash" & Hash'Image;
         end if;
      end if;
      return Cache.Bind;
   end Bind;

   procedure Call
     (Cache     : in out Method_Cache;
      Class     : Standard.String;
      Method    : Standard.String;
      Hash      : Interfaces.Integer_64;
      Object    : System.Address;
      Arguments : Address_Array;
      Result    : System.Address)
   is
      Method_Bind    : constant Thin.GDExtensionMethodBindPtr := Bind (Cache, Class, Method, Hash);
      Thin_Arguments : constant Runtime.Thin_Arguments := To_Thin (Arguments);
   begin
      Thin.object_method_bind_ptrcall
        (p_method_bind => Method_Bind,
         p_instance    => Thin.GDExtensionObjectPtr (Object),
         p_args        => (if Arguments'Length = 0 then null else Thin_Arguments (Thin_Arguments'First)'Access),
         r_ret         => Thin.GDExtensionTypePtr (Result));
   end Call;

   procedure Call_Vararg
     (Cache     : in out Method_Cache;
      Class     : Standard.String;
      Method    : Standard.String;
      Hash      : Interfaces.Integer_64;
      Object    : System.Address;
      Arguments : Address_Array;
      Result    : System.Address)
   is
      Method_Bind : constant Thin.GDExtensionMethodBindPtr := Bind (Cache, Class, Method, Hash);
      Variants    : constant Thin_Variants := To_Variants (Arguments);
      Error       : aliased Thin.GDExtensionCallError := (Thin.GDEXTENSION_CALL_OK, 0, 0);
   begin
      --  Result holds a Variant already; the call writes a new one over it.
      Variant_Destroy (Result);
      Thin.object_method_bind_call
        (p_method_bind => Method_Bind,
         p_instance    => Thin.GDExtensionObjectPtr (Object),
         p_args        => (if Arguments'Length = 0 then null else Variants (Variants'First)'Access),
         p_arg_count   => Arguments'Length,
         r_ret         => Thin.GDExtensionUninitializedVariantPtr (Result),
         r_error       => Error'Access);
      if Error.error /= Thin.GDEXTENSION_CALL_OK then
         raise Godot_Error with Class & "." & Method & " failed: call error" & Error.error'Image & ", argument"
           & Error.argument'Image & ", expected" & Error.expected'Image;
      end if;
   end Call_Vararg;

   function Singleton (Cache : in out Singleton_Cache; Name : Standard.String) return System.Address is
   begin
      if Cache.Object = System.Null_Address then
         declare
            Singleton_Name : Runtime.Name := Make_Name (Name);
         begin
            Cache.Object := System.Address (Thin.global_get_singleton (Pointer (Singleton_Name)));
            Free (Singleton_Name);
         end;
         if Cache.Object = System.Null_Address then
            raise Program_Error with "this Godot has no singleton " & Name;
         end if;
      end if;
      return Cache.Object;
   end Singleton;

   ---------------------
   -- Built-in values --
   ---------------------

   procedure Call_Builtin
     (Cache     : in out Builtin_Method_Cache;
      Of_Type   : Variant_Type;
      Method    : Standard.String;
      Hash      : Interfaces.Integer_64;
      Base      : System.Address;
      Arguments : Address_Array;
      Result    : System.Address)
   is
      Thin_Arguments : constant Runtime.Thin_Arguments := To_Thin (Arguments);
   begin
      if Cache.Method = null then
         declare
            Method_Name : Name := Make_Name (Method);
         begin
            Cache.Method := Thin.variant_get_ptr_builtin_method (Of_Type, Pointer (Method_Name), Hash);
            Free (Method_Name);
         end;
         if Cache.Method = null then
            raise Program_Error with "this Godot has no built-in method " & Method & " for type" & Of_Type'Image;
         end if;
      end if;
      Cache.Method
        (p_base           => Thin.GDExtensionTypePtr (Base),
         p_args           => (if Arguments'Length = 0 then null else Thin_Arguments (Thin_Arguments'First)'Access),
         r_return         => Thin.GDExtensionTypePtr (Result),
         p_argument_count => Arguments'Length);
   end Call_Builtin;

   procedure Call_Utility
     (Cache     : in out Utility_Cache;
      Name      : Standard.String;
      Hash      : Interfaces.Integer_64;
      Arguments : Address_Array;
      Result    : System.Address)
   is
      Thin_Arguments : constant Runtime.Thin_Arguments := To_Thin (Arguments);
   begin
      if Cache.Method = null then
         declare
            Function_Name : Runtime.Name := Make_Name (Name);
         begin
            Cache.Method := Thin.variant_get_ptr_utility_function (Pointer (Function_Name), Hash);
            Free (Function_Name);
         end;
         if Cache.Method = null then
            raise Program_Error with "this Godot has no utility function " & Name;
         end if;
      end if;
      Cache.Method
        (Thin.GDExtensionTypePtr (Result),
         (if Arguments'Length = 0 then null else Thin_Arguments (Thin_Arguments'First)'Access),
         Arguments'Length);
   end Call_Utility;

   procedure Evaluate
     (Cache      : in out Operator_Cache;
      Operator   : Thin.GDExtensionVariantOperator;
      Left_Type  : Variant_Type;
      Right_Type : Variant_Type;
      Left       : System.Address;
      Right      : System.Address;
      Result     : System.Address) is
   begin
      if Cache.Evaluator = null then
         Require_Engine;
         Cache.Evaluator := Thin.variant_get_ptr_operator_evaluator (Operator, Left_Type, Right_Type);
         if Cache.Evaluator = null then
            raise Program_Error with "this Godot has no operator" & Operator'Image & " for types" & Left_Type'Image
              & " and" & Right_Type'Image;
         end if;
      end if;
      Cache.Evaluator
        (Thin.GDExtensionConstTypePtr (Left), Thin.GDExtensionConstTypePtr (Right), Thin.GDExtensionTypePtr (Result));
   end Evaluate;

   procedure Construct
     (Cache     : in out Constructor_Cache;
      Of_Type   : Variant_Type;
      Index     : Interfaces.Integer_32;
      Target    : System.Address;
      Arguments : Address_Array)
   is
      Thin_Arguments : constant Runtime.Thin_Arguments := To_Thin (Arguments);
   begin
      if Cache.Constructor = null then
         Require_Engine;
         Cache.Constructor := Thin.variant_get_ptr_constructor (Of_Type, Index);
         if Cache.Constructor = null then
            raise Program_Error with "this Godot has no constructor" & Index'Image & " for type" & Of_Type'Image;
         end if;
      end if;
      Cache.Constructor
        (Thin.GDExtensionUninitializedTypePtr (Target),
         (if Arguments'Length = 0 then null else Thin_Arguments (Thin_Arguments'First)'Access));
   end Construct;

   type Words is array (Positive range <>) of Interfaces.Unsigned_64;

   procedure Default (Kind : in out Lifetime; Target : System.Address) is
   begin
      Construct (Kind.Default_Constructor, Kind.Of_Type, 0, Target, NO_ARGUMENTS);
   end Default;

   procedure Copy (Kind : in out Lifetime; Target : System.Address) is
      Value  : Words (1 .. Kind.Words) with Import, Address => Target;
      Source : aliased constant Words := Value;  --  The bitwise copy, still owned by the original.
   begin
      Construct (Kind.Copy_Constructor, Kind.Of_Type, Kind.Copy_Index, Target, [1 => Source'Address]);
   end Copy;

   procedure Destroy (Kind : in out Lifetime; Target : System.Address) is
      Value : Words (1 .. Kind.Words) with Import, Address => Target;
   begin
      if Value /= [1 .. Kind.Words => 0] then
         if Kind.Destructor = null then
            Require_Engine;
            Kind.Destructor := Thin.variant_get_ptr_destructor (Kind.Of_Type);
         end if;
         Kind.Destructor (Thin.GDExtensionTypePtr (Target));
         Value := [others => 0];
      end if;
   end Destroy;

   procedure Copy_From (Kind : in out Lifetime; Target, Source : System.Address) is
   begin
      Construct (Kind.Copy_Constructor, Kind.Of_Type, Kind.Copy_Index, Target, [1 => Source]);
   end Copy_From;

   VARIANT_WORDS : constant := 3;

   procedure Variant_Default (Target : System.Address) is
   begin
      Require_Engine;
      Thin.variant_new_nil (Thin.GDExtensionUninitializedVariantPtr (Target));
   end Variant_Default;

   procedure Variant_Copy (Target : System.Address) is
      Value  : Words (1 .. VARIANT_WORDS) with Import, Address => Target;
      Source : aliased constant Words := Value;
   begin
      Thin.variant_new_copy (Thin.GDExtensionUninitializedVariantPtr (Target),
                             Thin.GDExtensionConstVariantPtr (Source'Address));
   end Variant_Copy;

   procedure Variant_Copy_From (Target, Source : System.Address) is
   begin
      Thin.variant_new_copy
        (Thin.GDExtensionUninitializedVariantPtr (Target), Thin.GDExtensionConstVariantPtr (Source));
   end Variant_Copy_From;

   procedure Variant_Destroy (Target : System.Address) is
      Value : Words (1 .. VARIANT_WORDS) with Import, Address => Target;
   begin
      --  A nil Variant (type 0) holds nothing; all zero is nil.
      if Value /= [1 .. VARIANT_WORDS => 0] then
         Thin.variant_destroy (Thin.GDExtensionVariantPtr (Target));
         Value := [others => 0];
      end if;
   end Variant_Destroy;

   procedure To_Variant
     (Cache : in out Variant_Conversion_Cache; Of_Type : Variant_Type; Value, Variant_Target : System.Address) is
   begin
      if Cache.To_Variant = null then
         Require_Engine;
         Cache.To_Variant := Thin.get_variant_from_type_constructor (Of_Type);
      end if;
      Cache.To_Variant (Thin.GDExtensionUninitializedVariantPtr (Variant_Target), Thin.GDExtensionTypePtr (Value));
   end To_Variant;

   procedure From_Variant
     (Cache : in out Variant_Conversion_Cache; Of_Type : Variant_Type; Variant, Target : System.Address) is
   begin
      if Cache.From_Variant = null then
         Require_Engine;
         Cache.From_Variant := Thin.get_variant_to_type_constructor (Of_Type);
      end if;
      Cache.From_Variant (Thin.GDExtensionUninitializedTypePtr (Target), Thin.GDExtensionVariantPtr (Variant));
   end From_Variant;

   function Type_Of (Variant : System.Address) return Variant_Type is
     (Thin.variant_get_type (Thin.GDExtensionConstVariantPtr (Variant)));

   -------------
   -- Strings --
   -------------

   procedure New_String (Target : System.Address; Text : Standard.String) is
      Unused : Thin.GDExtensionInt;
   begin
      Require_Engine;
      Unused := Thin.string_new_with_utf8_chars_and_len2
        (Thin.GDExtensionUninitializedStringPtr (Target), To_Chars (Text'Address), Text'Length);
   end New_String;

   procedure New_String_Name (Target : System.Address; Text : Standard.String) is
   begin
      Require_Engine;
      Thin.string_name_new_with_utf8_chars_and_len
        (Thin.GDExtensionUninitializedStringNamePtr (Target), To_Chars (Text'Address), Text'Length);
   end New_String_Name;

   function To_UTF_8 (Source : System.Address) return Standard.String is
      use Interfaces.C;
      Self   : constant Thin.GDExtensionConstStringPtr := Thin.GDExtensionConstStringPtr (Source);
      Length : constant Thin.GDExtensionInt := Thin.string_to_utf8_chars (Self, null, 0);
   begin
      if Length <= 0 then
         return "";
      end if;
      declare
         Buffer  : char_array (1 .. size_t (Length));
         Written : constant Thin.GDExtensionInt := Thin.string_to_utf8_chars (Self, Buffer (1)'Access, Length);
      begin
         return To_Ada (Buffer (1 .. size_t (Written)), Trim_Nul => False);
      end;
   end To_UTF_8;

   --  The text of a StringName, through a temporary String.
   String_From_Name : Constructor_Cache;
   String_Kind      : Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_STRING, Copy_Index => 1, Words => 1);

   function Name_To_UTF_8 (Source : System.Address) return Standard.String is
      Text : aliased Interfaces.Unsigned_64 := 0;
   begin
      Construct (String_From_Name, Thin.GDEXTENSION_VARIANT_TYPE_STRING, 2, Text'Address, [1 => Source]);
      return Result : constant Standard.String := To_UTF_8 (Text'Address) do
         Destroy (String_Kind, Text'Address);
      end return;
   end Name_To_UTF_8;

   function To_UTF_8 (Item : Name) return Standard.String is (Name_To_UTF_8 (Item.Bits'Address));

   procedure Free_String_Name (Target : System.Address) is
      --  Raw StringName storage, not a Name: Name is tagged, so its Bits do not start at its address.
      Item : Name := (Bits => Interfaces.Unsigned_64'(0));
      Bits : Interfaces.Unsigned_64 with Import, Address => Target;
   begin
      Item.Bits := Bits;
      Free (Item);
      Bits := 0;
   end Free_String_Name;

   -------------
   -- Objects --
   -------------

   procedure Destroy_Object (Object : System.Address) is
   begin
      if Object /= System.Null_Address then
         Thin.object_destroy (Thin.GDExtensionObjectPtr (Object));
      end if;
   end Destroy_Object;

   Reference_Bind   : Method_Cache;
   Unreference_Bind : Method_Cache;

   procedure Reference (Object : System.Address) is
      Unused : aliased Thin.GDExtensionBool := 0;
   begin
      Call (Reference_Bind, "RefCounted", "reference", Engine_Hashes.REFERENCE, Object, NO_ARGUMENTS,
            Unused'Address);
   end Reference;

   procedure Unreference (Object : System.Address) is
      Last : aliased Thin.GDExtensionBool := 0;
   begin
      Call (Unreference_Bind, "RefCounted", "unreference", Engine_Hashes.UNREFERENCE, Object, NO_ARGUMENTS,
            Last'Address);
      if Last /= 0 then
         Thin.object_destroy (Thin.GDExtensionObjectPtr (Object));
      end if;
   end Unreference;

   type Class_Entry is record
      Make    : Factory;
      Counted : Boolean;
   end record;

   --  Ada packages for engine classes, by Godot class name and by Ada tag.
   package Factories_By_Name is new Ada.Containers.Indefinite_Hashed_Maps
     (Key_Type => Standard.String, Element_Type => Class_Entry, Hash => Ada.Strings.Hash, Equivalent_Keys => "=");

   function Hash (Key : Interfaces.Unsigned_64) return Ada.Containers.Hash_Type is
     (Ada.Containers.Hash_Type'Mod (Key xor Interfaces.Shift_Right (Key, 32)));

   --  Engine class (the bits of its interned StringName) to the factory to use for it.
   package Factories_By_Class is new Ada.Containers.Hashed_Maps
     (Key_Type => Interfaces.Unsigned_64, Element_Type => Class_Entry, Hash => Hash, Equivalent_Keys => "=");

   --  Filled as the class packages elaborate, then only read.
   By_Name   : Factories_By_Name.Map;
   By_Tag    : Factories_By_Name.Map;

   --  Filled as Wrap meets classes, from any thread.
   protected By_Class is
      procedure Find (Class : Interfaces.Unsigned_64; Found : out Boolean; Item : out Class_Entry);
      procedure Include (Class : Interfaces.Unsigned_64; Item : Class_Entry);
   private
      Map : Factories_By_Class.Map;
   end By_Class;

   protected body By_Class is

      procedure Find (Class : Interfaces.Unsigned_64; Found : out Boolean; Item : out Class_Entry) is
         Cursor : constant Factories_By_Class.Cursor := Map.Find (Class);
      begin
         Found := Factories_By_Class.Has_Element (Cursor);
         Item := (if Found then Factories_By_Class.Element (Cursor) else (null, False));
      end Find;

      procedure Include (Class : Interfaces.Unsigned_64; Item : Class_Entry) is
      begin
         Map.Include (Class, Item);
      end Include;

   end By_Class;

   procedure Register_Class (Name : Standard.String; Tag : Ada.Tags.Tag; Make : not null Factory; Counted : Boolean)
   is
   begin
      By_Name.Include (Name, (Make, Counted));
      By_Tag.Include (Ada.Tags.External_Tag (Tag), (Make, Counted));
   end Register_Class;

   Class_DB              : Singleton_Cache;
   Get_Parent_Class_Bind : Method_Cache;

   function Parent_Class (Class : Name) return Name is
      Result : aliased Name;
   begin
      Call (Get_Parent_Class_Bind, "ClassDB", "get_parent_class", Engine_Hashes.GET_PARENT_CLASS,
            Singleton (Class_DB, "ClassDB"), [1 => Class.Bits'Address], Result.Bits'Address);
      return Result;
   end Parent_Class;

   --  The factory for the engine class Class: its own Ada package, or its nearest ancestor's. RefCounted always has
   --  a package, so the nearest ancestor of a RefCounted class is RefCounted too.
   function Find (Class : Name; Declared : Ada.Tags.Tag) return Class_Entry is
      Known : Boolean;
      Item  : Class_Entry;
   begin
      By_Class.Find (Class.Bits, Known, Item);
      if Known then
         return Item;
      end if;
      --  Outside the lock, which must not be held across calls into the engine. Two threads may both get here for
      --  one class; they find the same entry.
      declare
         Current : Name := Class;
         Make    : Class_Entry := (null, False);
      begin
         while Make.Make = null and then Current.Bits /= 0 loop
            declare
               Found : constant Factories_By_Name.Cursor := By_Name.Find (To_UTF_8 (Current));
            begin
               if Factories_By_Name.Has_Element (Found) then
                  Make := Factories_By_Name.Element (Found);
               else
                  declare
                     Parent : constant Name := Parent_Class (Current);
                  begin
                     if Current.Bits /= Class.Bits then
                        Free (Current);
                     end if;
                     Current := Parent;
                  end;
               end if;
            end;
         end loop;
         if Current.Bits /= Class.Bits then
            Free (Current);
         end if;
         if Make.Make = null then
            Make := By_Tag.Element (Ada.Tags.External_Tag (Declared));
         end if;
         --  The class's StringName stays alive in the engine's ClassDB, so its bits stay a valid key.
         By_Class.Include (Class.Bits, Make);
         return Make;
      end;
   end Find;

   function Not_Null (Object : System.Address) return System.Address is
   begin
      if Object = System.Null_Address then
         raise Godot_Error with "method call on a null object";
      end if;
      return Object;
   end Not_Null;

   Notification_Bind : Method_Cache;

   procedure Post_Initialize (Object : System.Address) is
      What     : aliased constant Interfaces.Integer_64 := 0;  --  NOTIFICATION_POSTINITIALIZE
      Reversed : aliased constant Thin.GDExtensionBool := 0;
   begin
      Call (Notification_Bind, "Object", "notification", Engine_Hashes.NOTIFICATION, Object,
            [What'Address, Reversed'Address], System.Null_Address);
   end Post_Initialize;

   function Construct_Object (Name : Standard.String; Declared : Ada.Tags.Tag) return Wrapper'Class is
      Class_Name : Runtime.Name := Make_Name (Name);
      Object     : constant System.Address := System.Address (Thin.classdb_construct_object3 (Pointer (Class_Name)));
   begin
      Free (Class_Name);
      if Object = System.Null_Address then
         raise Godot_Error with "Godot cannot create a " & Name;
      end if;
      Post_Initialize (Object);
      --  A new RefCounted object starts with one reference, which the wrapper takes.
      return Wrap (Object, Declared, Owned => True);
   end Construct_Object;

   function Wrap (Object : System.Address; Declared : Ada.Tags.Tag; Owned : Boolean) return Wrapper'Class is
      Class : Name;
   begin
      if Object = System.Null_Address then
         return By_Tag.Element (Ada.Tags.External_Tag (Declared)).Make (Object, Counted => False);
      end if;
      if Thin.object_get_class_name
        (Thin.GDExtensionConstObjectPtr (Object), Library, Thin.GDExtensionUninitializedStringNamePtr
           (Class.Bits'Address)) = 0
      then
         raise Program_Error with "engine object without a class name";
      end if;
      declare
         Found : constant Class_Entry := Find (Class, Declared);
      begin
         Free (Class);
         if Found.Counted and then not Owned then
            Reference (Object);
         end if;
         return Found.Make (Object, Found.Counted);
      end;
   end Wrap;

end Godot.Runtime;
