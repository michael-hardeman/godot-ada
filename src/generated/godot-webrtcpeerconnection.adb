--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.WebRTCDataChannel;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      return WebRTCPeerConnection'Class (Runtime.Construct_Object ("WebRTCPeerConnection", WebRTCPeerConnection'Tag,
        Counted => True));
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
      Runtime.Call (Initialize_Bind, "WebRTCPeerConnection", "initialize", 2625064318, Godot.Handle (Self),
         [Configuration.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Initialize;

   Create_Data_Channel_Bind : Runtime.Method_Cache;

   function Create_Data_Channel
     (Self    : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Label   : Godot.GString;
      Options : Godot.Dictionary := Godot.Empty) return Godot.WebRTCDataChannel.WebRTCDataChannel'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Data_Channel_Bind, "WebRTCPeerConnection", "create_data_channel", 1288557393,
         Godot.Handle (Self), [Label.Value.Native'Address, Options.Value.Native'Address], Result'Address);
      return Godot.WebRTCDataChannel.WebRTCDataChannel'Class (Runtime.Wrap (Result,
         Godot.WebRTCDataChannel.WebRTCDataChannel'Tag, Counted => True, Owned => True));
   end Create_Data_Channel;

   Create_Offer_Bind : Runtime.Method_Cache;

   function Create_Offer (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Offer_Bind, "WebRTCPeerConnection", "create_offer", 166280745, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Offer;

   Set_Local_Description_Bind : Runtime.Method_Cache;

   function Set_Local_Description
     (Self       : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Type_Value : Godot.GString;
      Sdp        : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Local_Description_Bind, "WebRTCPeerConnection", "set_local_description", 852856452,
         Godot.Handle (Self), [Type_Value.Value.Native'Address, Sdp.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Set_Local_Description;

   Set_Remote_Description_Bind : Runtime.Method_Cache;

   function Set_Remote_Description
     (Self       : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Type_Value : Godot.GString;
      Sdp        : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Remote_Description_Bind, "WebRTCPeerConnection", "set_remote_description", 852856452,
         Godot.Handle (Self), [Type_Value.Value.Native'Address, Sdp.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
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
         Godot.Handle (Self), [Media.Value.Native'Address, Index_Argument'Address, Name.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Add_Ice_Candidate;

   Poll_Bind : Runtime.Method_Cache;

   function Poll (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Poll_Bind, "WebRTCPeerConnection", "poll", 166280745, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Poll;

   Close_Bind : Runtime.Method_Cache;

   procedure Close (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) is
   begin
      Runtime.Call (Close_Bind, "WebRTCPeerConnection", "close", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Close;

   Get_Connection_State_Bind : Runtime.Method_Cache;

   function Get_Connection_State
     (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.WebRTCPeerConnection.ConnectionState is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Connection_State_Bind, "WebRTCPeerConnection", "get_connection_state", 2275710506,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.WebRTCPeerConnection.ConnectionState'Enum_Val (Result);
   end Get_Connection_State;

   Get_Gathering_State_Bind : Runtime.Method_Cache;

   function Get_Gathering_State
     (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.WebRTCPeerConnection.GatheringState is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Gathering_State_Bind, "WebRTCPeerConnection", "get_gathering_state", 4262591401,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.WebRTCPeerConnection.GatheringState'Enum_Val (Result);
   end Get_Gathering_State;

   Get_Signaling_State_Bind : Runtime.Method_Cache;

   function Get_Signaling_State
     (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.WebRTCPeerConnection.SignalingState is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Signaling_State_Bind, "WebRTCPeerConnection", "get_signaling_state", 3342956226,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.WebRTCPeerConnection.SignalingState'Enum_Val (Result);
   end Get_Signaling_State;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "WebRTCPeerConnection", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("WebRTCPeerConnection", Godot.WebRTCPeerConnection.WebRTCPeerConnection'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.WebRTCPeerConnection;
