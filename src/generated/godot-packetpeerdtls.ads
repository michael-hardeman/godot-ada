--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PacketPeer;
with Godot.Signals;
limited with Godot.PacketPeerUDP;
limited with Godot.TLSOptions;

package Godot.PacketPeerDTLS is

   type PacketPeerDTLS is new Godot.PacketPeer.PacketPeer with null record;

   type Status is
     (STATUS_DISCONNECTED,
      STATUS_HANDSHAKING,
      STATUS_CONNECTED,
      STATUS_ERROR,
      STATUS_ERROR_HOSTNAME_MISMATCH);
   for Status use
     (STATUS_DISCONNECTED => 0,
      STATUS_HANDSHAKING => 1,
      STATUS_CONNECTED => 2,
      STATUS_ERROR => 3,
      STATUS_ERROR_HOSTNAME_MISMATCH => 4);
   for Status'Size use 64;

   --  A new PacketPeerDTLS, like PacketPeerDTLS.new () in GDScript.
   function Create return PacketPeerDTLS'Class;

   procedure Poll (Self : Godot.PacketPeerDTLS.PacketPeerDTLS);

   function Connect_To_Peer
     (Self           : Godot.PacketPeerDTLS.PacketPeerDTLS;
      Packet_Peer    : Godot.PacketPeerUDP.PacketPeerUDP'Class;
      Hostname       : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   --  Connect_To_Peer, raising Godot_Error unless the result is OK.
   procedure Connect_To_Peer
     (Self           : Godot.PacketPeerDTLS.PacketPeerDTLS;
      Packet_Peer    : Godot.PacketPeerUDP.PacketPeerUDP'Class;
      Hostname       : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class);

   --  Connect_To_Peer with Client_Options at its default.
   function Connect_To_Peer
     (Self        : Godot.PacketPeerDTLS.PacketPeerDTLS;
      Packet_Peer : Godot.PacketPeerUDP.PacketPeerUDP'Class;
      Hostname    : Godot.GString) return Godot.Global_Scope.Error;

   --  Connect_To_Peer, raising Godot_Error unless the result is OK.
   procedure Connect_To_Peer
     (Self        : Godot.PacketPeerDTLS.PacketPeerDTLS;
      Packet_Peer : Godot.PacketPeerUDP.PacketPeerUDP'Class;
      Hostname    : Godot.GString);

   function Get_Status (Self : Godot.PacketPeerDTLS.PacketPeerDTLS) return Godot.PacketPeerDTLS.Status;

   procedure Disconnect_From_Peer (Self : Godot.PacketPeerDTLS.PacketPeerDTLS);

   --  Make Extended, an Ada type derived from PacketPeerDTLS, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PacketPeerDTLS.PacketPeerDTLS with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "PacketPeerDTLS", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PacketPeerDTLS;
