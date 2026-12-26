--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Godot.WebRTCDataChannel;
with Interfaces;
with System;
with Godot.Virtuals.WebRTCPeerConnectionExtension;

package body Godot.WebRTCPeerConnectionExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.WebRTCPeerConnectionExtension.WebRTCPeerConnectionExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return WebRTCPeerConnectionExtension'Class is
   begin
      return WebRTCPeerConnectionExtension'Class (Runtime.Construct_Object ("WebRTCPeerConnectionExtension",
        WebRTCPeerConnectionExtension'Tag));
   end Create;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Connection_State_Callback :
        access function
          (Self : in out Extended)
          return Godot.WebRTCPeerConnection.ConnectionState := Get_Connection_State;
      procedure Get_Connection_State_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Get_Connection_State
          (Extended, Get_Connection_State_Callback);
      Get_Gathering_State_Callback :
        access function
          (Self : in out Extended)
          return Godot.WebRTCPeerConnection.GatheringState := Get_Gathering_State;
      procedure Get_Gathering_State_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Get_Gathering_State
          (Extended, Get_Gathering_State_Callback);
      Get_Signaling_State_Callback :
        access function
          (Self : in out Extended)
          return Godot.WebRTCPeerConnection.SignalingState := Get_Signaling_State;
      procedure Get_Signaling_State_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Get_Signaling_State
          (Extended, Get_Signaling_State_Callback);
      Initialize_Callback :
        access function
          (Self   : in out Extended;
           Config : Godot.Dictionary)
          return Godot.Global_Scope.Error := Initialize;
      procedure Initialize_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Initialize
          (Extended, Initialize_Callback);
      Create_Data_Channel_Callback :
        access function
          (Self   : in out Extended;
           Label  : Godot.GString;
           Config : Godot.Dictionary)
          return Godot.WebRTCDataChannel.WebRTCDataChannel'Class := Create_Data_Channel;
      procedure Create_Data_Channel_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Create_Data_Channel
          (Extended, Create_Data_Channel_Callback);
      Create_Offer_Callback :
        access function
          (Self : in out Extended)
          return Godot.Global_Scope.Error := Create_Offer;
      procedure Create_Offer_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Create_Offer
          (Extended, Create_Offer_Callback);
      Set_Remote_Description_Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString;
           Sdp        : Godot.GString)
          return Godot.Global_Scope.Error := Set_Remote_Description;
      procedure Set_Remote_Description_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Set_Remote_Description
          (Extended, Set_Remote_Description_Callback);
      Set_Local_Description_Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString;
           Sdp        : Godot.GString)
          return Godot.Global_Scope.Error := Set_Local_Description;
      procedure Set_Local_Description_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Set_Local_Description
          (Extended, Set_Local_Description_Callback);
      Add_Ice_Candidate_Callback :
        access function
          (Self            : in out Extended;
           Sdp_Mid_Name    : Godot.GString;
           Sdp_Mline_Index : Integer;
           Sdp_Name        : Godot.GString)
          return Godot.Global_Scope.Error := Add_Ice_Candidate;
      procedure Add_Ice_Candidate_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Add_Ice_Candidate
          (Extended, Add_Ice_Candidate_Callback);
      Poll_Callback :
        access function
          (Self : in out Extended)
          return Godot.Global_Scope.Error := Poll;
      procedure Poll_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Poll
          (Extended, Poll_Callback);
      Close_Callback :
        access procedure
          (Self : in out Extended) := Close;
      procedure Close_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Close
          (Extended, Close_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Get_Connection_State /= null then
            Shared.Add_Virtual ("_get_connection_state", Get_Connection_State_Thunk'Unrestricted_Access);
         end if;
         if Get_Gathering_State /= null then
            Shared.Add_Virtual ("_get_gathering_state", Get_Gathering_State_Thunk'Unrestricted_Access);
         end if;
         if Get_Signaling_State /= null then
            Shared.Add_Virtual ("_get_signaling_state", Get_Signaling_State_Thunk'Unrestricted_Access);
         end if;
         if Initialize /= null then
            Shared.Add_Virtual ("_initialize", Initialize_Thunk'Unrestricted_Access);
         end if;
         if Create_Data_Channel /= null then
            Shared.Add_Virtual ("_create_data_channel", Create_Data_Channel_Thunk'Unrestricted_Access);
         end if;
         if Create_Offer /= null then
            Shared.Add_Virtual ("_create_offer", Create_Offer_Thunk'Unrestricted_Access);
         end if;
         if Set_Remote_Description /= null then
            Shared.Add_Virtual ("_set_remote_description", Set_Remote_Description_Thunk'Unrestricted_Access);
         end if;
         if Set_Local_Description /= null then
            Shared.Add_Virtual ("_set_local_description", Set_Local_Description_Thunk'Unrestricted_Access);
         end if;
         if Add_Ice_Candidate /= null then
            Shared.Add_Virtual ("_add_ice_candidate", Add_Ice_Candidate_Thunk'Unrestricted_Access);
         end if;
         if Poll /= null then
            Shared.Add_Virtual ("_poll", Poll_Thunk'Unrestricted_Access);
         end if;
         if Close /= null then
            Shared.Add_Virtual ("_close", Close_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("WebRTCPeerConnectionExtension",
        Godot.WebRTCPeerConnectionExtension.WebRTCPeerConnectionExtension'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.WebRTCPeerConnectionExtension;
