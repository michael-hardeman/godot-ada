--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.WebRTCPeerConnection;
limited with Godot.WebRTCDataChannel;

package Godot.WebRTCPeerConnectionExtension is

   type WebRTCPeerConnectionExtension is new Godot.WebRTCPeerConnection.WebRTCPeerConnection with null record;

   --  A new WebRTCPeerConnectionExtension, like WebRTCPeerConnectionExtension.new () in GDScript.
   function Create return WebRTCPeerConnectionExtension'Class;

   --  Make Extended, an Ada type derived from WebRTCPeerConnectionExtension, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WebRTCPeerConnectionExtension.WebRTCPeerConnectionExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Connection_State :
        access function
          (Self : in out Extended)
          return Godot.WebRTCPeerConnection.ConnectionState := null;
      Get_Gathering_State :
        access function
          (Self : in out Extended)
          return Godot.WebRTCPeerConnection.GatheringState := null;
      Get_Signaling_State :
        access function
          (Self : in out Extended)
          return Godot.WebRTCPeerConnection.SignalingState := null;
      Initialize :
        access function
          (Self   : in out Extended;
           Config : Godot.Dictionary)
          return Godot.Global_Scope.Error := null;
      Create_Data_Channel :
        access function
          (Self   : in out Extended;
           Label  : Godot.GString;
           Config : Godot.Dictionary)
          return Godot.WebRTCDataChannel.WebRTCDataChannel'Class := null;
      Create_Offer :
        access function
          (Self : in out Extended)
          return Godot.Global_Scope.Error := null;
      Set_Remote_Description :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString;
           Sdp        : Godot.GString)
          return Godot.Global_Scope.Error := null;
      Set_Local_Description :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString;
           Sdp        : Godot.GString)
          return Godot.Global_Scope.Error := null;
      Add_Ice_Candidate :
        access function
          (Self            : in out Extended;
           Sdp_Mid_Name    : Godot.GString;
           Sdp_Mline_Index : Integer;
           Sdp_Name        : Godot.GString)
          return Godot.Global_Scope.Error := null;
      Poll :
        access function
          (Self : in out Extended)
          return Godot.Global_Scope.Error := null;
      Close :
        access procedure
          (Self : in out Extended) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.WebRTCPeerConnectionExtension;
