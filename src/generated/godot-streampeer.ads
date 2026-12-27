--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.StreamPeer is

   --  Abstract base class for interacting with streams.
   --
   --  StreamPeer is an abstract base class mostly used for stream-based protocols (such as TCP). It provides an
   --  API for sending and receiving data through streams as raw data or strings.
   --  Note: When exporting to Android, make sure to enable the INTERNET permission in the Android export preset
   --  before exporting the project or using remote deploy. Otherwise, network communication of any kind will be
   --  blocked by Android.
   type StreamPeer is new Godot.RefCounted.RefCounted with null record;

   --  Sends a chunk of data through the connection, blocking if necessary until the data is done sending. This
   --  function returns an Error code.
   function Put_Data
     (Self : Godot.StreamPeer.StreamPeer;
      Data : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Put_Data, raising Godot_Error unless the result is OK.
   procedure Put_Data (Self : Godot.StreamPeer.StreamPeer; Data : Godot.PackedByteArray);

   --  Sends a chunk of data through the connection. If all the data could not be sent at once, only part of it
   --  will. This function returns two values, an Error code and an integer, describing how much data was
   --  actually sent.
   function Put_Partial_Data (Self : Godot.StreamPeer.StreamPeer; Data : Godot.PackedByteArray) return Godot.GArray;

   --  Returns a chunk data with the received bytes, as an Array containing two elements: an Error constant and a
   --  PackedByteArray. Bytes is the number of bytes to be received. If not enough bytes are available, the
   --  function will block until the desired amount is received.
   function Get_Data (Self : Godot.StreamPeer.StreamPeer; Bytes : Integer) return Godot.GArray;

   --  Returns a chunk data with the received bytes, as an Array containing two elements: an Error constant and a
   --  PackedByteArray. Bytes is the number of bytes to be received. If not enough bytes are available, the
   --  function will return how many were actually received.
   function Get_Partial_Data (Self : Godot.StreamPeer.StreamPeer; Bytes : Integer) return Godot.GArray;

   --  Returns the number of bytes this StreamPeer has available.
   function Get_Available_Bytes (Self : Godot.StreamPeer.StreamPeer) return Integer;

   --  If true, this StreamPeer will using big-endian format for encoding and decoding.
   procedure Set_Big_Endian (Self : Godot.StreamPeer.StreamPeer; Enable : Boolean);

   --  If true, this StreamPeer will using big-endian format for encoding and decoding.
   function Is_Big_Endian_Enabled (Self : Godot.StreamPeer.StreamPeer) return Boolean;

   --  Puts a signed byte into the stream.
   procedure Put_8 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Integer_8);

   --  Puts an unsigned byte into the stream.
   procedure Put_U_8 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Unsigned_8);

   --  Puts a signed 16-bit value into the stream.
   procedure Put_16 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Integer_16);

   --  Puts an unsigned 16-bit value into the stream.
   procedure Put_U_16 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Unsigned_16);

   --  Puts a signed 32-bit value into the stream.
   procedure Put_32 (Self : Godot.StreamPeer.StreamPeer; Value : Integer);

   --  Puts an unsigned 32-bit value into the stream.
   procedure Put_U_32 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Unsigned_32);

   --  Puts a signed 64-bit value into the stream.
   procedure Put_64 (Self : Godot.StreamPeer.StreamPeer; Value : Long_Long_Integer);

   --  Puts an unsigned 64-bit value into the stream.
   procedure Put_U_64 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Unsigned_64);

   --  Puts a half-precision float into the stream.
   procedure Put_Half (Self : Godot.StreamPeer.StreamPeer; Value : Float);

   --  Puts a single-precision float into the stream.
   procedure Put_Float (Self : Godot.StreamPeer.StreamPeer; Value : Float);

   --  Puts a double-precision float into the stream.
   procedure Put_Double (Self : Godot.StreamPeer.StreamPeer; Value : Long_Float);

   --  Puts a zero-terminated ASCII string into the stream prepended by a 32-bit unsigned integer representing
   --  its size.
   --  Note: To put an ASCII string without prepending its size, you can use Put_Data:
   --
   --    put_data("Hello world".to_ascii_buffer())
   procedure Put_String (Self : Godot.StreamPeer.StreamPeer; Value : Godot.GString);

   --  Puts a zero-terminated UTF-8 string into the stream prepended by a 32 bits unsigned integer representing
   --  its size.
   --  Note: To put a UTF-8 string without prepending its size, you can use Put_Data:
   --
   --    put_data("Hello world".to_utf8_buffer())
   procedure Put_Utf_8_String (Self : Godot.StreamPeer.StreamPeer; Value : Godot.GString);

   --  Puts a Variant into the stream. If Full_Objects is true encoding objects is allowed (and can potentially
   --  include code).
   --  Internally, this uses the same encoding mechanism as the @GlobalScope.Var_To_Bytes method.
   procedure Put_Var
     (Self         : Godot.StreamPeer.StreamPeer;
      Value        : Godot.Variant;
      Full_Objects : Boolean := False);

   --  Gets a signed byte from the stream.
   function Get_8 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Integer_8;

   --  Gets an unsigned byte from the stream.
   function Get_U_8 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Unsigned_8;

   --  Gets a signed 16-bit value from the stream.
   function Get_16 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Integer_16;

   --  Gets an unsigned 16-bit value from the stream.
   function Get_U_16 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Unsigned_16;

   --  Gets a signed 32-bit value from the stream.
   function Get_32 (Self : Godot.StreamPeer.StreamPeer) return Integer;

   --  Gets an unsigned 32-bit value from the stream.
   function Get_U_32 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Unsigned_32;

   --  Gets a signed 64-bit value from the stream.
   function Get_64 (Self : Godot.StreamPeer.StreamPeer) return Long_Long_Integer;

   --  Gets an unsigned 64-bit value from the stream.
   function Get_U_64 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Unsigned_64;

   --  Gets a half-precision float from the stream.
   function Get_Half (Self : Godot.StreamPeer.StreamPeer) return Float;

   --  Gets a single-precision float from the stream.
   function Get_Float (Self : Godot.StreamPeer.StreamPeer) return Float;

   --  Gets a double-precision float from the stream.
   function Get_Double (Self : Godot.StreamPeer.StreamPeer) return Long_Float;

   --  Gets an ASCII string with byte-length Bytes from the stream. If Bytes is negative (default) the length
   --  will be read from the stream using the reverse process of Put_String.
   function Get_String (Self : Godot.StreamPeer.StreamPeer; Bytes : Integer := -1) return Godot.GString;

   --  Gets a UTF-8 string with byte-length Bytes from the stream (this decodes the string sent as UTF-8). If
   --  Bytes is negative (default) the length will be read from the stream using the reverse process of
   --  Put_Utf_8_String.
   function Get_Utf_8_String (Self : Godot.StreamPeer.StreamPeer; Bytes : Integer := -1) return Godot.GString;

   --  Gets a Variant from the stream. If Allow_Objects is true, decoding objects is allowed.
   --  Internally, this uses the same decoding mechanism as the @GlobalScope.Bytes_To_Var method.
   --  Warning: Deserialized objects can contain code which gets executed. Do not use this option if the
   --  serialized object comes from untrusted sources to avoid potential security threats such as remote code
   --  execution.
   function Get_Var (Self : Godot.StreamPeer.StreamPeer; Allow_Objects : Boolean := False) return Godot.Variant;

   --  Make Extended, an Ada type derived from StreamPeer, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StreamPeer.StreamPeer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "StreamPeer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.StreamPeer;
