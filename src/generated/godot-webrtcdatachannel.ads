--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PacketPeer;
with Godot.Properties;
with Godot.Signals;

package Godot.WebRTCDataChannel is

   type WebRTCDataChannel is new Godot.PacketPeer.PacketPeer with null record;

   type WriteMode is
      --  Tells the channel to send data over this channel as text. An external peer (non-Godot) would receive
      --  this as a string.
     (WRITE_MODE_TEXT,
      --  Tells the channel to send data over this channel as binary. An external peer (non-Godot) would
      --  receive this as array buffer or blob.
      WRITE_MODE_BINARY);
   for WriteMode use
     (WRITE_MODE_TEXT => 0,
      WRITE_MODE_BINARY => 1);
   for WriteMode'Size use 64;

   type ChannelState is
      --  The channel was created, but it's still trying to connect.
     (STATE_CONNECTING,
      --  The channel is currently open, and data can flow over it.
      STATE_OPEN,
      --  The channel is being closed, no new messages will be accepted, but those already in queue will be
      --  flushed.
      STATE_CLOSING,
      --  The channel was closed, or connection failed.
      STATE_CLOSED);
   for ChannelState use
     (STATE_CONNECTING => 0,
      STATE_OPEN => 1,
      STATE_CLOSING => 2,
      STATE_CLOSED => 3);
   for ChannelState'Size use 64;

   --  Reserved, but not used for now.
   function Poll (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Godot.Global_Scope.Error;

   --  Poll, raising Godot_Error unless the result is OK.
   procedure Poll (Self : Godot.WebRTCDataChannel.WebRTCDataChannel);

   --  Closes this data channel, notifying the other peer.
   procedure Close (Self : Godot.WebRTCDataChannel.WebRTCDataChannel);

   --  Returns true if the last received packet was transferred as text. See write_mode.
   function Was_String_Packet (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Boolean;

   --  The transfer mode to use when sending outgoing packet. Either text or binary.
   procedure Set_Write_Mode
     (Self       : Godot.WebRTCDataChannel.WebRTCDataChannel;
      Write_Mode : Godot.WebRTCDataChannel.WriteMode);

   --  The transfer mode to use when sending outgoing packet. Either text or binary.
   function Get_Write_Mode
     (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Godot.WebRTCDataChannel.WriteMode;

   --  Returns the current state of this channel.
   function Get_Ready_State
     (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Godot.WebRTCDataChannel.ChannelState;

   --  Returns the label assigned to this channel during creation.
   function Get_Label (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Godot.GString;

   --  Returns true if this channel was created with ordering enabled (default).
   function Is_Ordered (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Boolean;

   --  Returns the ID assigned to this channel during creation (or auto-assigned during negotiation).
   --  If the channel is not negotiated out-of-band the ID will only be available after the connection is
   --  established (will return 65535 until then).
   function Get_Id (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Integer;

   --  Returns the maxPacketLifeTime value assigned to this channel during creation.
   --  Will be 65535 if not specified.
   function Get_Max_Packet_Life_Time (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Integer;

   --  Returns the maxRetransmits value assigned to this channel during creation.
   --  Will be 65535 if not specified.
   function Get_Max_Retransmits (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Integer;

   --  Returns the sub-protocol assigned to this channel during creation. An empty string if not specified.
   function Get_Protocol (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Godot.GString;

   --  Returns true if this channel was created with out-of-band configuration.
   function Is_Negotiated (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Boolean;

   --  Returns the number of bytes currently queued to be sent over this channel.
   function Get_Buffered_Amount (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Integer;

   --  Make Extended, an Ada type derived from WebRTCDataChannel, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WebRTCDataChannel.WebRTCDataChannel with private;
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
        (Extended, Name, "WebRTCDataChannel", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.WebRTCDataChannel;
