--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.MultiplayerAPI;
with Godot.Signals;
limited with Godot.MultiplayerPeer;

package Godot.SceneMultiplayer is

   type SceneMultiplayer is new Godot.MultiplayerAPI.MultiplayerAPI with null record;

   --  A new SceneMultiplayer, like SceneMultiplayer.new () in GDScript.
   function Create return SceneMultiplayer'Class;

   procedure Set_Root_Path (Self : Godot.SceneMultiplayer.SceneMultiplayer; Path : Godot.NodePath);

   function Get_Root_Path (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Godot.NodePath;

   procedure Clear (Self : Godot.SceneMultiplayer.SceneMultiplayer);

   procedure Disconnect_Peer (Self : Godot.SceneMultiplayer.SceneMultiplayer; Id : Integer);

   function Get_Authenticating_Peers (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Godot.PackedInt32Array;

   function Send_Auth
     (Self : Godot.SceneMultiplayer.SceneMultiplayer;
      Id   : Integer;
      Data : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Send_Auth, raising Godot_Error unless the result is OK.
   procedure Send_Auth
     (Self : Godot.SceneMultiplayer.SceneMultiplayer;
      Id   : Integer;
      Data : Godot.PackedByteArray);

   function Complete_Auth
     (Self : Godot.SceneMultiplayer.SceneMultiplayer;
      Id   : Integer) return Godot.Global_Scope.Error;

   --  Complete_Auth, raising Godot_Error unless the result is OK.
   procedure Complete_Auth (Self : Godot.SceneMultiplayer.SceneMultiplayer; Id : Integer);

   procedure Set_Auth_Callback (Self : Godot.SceneMultiplayer.SceneMultiplayer; Callback : Godot.Callable);

   function Get_Auth_Callback (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Godot.Callable;

   procedure Set_Auth_Timeout (Self : Godot.SceneMultiplayer.SceneMultiplayer; Timeout : Long_Float);

   function Get_Auth_Timeout (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Long_Float;

   procedure Set_Refuse_New_Connections (Self : Godot.SceneMultiplayer.SceneMultiplayer; Refuse : Boolean);

   function Is_Refusing_New_Connections (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Boolean;

   procedure Set_Allow_Object_Decoding (Self : Godot.SceneMultiplayer.SceneMultiplayer; Enable : Boolean);

   function Is_Object_Decoding_Allowed (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Boolean;

   procedure Set_Server_Relay_Enabled (Self : Godot.SceneMultiplayer.SceneMultiplayer; Enabled : Boolean);

   function Is_Server_Relay_Enabled (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Boolean;

   function Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Mode    : Godot.MultiplayerPeer.TransferMode;
      Channel : Integer := 0) return Godot.Global_Scope.Error;

   --  Send_Bytes, raising Godot_Error unless the result is OK.
   procedure Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Mode    : Godot.MultiplayerPeer.TransferMode;
      Channel : Integer := 0);

   --  Send_Bytes with Mode at its default.
   function Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Channel : Integer := 0) return Godot.Global_Scope.Error;

   --  Send_Bytes, raising Godot_Error unless the result is OK.
   procedure Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Channel : Integer := 0);

   function Get_Max_Sync_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Integer;

   procedure Set_Max_Sync_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer; Size : Integer);

   function Get_Max_Delta_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Integer;

   procedure Set_Max_Delta_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer; Size : Integer);

   --  Make Extended, an Ada type derived from SceneMultiplayer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SceneMultiplayer.SceneMultiplayer with private;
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

end Godot.SceneMultiplayer;
