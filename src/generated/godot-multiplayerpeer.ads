--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PacketPeer;
with Godot.Signals;
with Interfaces;

package Godot.MultiplayerPeer is

   type MultiplayerPeer is new Godot.PacketPeer.PacketPeer with null record;

   TARGET_PEER_BROADCAST : constant := 0;
   TARGET_PEER_SERVER : constant := 1;

   type ConnectionStatus is
     (CONNECTION_DISCONNECTED,
      CONNECTION_CONNECTING,
      CONNECTION_CONNECTED);
   for ConnectionStatus use
     (CONNECTION_DISCONNECTED => 0,
      CONNECTION_CONNECTING => 1,
      CONNECTION_CONNECTED => 2);
   for ConnectionStatus'Size use 64;

   type TransferMode is
     (TRANSFER_MODE_UNRELIABLE,
      TRANSFER_MODE_UNRELIABLE_ORDERED,
      TRANSFER_MODE_RELIABLE);
   for TransferMode use
     (TRANSFER_MODE_UNRELIABLE => 0,
      TRANSFER_MODE_UNRELIABLE_ORDERED => 1,
      TRANSFER_MODE_RELIABLE => 2);
   for TransferMode'Size use 64;

   procedure Set_Transfer_Channel (Self : Godot.MultiplayerPeer.MultiplayerPeer; Channel : Integer);

   function Get_Transfer_Channel (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Integer;

   procedure Set_Transfer_Mode
     (Self : Godot.MultiplayerPeer.MultiplayerPeer;
      Mode : Godot.MultiplayerPeer.TransferMode);

   function Get_Transfer_Mode
     (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Godot.MultiplayerPeer.TransferMode;

   procedure Set_Target_Peer (Self : Godot.MultiplayerPeer.MultiplayerPeer; Id : Integer);

   function Get_Packet_Peer (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Integer;

   function Get_Packet_Channel (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Integer;

   function Get_Packet_Mode (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Godot.MultiplayerPeer.TransferMode;

   procedure Poll (Self : Godot.MultiplayerPeer.MultiplayerPeer);

   procedure Close (Self : Godot.MultiplayerPeer.MultiplayerPeer);

   procedure Disconnect_Peer
     (Self  : Godot.MultiplayerPeer.MultiplayerPeer;
      Peer  : Integer;
      Force : Boolean := False);

   function Get_Connection_Status
     (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Godot.MultiplayerPeer.ConnectionStatus;

   function Get_Unique_Id (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Integer;

   function Generate_Unique_Id (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Interfaces.Unsigned_32;

   procedure Set_Refuse_New_Connections (Self : Godot.MultiplayerPeer.MultiplayerPeer; Enable : Boolean);

   function Is_Refusing_New_Connections (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Boolean;

   function Is_Server_Relay_Supported (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Boolean;

   --  Make Extended, an Ada type derived from MultiplayerPeer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MultiplayerPeer.MultiplayerPeer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "MultiplayerPeer", Runs_In_Editor, Notification);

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

end Godot.MultiplayerPeer;
