--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.MultiplayerPeer;
with Godot.Properties;
with Godot.Signals;
with System;

package Godot.MultiplayerPeerExtension is

   --  Class that can be inherited to implement custom multiplayer API networking layers via GDExtension.
   --
   --  This class is designed to be inherited from a GDExtension plugin to implement custom networking layers for
   --  the multiplayer API (such as WebRTC). All the methods below must be implemented to have a working custom
   --  multiplayer implementation. See also MultiplayerAPI.
   type MultiplayerPeerExtension is new Godot.MultiplayerPeer.MultiplayerPeer with null record;

   --  A new MultiplayerPeerExtension, like MultiplayerPeerExtension.new () in GDScript.
   function Create return MultiplayerPeerExtension'Class;

   --  Make Extended, an Ada type derived from MultiplayerPeerExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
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
      --  Called when a packet needs to be received by the MultiplayerAPI, with R_Buffer_Size being the size
      --  of the binary R_Buffer in bytes.
      Get_Packet :
        access function
          (Self          : in out Extended;
           R_Buffer      : System.Address;
           R_Buffer_Size : System.Address)
          return Godot.Global_Scope.Error := null;
      --  Called when a packet needs to be sent by the MultiplayerAPI, with Buffer_Size being the size of the
      --  binary Buffer in bytes.
      Put_Packet :
        access function
          (Self        : in out Extended;
           Buffer      : System.Address;
           Buffer_Size : Integer)
          return Godot.Global_Scope.Error := null;
      --  Called when the available packet count is internally requested by the MultiplayerAPI.
      Get_Available_Packet_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Called when the maximum allowed packet size (in bytes) is requested by the MultiplayerAPI.
      Get_Max_Packet_Size :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Called when a packet needs to be received by the MultiplayerAPI, if Get_Packet isn't implemented.
      --  Use this when extending this class via GDScript.
      Get_Packet_Script :
        access function
          (Self : in out Extended)
          return Godot.PackedByteArray := null;
      --  Called when a packet needs to be sent by the MultiplayerAPI, if Put_Packet isn't implemented. Use
      --  this when extending this class via GDScript.
      Put_Packet_Script :
        access function
          (Self   : in out Extended;
           Buffer : Godot.PackedByteArray)
          return Godot.Global_Scope.Error := null;
      --  Called to get the channel over which the next available packet was received. See
      --  MultiplayerPeer.Get_Packet_Channel.
      Get_Packet_Channel :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Called to get the transfer mode the remote peer used to send the next available packet. See
      --  MultiplayerPeer.Get_Packet_Mode.
      Get_Packet_Mode :
        access function
          (Self : in out Extended)
          return Godot.MultiplayerPeer.TransferMode := null;
      --  Called when the channel to use is set for this MultiplayerPeer (see
      --  MultiplayerPeer.transfer_channel).
      Set_Transfer_Channel :
        access procedure
          (Self    : in out Extended;
           Channel : Integer) := null;
      --  Called when the transfer channel to use is read on this MultiplayerPeer (see
      --  MultiplayerPeer.transfer_channel).
      Get_Transfer_Channel :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Called when the transfer mode is set on this MultiplayerPeer (see MultiplayerPeer.transfer_mode).
      Set_Transfer_Mode :
        access procedure
          (Self : in out Extended;
           Mode : Godot.MultiplayerPeer.TransferMode) := null;
      --  Called when the transfer mode to use is read on this MultiplayerPeer (see
      --  MultiplayerPeer.transfer_mode).
      Get_Transfer_Mode :
        access function
          (Self : in out Extended)
          return Godot.MultiplayerPeer.TransferMode := null;
      --  Called when the target peer to use is set for this MultiplayerPeer (see
      --  MultiplayerPeer.Set_Target_Peer).
      Set_Target_Peer :
        access procedure
          (Self : in out Extended;
           Peer : Integer) := null;
      --  Called when the ID of the MultiplayerPeer who sent the most recent packet is requested (see
      --  MultiplayerPeer.Get_Packet_Peer).
      Get_Packet_Peer :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Called when the "is server" status is requested on the MultiplayerAPI. See MultiplayerAPI.Is_Server.
      Is_Server :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Called when the MultiplayerAPI is polled. See MultiplayerAPI.Poll.
      Poll :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the multiplayer peer should be immediately closed (see MultiplayerPeer.Close).
      Close :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the connected Peer should be forcibly disconnected (see
      --  MultiplayerPeer.Disconnect_Peer).
      Disconnect_Peer :
        access procedure
          (Self  : in out Extended;
           Peer  : Integer;
           Force : Boolean) := null;
      --  Called when the unique ID of this MultiplayerPeer is requested (see MultiplayerPeer.Get_Unique_Id).
      --  The value must be between 1 and 2147483647.
      Get_Unique_Id :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Called when the "refuse new connections" status is set on this MultiplayerPeer (see
      --  MultiplayerPeer.refuse_new_connections).
      Set_Refuse_New_Connections :
        access procedure
          (Self   : in out Extended;
           Enable : Boolean) := null;
      --  Called when the "refuse new connections" status is requested on this MultiplayerPeer (see
      --  MultiplayerPeer.refuse_new_connections).
      Is_Refusing_New_Connections :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Called to check if the server can act as a relay in the current configuration. See
      --  MultiplayerPeer.Is_Server_Relay_Supported.
      Is_Server_Relay_Supported :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Called when the connection status is requested on the MultiplayerPeer (see
      --  MultiplayerPeer.Get_Connection_Status).
      Get_Connection_Status :
        access function
          (Self : in out Extended)
          return Godot.MultiplayerPeer.ConnectionStatus := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "MultiplayerPeerExtension", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.MultiplayerPeerExtension;
