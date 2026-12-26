--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.WebRTCDataChannel;
with Interfaces;
with System;

package body Godot.WebRTCPeerConnection is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.WebRTCPeerConnection.WebRTCPeerConnection do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return WebRTCPeerConnection'Class is
   begin
      return WebRTCPeerConnection'Class (Runtime.Construct_Object ("WebRTCPeerConnection", WebRTCPeerConnection'Tag));
   end Create;

   Set_Default_Extension_Bind : Runtime.Method_Cache;

   procedure Set_Default_Extension (Extension_Class : Godot.StringName) is
   begin
      Runtime.Call (Set_Default_Extension_Bind, "WebRTCPeerConnection", "set_default_extension", 3304788590,
         System.Null_Address, [Extension_Class.Value.Native'Address], System.Null_Address);
   end Set_Default_Extension;

   Initialize_Bind : Runtime.Method_Cache;

   function Initialize
     (Self          : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Configuration : Godot.Dictionary := Godot.Empty) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Initialize_Bind, "WebRTCPeerConnection", "initialize", 2625064318,
         Runtime.Not_Null (Godot.Handle (Self)), [Configuration.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Initialize;

   procedure Initialize
     (Self          : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Configuration : Godot.Dictionary := Godot.Empty) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Initialize (Self => Self, Configuration => Configuration);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebRTCPeerConnection.initialize: " & Status_Of_Call'Image;
      end if;
   end Initialize;

   Create_Data_Channel_Bind : Runtime.Method_Cache;

   function Create_Data_Channel
     (Self    : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Label   : Godot.GString;
      Options : Godot.Dictionary := Godot.Empty) return Godot.WebRTCDataChannel.WebRTCDataChannel'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Data_Channel_Bind, "WebRTCPeerConnection", "create_data_channel", 1288557393,
         Runtime.Not_Null (Godot.Handle (Self)), [Label.Value.Native'Address, Options.Value.Native'Address],
         Result'Address);
      return Godot.WebRTCDataChannel.WebRTCDataChannel'Class (Runtime.Wrap (Result,
         Godot.WebRTCDataChannel.WebRTCDataChannel'Tag, Owned => True));
   end Create_Data_Channel;

   Create_Offer_Bind : Runtime.Method_Cache;

   function Create_Offer (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Offer_Bind, "WebRTCPeerConnection", "create_offer", 166280745,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Offer;

   procedure Create_Offer (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Create_Offer (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebRTCPeerConnection.create_offer: " & Status_Of_Call'Image;
      end if;
   end Create_Offer;

   Set_Local_Description_Bind : Runtime.Method_Cache;

   function Set_Local_Description
     (Self       : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Type_Value : Godot.GString;
      Sdp        : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Local_Description_Bind, "WebRTCPeerConnection", "set_local_description", 852856452,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value.Value.Native'Address, Sdp.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Set_Local_Description;

   procedure Set_Local_Description
     (Self       : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Type_Value : Godot.GString;
      Sdp        : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Set_Local_Description (Self => Self,
        Type_Value => Type_Value, Sdp => Sdp);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebRTCPeerConnection.set_local_description: " & Status_Of_Call'Image;
      end if;
   end Set_Local_Description;

   Set_Remote_Description_Bind : Runtime.Method_Cache;

   function Set_Remote_Description
     (Self       : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Type_Value : Godot.GString;
      Sdp        : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Remote_Description_Bind, "WebRTCPeerConnection", "set_remote_description", 852856452,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value.Value.Native'Address, Sdp.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Set_Remote_Description;

   procedure Set_Remote_Description
     (Self       : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Type_Value : Godot.GString;
      Sdp        : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Set_Remote_Description (Self => Self,
        Type_Value => Type_Value, Sdp => Sdp);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebRTCPeerConnection.set_remote_description: " & Status_Of_Call'Image;
      end if;
   end Set_Remote_Description;

   Add_Ice_Candidate_Bind : Runtime.Method_Cache;

   function Add_Ice_Candidate
     (Self  : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Media : Godot.GString;
      Index : Integer;
      Name  : Godot.GString) return Godot.Global_Scope.Error is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Ice_Candidate_Bind, "WebRTCPeerConnection", "add_ice_candidate", 3958950400,
         Runtime.Not_Null (Godot.Handle (Self)), [Media.Value.Native'Address, Index_Argument'Address,
         Name.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Add_Ice_Candidate;

   procedure Add_Ice_Candidate
     (Self  : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Media : Godot.GString;
      Index : Integer;
      Name  : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Add_Ice_Candidate (Self => Self, Media => Media,
        Index => Index, Name => Name);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebRTCPeerConnection.add_ice_candidate: " & Status_Of_Call'Image;
      end if;
   end Add_Ice_Candidate;

   Poll_Bind : Runtime.Method_Cache;

   function Poll (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Poll_Bind, "WebRTCPeerConnection", "poll", 166280745, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Poll;

   procedure Poll (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Poll (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebRTCPeerConnection.poll: " & Status_Of_Call'Image;
      end if;
   end Poll;

   Close_Bind : Runtime.Method_Cache;

   procedure Close (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) is
   begin
      Runtime.Call (Close_Bind, "WebRTCPeerConnection", "close", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Close;

   Get_Connection_State_Bind : Runtime.Method_Cache;

   function Get_Connection_State
     (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.WebRTCPeerConnection.ConnectionState is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Connection_State_Bind, "WebRTCPeerConnection", "get_connection_state", 2275710506,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.WebRTCPeerConnection.ConnectionState'Enum_Val (Result);
   end Get_Connection_State;

   Get_Gathering_State_Bind : Runtime.Method_Cache;

   function Get_Gathering_State
     (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.WebRTCPeerConnection.GatheringState is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Gathering_State_Bind, "WebRTCPeerConnection", "get_gathering_state", 4262591401,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.WebRTCPeerConnection.GatheringState'Enum_Val (Result);
   end Get_Gathering_State;

   Get_Signaling_State_Bind : Runtime.Method_Cache;

   function Get_Signaling_State
     (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.WebRTCPeerConnection.SignalingState is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Signaling_State_Bind, "WebRTCPeerConnection", "get_signaling_state", 3342956226,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.WebRTCPeerConnection.SignalingState'Enum_Val (Result);
   end Get_Signaling_State;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("WebRTCPeerConnection", Godot.WebRTCPeerConnection.WebRTCPeerConnection'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.WebRTCPeerConnection;
