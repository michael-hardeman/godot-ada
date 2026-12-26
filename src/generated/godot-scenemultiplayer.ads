--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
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

      package Shared is new Godot.Classes (Extended, Name, "SceneMultiplayer", Runs_In_Editor, Notification);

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

end Godot.SceneMultiplayer;
