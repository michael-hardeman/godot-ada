--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.WebRTCDataChannel;

package Godot.WebRTCPeerConnection is

   type WebRTCPeerConnection is new Godot.RefCounted.RefCounted with null record;

   type ConnectionState is
     (STATE_NEW,
      STATE_CONNECTING,
      STATE_CONNECTED,
      STATE_DISCONNECTED,
      STATE_FAILED,
      STATE_CLOSED);
   for ConnectionState use
     (STATE_NEW => 0,
      STATE_CONNECTING => 1,
      STATE_CONNECTED => 2,
      STATE_DISCONNECTED => 3,
      STATE_FAILED => 4,
      STATE_CLOSED => 5);
   for ConnectionState'Size use 64;

   type GatheringState is
     (GATHERING_STATE_NEW,
      GATHERING_STATE_GATHERING,
      GATHERING_STATE_COMPLETE);
   for GatheringState use
     (GATHERING_STATE_NEW => 0,
      GATHERING_STATE_GATHERING => 1,
      GATHERING_STATE_COMPLETE => 2);
   for GatheringState'Size use 64;

   type SignalingState is
     (SIGNALING_STATE_STABLE,
      SIGNALING_STATE_HAVE_LOCAL_OFFER,
      SIGNALING_STATE_HAVE_REMOTE_OFFER,
      SIGNALING_STATE_HAVE_LOCAL_PRANSWER,
      SIGNALING_STATE_HAVE_REMOTE_PRANSWER,
      SIGNALING_STATE_CLOSED);
   for SignalingState use
     (SIGNALING_STATE_STABLE => 0,
      SIGNALING_STATE_HAVE_LOCAL_OFFER => 1,
      SIGNALING_STATE_HAVE_REMOTE_OFFER => 2,
      SIGNALING_STATE_HAVE_LOCAL_PRANSWER => 3,
      SIGNALING_STATE_HAVE_REMOTE_PRANSWER => 4,
      SIGNALING_STATE_CLOSED => 5);
   for SignalingState'Size use 64;

   --  A new WebRTCPeerConnection, like WebRTCPeerConnection.new () in GDScript.
   function Create return WebRTCPeerConnection'Class;

   procedure Set_Default_Extension (Extension_Class : Godot.StringName);

   function Initialize
     (Self          : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Configuration : Godot.Dictionary := Godot.Empty) return Godot.Global_Scope.Error;

   --  Initialize, raising Godot_Error unless the result is OK.
   procedure Initialize
     (Self          : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Configuration : Godot.Dictionary := Godot.Empty);

   function Create_Data_Channel
     (Self    : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Label   : Godot.GString;
      Options : Godot.Dictionary := Godot.Empty) return Godot.WebRTCDataChannel.WebRTCDataChannel'Class;

   function Create_Offer (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.Global_Scope.Error;

   --  Create_Offer, raising Godot_Error unless the result is OK.
   procedure Create_Offer (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection);

   function Set_Local_Description
     (Self       : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Type_Value : Godot.GString;
      Sdp        : Godot.GString) return Godot.Global_Scope.Error;

   --  Set_Local_Description, raising Godot_Error unless the result is OK.
   procedure Set_Local_Description
     (Self       : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Type_Value : Godot.GString;
      Sdp        : Godot.GString);

   function Set_Remote_Description
     (Self       : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Type_Value : Godot.GString;
      Sdp        : Godot.GString) return Godot.Global_Scope.Error;

   --  Set_Remote_Description, raising Godot_Error unless the result is OK.
   procedure Set_Remote_Description
     (Self       : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Type_Value : Godot.GString;
      Sdp        : Godot.GString);

   function Add_Ice_Candidate
     (Self  : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Media : Godot.GString;
      Index : Integer;
      Name  : Godot.GString) return Godot.Global_Scope.Error;

   --  Add_Ice_Candidate, raising Godot_Error unless the result is OK.
   procedure Add_Ice_Candidate
     (Self  : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Media : Godot.GString;
      Index : Integer;
      Name  : Godot.GString);

   function Poll (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.Global_Scope.Error;

   --  Poll, raising Godot_Error unless the result is OK.
   procedure Poll (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection);

   procedure Close (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection);

   function Get_Connection_State
     (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.WebRTCPeerConnection.ConnectionState;

   function Get_Gathering_State
     (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.WebRTCPeerConnection.GatheringState;

   function Get_Signaling_State
     (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.WebRTCPeerConnection.SignalingState;

   --  Make Extended, an Ada type derived from WebRTCPeerConnection, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WebRTCPeerConnection.WebRTCPeerConnection with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "WebRTCPeerConnection", Runs_In_Editor, Notification);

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

end Godot.WebRTCPeerConnection;
