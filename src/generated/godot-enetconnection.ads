--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.ENetPacketPeer;
limited with Godot.TLSOptions;

package Godot.ENetConnection is

   type ENetConnection is new Godot.RefCounted.RefCounted with null record;

   type CompressionMode is
     (COMPRESS_NONE,
      COMPRESS_RANGE_CODER,
      COMPRESS_FASTLZ,
      COMPRESS_ZLIB,
      COMPRESS_ZSTD);
   for CompressionMode use
     (COMPRESS_NONE => 0,
      COMPRESS_RANGE_CODER => 1,
      COMPRESS_FASTLZ => 2,
      COMPRESS_ZLIB => 3,
      COMPRESS_ZSTD => 4);
   for CompressionMode'Size use 64;

   type EventType is
     (EVENT_ERROR,
      EVENT_NONE,
      EVENT_CONNECT,
      EVENT_DISCONNECT,
      EVENT_RECEIVE);
   for EventType use
     (EVENT_ERROR => -1,
      EVENT_NONE => 0,
      EVENT_CONNECT => 1,
      EVENT_DISCONNECT => 2,
      EVENT_RECEIVE => 3);
   for EventType'Size use 64;

   type HostStatistic is
     (HOST_TOTAL_SENT_DATA,
      HOST_TOTAL_SENT_PACKETS,
      HOST_TOTAL_RECEIVED_DATA,
      HOST_TOTAL_RECEIVED_PACKETS);
   for HostStatistic use
     (HOST_TOTAL_SENT_DATA => 0,
      HOST_TOTAL_SENT_PACKETS => 1,
      HOST_TOTAL_RECEIVED_DATA => 2,
      HOST_TOTAL_RECEIVED_PACKETS => 3);
   for HostStatistic'Size use 64;

   --  A new ENetConnection, like ENetConnection.new () in GDScript.
   function Create return ENetConnection'Class;

   function Create_Host_Bound
     (Self          : Godot.ENetConnection.ENetConnection;
      Bind_Address  : Godot.GString;
      Bind_Port     : Integer;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) return Godot.Global_Scope.Error;

   --  Create_Host_Bound, raising Godot_Error unless the result is OK.
   procedure Create_Host_Bound
     (Self          : Godot.ENetConnection.ENetConnection;
      Bind_Address  : Godot.GString;
      Bind_Port     : Integer;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0);

   function Create_Host
     (Self          : Godot.ENetConnection.ENetConnection;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) return Godot.Global_Scope.Error;

   --  Create_Host, raising Godot_Error unless the result is OK.
   procedure Create_Host
     (Self          : Godot.ENetConnection.ENetConnection;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0);

   procedure Destroy (Self : Godot.ENetConnection.ENetConnection);

   function Connect_To_Host
     (Self     : Godot.ENetConnection.ENetConnection;
      Address  : Godot.GString;
      Port     : Integer;
      Channels : Integer := 0;
      Data     : Integer := 0) return Godot.ENetPacketPeer.ENetPacketPeer'Class;

   function Service (Self : Godot.ENetConnection.ENetConnection; Timeout : Integer := 0) return Godot.GArray;

   procedure Flush (Self : Godot.ENetConnection.ENetConnection);

   procedure Bandwidth_Limit
     (Self          : Godot.ENetConnection.ENetConnection;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0);

   procedure Channel_Limit (Self : Godot.ENetConnection.ENetConnection; Limit : Integer);

   procedure Broadcast
     (Self    : Godot.ENetConnection.ENetConnection;
      Channel : Integer;
      Packet  : Godot.PackedByteArray;
      Flags   : Integer);

   procedure Compress (Self : Godot.ENetConnection.ENetConnection; Mode : Godot.ENetConnection.CompressionMode);

   function Dtls_Server_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Server_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   --  Dtls_Server_Setup, raising Godot_Error unless the result is OK.
   procedure Dtls_Server_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Server_Options : Godot.TLSOptions.TLSOptions'Class);

   function Dtls_Client_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Hostname       : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   --  Dtls_Client_Setup, raising Godot_Error unless the result is OK.
   procedure Dtls_Client_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Hostname       : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class);

   --  Dtls_Client_Setup with Client_Options at its default.
   function Dtls_Client_Setup
     (Self     : Godot.ENetConnection.ENetConnection;
      Hostname : Godot.GString) return Godot.Global_Scope.Error;

   --  Dtls_Client_Setup, raising Godot_Error unless the result is OK.
   procedure Dtls_Client_Setup (Self : Godot.ENetConnection.ENetConnection; Hostname : Godot.GString);

   procedure Refuse_New_Connections (Self : Godot.ENetConnection.ENetConnection; Refuse : Boolean);

   function Pop_Statistic
     (Self      : Godot.ENetConnection.ENetConnection;
      Statistic : Godot.ENetConnection.HostStatistic) return Long_Float;

   function Get_Max_Channels (Self : Godot.ENetConnection.ENetConnection) return Integer;

   function Get_Local_Port (Self : Godot.ENetConnection.ENetConnection) return Integer;

   --  Godot types: the result is Array[ENetPacketPeer].
   function Get_Peers (Self : Godot.ENetConnection.ENetConnection) return Godot.GArray;

   procedure Socket_Send
     (Self                : Godot.ENetConnection.ENetConnection;
      Destination_Address : Godot.GString;
      Destination_Port    : Integer;
      Packet              : Godot.PackedByteArray);

   --  Make Extended, an Ada type derived from ENetConnection, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ENetConnection.ENetConnection with private;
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
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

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

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ENetConnection;
