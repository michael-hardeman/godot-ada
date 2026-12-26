--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.WebRTCDataChannel;
with System;

package Godot.WebRTCDataChannelExtension is

   type WebRTCDataChannelExtension is new Godot.WebRTCDataChannel.WebRTCDataChannel with null record;

   --  A new WebRTCDataChannelExtension, like WebRTCDataChannelExtension.new () in GDScript.
   function Create return WebRTCDataChannelExtension'Class;

   --  Make Extended, an Ada type derived from WebRTCDataChannelExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Packet :
        access function
          (Self          : in out Extended;
           R_Buffer      : System.Address;
           R_Buffer_Size : System.Address)
          return Godot.Global_Scope.Error := null;
      Put_Packet :
        access function
          (Self        : in out Extended;
           Buffer      : System.Address;
           Buffer_Size : Integer)
          return Godot.Global_Scope.Error := null;
      Get_Available_Packet_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Max_Packet_Size :
        access function
          (Self : in out Extended)
          return Integer := null;
      Poll :
        access function
          (Self : in out Extended)
          return Godot.Global_Scope.Error := null;
      Close :
        access procedure
          (Self : in out Extended) := null;
      Set_Write_Mode :
        access procedure
          (Self       : in out Extended;
           Write_Mode : Godot.WebRTCDataChannel.WriteMode) := null;
      Get_Write_Mode :
        access function
          (Self : in out Extended)
          return Godot.WebRTCDataChannel.WriteMode := null;
      Was_String_Packet :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Ready_State :
        access function
          (Self : in out Extended)
          return Godot.WebRTCDataChannel.ChannelState := null;
      Get_Label :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Is_Ordered :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Id :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Max_Packet_Life_Time :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Max_Retransmits :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Protocol :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Is_Negotiated :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Buffered_Amount :
        access function
          (Self : in out Extended)
          return Integer := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.WebRTCDataChannelExtension;
