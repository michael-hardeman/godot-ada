--  What the generated packages call to reach the engine: cached lookups of methods, constructors and operators, and
--  the wrapping of engine objects in Ada tagged types. Not for users.
--
--  Safe to call from any thread Godot calls the extension on.
with Ada.Exceptions;
with Ada.Tags;
with Interfaces;
with System;
with Godot.Thin;

private package Godot.Runtime is

   use type System.Address;

   --  The library handle Godot passed to the entry point.
   Library : Thin.GDExtensionClassLibraryPtr := Thin.GDExtensionClassLibraryPtr (System.Null_Address);

   --  True once the entry point has loaded the interface functions.
   Loaded : Boolean := False;

   --  Log through Godot's error output. Never raises: callbacks from the engine use it last.
   procedure Report (Occurrence : Ada.Exceptions.Exception_Occurrence);
   procedure Report_Error (Message : String);

   --  Raise Program_Error unless the engine is loaded.
   procedure Require_Engine;

   ---------------
   -- Arguments --
   ---------------

   --  The address of each argument value, in order.
   subtype Address_Array is Address_List;
   NO_ARGUMENTS : constant Address_Array (1 .. 0) := [];

   --  Integers travel as int64. These convert the full unsigned range without overflow.
   function To_Integer_64 (Value : Interfaces.Unsigned_64) return Interfaces.Integer_64;
   function To_Unsigned_64 (Value : Interfaces.Integer_64) return Interfaces.Unsigned_64;

   --------------------
   -- Engine methods --
   --------------------

   type Method_Cache is limited private;

   --  Call Class.Method (looked up once, by name and hash) on Object, or statically when Object is null.
   procedure Call
     (Cache     : in out Method_Cache;
      Class     : String;
      Method    : String;
      Hash      : Interfaces.Integer_64;
      Object    : System.Address;
      Arguments : Address_Array;
      Result    : System.Address);

   --  Call a vararg method. Arguments are addresses of Variants; Result is the address of a Variant.
   procedure Call_Vararg
     (Cache     : in out Method_Cache;
      Class     : String;
      Method    : String;
      Hash      : Interfaces.Integer_64;
      Object    : System.Address;
      Arguments : Address_Array;
      Result    : System.Address);

   --  The engine singleton named Name, looked up once.
   type Singleton_Cache is limited private;
   function Singleton (Cache : in out Singleton_Cache; Name : String) return System.Address;

   -----------------------
   -- Built-in values --
   -----------------------

   subtype Variant_Type is Thin.GDExtensionVariantType;

   type Builtin_Method_Cache is limited private;

   procedure Call_Builtin
     (Cache     : in out Builtin_Method_Cache;
      Of_Type   : Variant_Type;
      Method    : String;
      Hash      : Interfaces.Integer_64;
      Base      : System.Address;
      Arguments : Address_Array;
      Result    : System.Address);

   type Utility_Cache is limited private;

   procedure Call_Utility
     (Cache     : in out Utility_Cache;
      Name      : String;
      Hash      : Interfaces.Integer_64;
      Arguments : Address_Array;
      Result    : System.Address);

   type Operator_Cache is limited private;

   procedure Evaluate
     (Cache      : in out Operator_Cache;
      Operator   : Thin.GDExtensionVariantOperator;
      Left_Type  : Variant_Type;
      Right_Type : Variant_Type;
      Left       : System.Address;
      Right      : System.Address;
      Result     : System.Address);

   type Constructor_Cache is limited private;

   --  Construct into Target, which must hold no value (destroyed or never constructed).
   procedure Construct
     (Cache     : in out Constructor_Cache;
      Of_Type   : Variant_Type;
      Index     : Interfaces.Integer_32;
      Target    : System.Address;
      Arguments : Address_Array);

   --  Lifetime of one built-in type with storage in the engine: default construction, copy and destruction.
   type Lifetime (Of_Type : Variant_Type; Copy_Index : Interfaces.Integer_32; Words : Positive) is limited private;

   procedure Default (Kind : in out Lifetime; Target : System.Address);
   --  Target holds a bitwise copy of a value; make it a real copy.
   procedure Copy (Kind : in out Lifetime; Target : System.Address);
   --  Destroy the value in Target, leaving it all zero. Does nothing when Target is already all zero.
   procedure Destroy (Kind : in out Lifetime; Target : System.Address);
   --  Construct in Target (which must hold no value) a copy of the value at Source.
   procedure Copy_From (Kind : in out Lifetime; Target, Source : System.Address);

   --  The same for Variant.
   procedure Variant_Default (Target : System.Address);
   procedure Variant_Copy (Target : System.Address);
   procedure Variant_Destroy (Target : System.Address);
   procedure Variant_Copy_From (Target, Source : System.Address);

   type Variant_Conversion_Cache is limited private;

   --  Variant_Target must hold no value; Value is the address of a value of type Of_Type.
   procedure To_Variant
     (Cache : in out Variant_Conversion_Cache; Of_Type : Variant_Type; Value, Variant_Target : System.Address);

   --  Target must hold no value.
   procedure From_Variant
     (Cache : in out Variant_Conversion_Cache; Of_Type : Variant_Type; Variant, Target : System.Address);

   function Type_Of (Variant : System.Address) return Variant_Type;

   -------------
   -- Strings --
   -------------

   --  Construct a String or StringName in Target (which must hold no value) from UTF-8 text.
   procedure New_String (Target : System.Address; Text : Standard.String);
   procedure New_String_Name (Target : System.Address; Text : Standard.String);

   --  The UTF-8 text of the String at Source.
   function To_UTF_8 (Source : System.Address) return Standard.String;

   --  The UTF-8 text of the StringName at Source.
   function Name_To_UTF_8 (Source : System.Address) return Standard.String;

   --  Destroy the StringName at Target, leaving it empty.
   procedure Free_String_Name (Target : System.Address);

   -------------
   -- Objects --
   -------------

   procedure Destroy_Object (Object : System.Address);

   --  Object, or Godot_Error if it is null: the engine crashes on a method call with no object.
   function Not_Null (Object : System.Address) return System.Address;

   --  Send NOTIFICATION_POSTINITIALIZE, which Godot expects right after construction.
   procedure Post_Initialize (Object : System.Address);
   procedure Reference (Object : System.Address);
   procedure Unreference (Object : System.Address);

   --  Make an Ada wrapper for an engine object. Counted: the wrapper holds a reference (the class is RefCounted).
   type Factory is access function (Handle : System.Address; Counted : Boolean) return Wrapper'Class;

   --  Called by each generated class package as it elaborates. Counted: the class descends from RefCounted.
   procedure Register_Class (Name : Standard.String; Tag : Ada.Tags.Tag; Make : not null Factory; Counted : Boolean);

   --  A new engine object of class Name, wrapped in the Ada type with tag Declared.
   function Construct_Object (Name : Standard.String; Declared : Ada.Tags.Tag) return Wrapper'Class;

   --  Wrap Object in the Ada type of its engine class, or of its nearest ancestor that has an Ada package in the
   --  program; Declared is the tag to use when none has. The wrapper counts a reference when the object's class,
   --  not the declared one, is RefCounted. Owned: Godot gave the caller that reference already.
   function Wrap (Object : System.Address; Declared : Ada.Tags.Tag; Owned : Boolean) return Wrapper'Class;

