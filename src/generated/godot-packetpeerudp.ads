--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.PacketPeer;
with Godot.Signals;

package Godot.PacketPeerUDP is

   type PacketPeerUDP is new Godot.PacketPeer.PacketPeer with null record;

   --  A new PacketPeerUDP, like PacketPeerUDP.new () in GDScript.
   function Create return PacketPeerUDP'Class;

   function Bind
     (Self          : Godot.PacketPeerUDP.PacketPeerUDP;
      Port          : Integer;
      Bind_Address  : Godot.GString := "*";
      Recv_Buf_Size : Integer := 65536) return Godot.Global_Scope.Error;

   --  Bind, raising Godot_Error unless the result is OK.
   procedure Bind
     (Self          : Godot.PacketPeerUDP.PacketPeerUDP;
      Port          : Integer;
      Bind_Address  : Godot.GString := "*";
      Recv_Buf_Size : Integer := 65536);

   procedure Close (Self : Godot.PacketPeerUDP.PacketPeerUDP);

   function Wait (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Godot.Global_Scope.Error;

   --  Wait, raising Godot_Error unless the result is OK.
   procedure Wait (Self : Godot.PacketPeerUDP.PacketPeerUDP);

   function Is_Bound (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Boolean;

   function Connect_To_Host
     (Self : Godot.PacketPeerUDP.PacketPeerUDP;
      Host : Godot.GString;
      Port : Integer) return Godot.Global_Scope.Error;

   --  Connect_To_Host, raising Godot_Error unless the result is OK.
   procedure Connect_To_Host
     (Self : Godot.PacketPeerUDP.PacketPeerUDP;
      Host : Godot.GString;
      Port : Integer);

   function Is_Socket_Connected (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Boolean;

   function Get_Packet_Ip (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Godot.GString;

   function Get_Packet_Port (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Integer;

   function Get_Local_Port (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Integer;

   function Set_Dest_Address
     (Self : Godot.PacketPeerUDP.PacketPeerUDP;
      Host : Godot.GString;
      Port : Integer) return Godot.Global_Scope.Error;

   --  Set_Dest_Address, raising Godot_Error unless the result is OK.
   procedure Set_Dest_Address
     (Self : Godot.PacketPeerUDP.PacketPeerUDP;
      Host : Godot.GString;
      Port : Integer);

   procedure Set_Broadcast_Enabled (Self : Godot.PacketPeerUDP.PacketPeerUDP; Enabled : Boolean);

   function Join_Multicast_Group
     (Self              : Godot.PacketPeerUDP.PacketPeerUDP;
      Multicast_Address : Godot.GString;
      Interface_Name    : Godot.GString) return Godot.Global_Scope.Error;

   --  Join_Multicast_Group, raising Godot_Error unless the result is OK.
   procedure Join_Multicast_Group
     (Self              : Godot.PacketPeerUDP.PacketPeerUDP;
      Multicast_Address : Godot.GString;
      Interface_Name    : Godot.GString);

   function Leave_Multicast_Group
     (Self              : Godot.PacketPeerUDP.PacketPeerUDP;
      Multicast_Address : Godot.GString;
      Interface_Name    : Godot.GString) return Godot.Global_Scope.Error;

   --  Leave_Multicast_Group, raising Godot_Error unless the result is OK.
   procedure Leave_Multicast_Group
     (Self              : Godot.PacketPeerUDP.PacketPeerUDP;
      Multicast_Address : Godot.GString;
      Interface_Name    : Godot.GString);

   --  Make Extended, an Ada type derived from PacketPeerUDP, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PacketPeerUDP.PacketPeerUDP with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PacketPeerUDP;
