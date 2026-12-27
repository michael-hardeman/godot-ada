--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.StreamPeer;
limited with Godot.TLSOptions;

package Godot.StreamPeerTLS is

   --  A stream peer that handles TLS connections.
   --
   --  A stream peer that handles TLS connections. This object can be used to connect to a TLS server or accept a
   --  single TLS client connection.
   --  Note: When exporting to Android, make sure to enable the INTERNET permission in the Android export preset
   --  before exporting the project or using remote deploy. Otherwise, network communication of any kind will be
   --  blocked by Android.
   type StreamPeerTLS is new Godot.StreamPeer.StreamPeer with null record;

   type Status is
      --  A status representing a StreamPeerTLS that is disconnected.
     (STATUS_DISCONNECTED,
      --  A status representing a StreamPeerTLS during handshaking.
      STATUS_HANDSHAKING,
      --  A status representing a StreamPeerTLS that is connected to a host.
      STATUS_CONNECTED,
      --  A status representing a StreamPeerTLS in error state.
      STATUS_ERROR,
      --  An error status that shows a mismatch in the TLS certificate domain presented by the host and the
      --  domain requested for validation.
      STATUS_ERROR_HOSTNAME_MISMATCH);
   for Status use
     (STATUS_DISCONNECTED => 0,
      STATUS_HANDSHAKING => 1,
      STATUS_CONNECTED => 2,
      STATUS_ERROR => 3,
      STATUS_ERROR_HOSTNAME_MISMATCH => 4);
   for Status'Size use 64;

   --  A new StreamPeerTLS, like StreamPeerTLS.new () in GDScript.
   function Create return StreamPeerTLS'Class;

   --  Poll the connection to check for incoming bytes. Call this right before StreamPeer.Get_Available_Bytes for
   --  it to work properly.
   procedure Poll (Self : Godot.StreamPeerTLS.StreamPeerTLS);

   --  Accepts a peer connection as a server using the given Server_Options. See TLSOptions.Server.
   function Accept_Stream
     (Self           : Godot.StreamPeerTLS.StreamPeerTLS;
      Stream         : Godot.StreamPeer.StreamPeer'Class;
      Server_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   --  Accept_Stream, raising Godot_Error unless the result is OK.
   procedure Accept_Stream
     (Self           : Godot.StreamPeerTLS.StreamPeerTLS;
      Stream         : Godot.StreamPeer.StreamPeer'Class;
      Server_Options : Godot.TLSOptions.TLSOptions'Class);

   --  Connects to a peer using an underlying StreamPeer Stream and verifying the remote certificate is correctly
   --  signed for the given Common_Name. You can pass the optional Client_Options parameter to customize the
   --  trusted certification authorities, or disable the common name verification. See TLSOptions.Client and
   --  TLSOptions.Client_Unsafe.
   function Connect_To_Stream
     (Self           : Godot.StreamPeerTLS.StreamPeerTLS;
      Stream         : Godot.StreamPeer.StreamPeer'Class;
      Common_Name    : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   --  Connect_To_Stream, raising Godot_Error unless the result is OK.
   procedure Connect_To_Stream
     (Self           : Godot.StreamPeerTLS.StreamPeerTLS;
      Stream         : Godot.StreamPeer.StreamPeer'Class;
      Common_Name    : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class);

   --  Connect_To_Stream with Client_Options at its default.
   function Connect_To_Stream
     (Self        : Godot.StreamPeerTLS.StreamPeerTLS;
      Stream      : Godot.StreamPeer.StreamPeer'Class;
      Common_Name : Godot.GString) return Godot.Global_Scope.Error;

   --  Connect_To_Stream, raising Godot_Error unless the result is OK.
   procedure Connect_To_Stream
     (Self        : Godot.StreamPeerTLS.StreamPeerTLS;
      Stream      : Godot.StreamPeer.StreamPeer'Class;
      Common_Name : Godot.GString);

   --  Returns the status of the connection.
   function Get_Status (Self : Godot.StreamPeerTLS.StreamPeerTLS) return Godot.StreamPeerTLS.Status;

   --  Returns the underlying StreamPeer connection, used in Accept_Stream or Connect_To_Stream.
   function Get_Stream (Self : Godot.StreamPeerTLS.StreamPeerTLS) return Godot.StreamPeer.StreamPeer'Class;

   --  Disconnects from host.
   procedure Disconnect_From_Stream (Self : Godot.StreamPeerTLS.StreamPeerTLS);

   --  Make Extended, an Ada type derived from StreamPeerTLS, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StreamPeerTLS.StreamPeerTLS with private;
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
        (Extended, Name, "StreamPeerTLS", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.StreamPeerTLS;