private

   --  The caches fill on first use, from whichever thread gets there. Their fields are atomic: two threads racing
   --  both fetch the same pointer from the engine and store it, and no thread sees half a pointer.

   type Method_Cache is limited record
      Bind : Thin.GDExtensionMethodBindPtr := Thin.GDExtensionMethodBindPtr (System.Null_Address) with Atomic;
   end record;

   type Singleton_Cache is limited record
      Object : System.Address := System.Null_Address with Atomic;
   end record;

   type Builtin_Method_Cache is limited record
      Method : Thin.GDExtensionPtrBuiltInMethod with Atomic;
   end record;

   type Utility_Cache is limited record
      Method : Thin.GDExtensionPtrUtilityFunction with Atomic;
   end record;

   type Operator_Cache is limited record
      Evaluator : Thin.GDExtensionPtrOperatorEvaluator with Atomic;
   end record;

   type Constructor_Cache is limited record
      Constructor : Thin.GDExtensionPtrConstructor with Atomic;
   end record;

   type Lifetime (Of_Type : Variant_Type; Copy_Index : Interfaces.Integer_32; Words : Positive) is limited record
      Default_Constructor : Constructor_Cache;
      Copy_Constructor    : Constructor_Cache;
      Destructor          : Thin.GDExtensionPtrDestructor with Atomic;
   end record;

   type Variant_Conversion_Cache is limited record
      To_Variant   : Thin.GDExtensionVariantFromTypeConstructorFunc with Atomic;
      From_Variant : Thin.GDExtensionTypeFromVariantConstructorFunc with Atomic;
   end record;

end Godot.Runtime;
