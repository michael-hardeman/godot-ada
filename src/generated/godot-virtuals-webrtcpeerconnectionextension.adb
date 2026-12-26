--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.WebRTCPeerConnectionExtension is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Get_Connection_State (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.WebRTCPeerConnection.ConnectionState := Callback (Self);
      begin
         Stored := Godot.WebRTCPeerConnection.ConnectionState'Enum_Rep (Value);
      end;
   end Get_Connection_State;

   procedure Get_Gathering_State (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.WebRTCPeerConnection.GatheringState := Callback (Self);
      begin
         Stored := Godot.WebRTCPeerConnection.GatheringState'Enum_Rep (Value);
      end;
   end Get_Gathering_State;

   procedure Get_Signaling_State (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.WebRTCPeerConnection.SignalingState := Callback (Self);
      begin
         Stored := Godot.WebRTCPeerConnection.SignalingState'Enum_Rep (Value);
      end;
   end Get_Signaling_State;

   procedure Initialize (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.Dictionary_At (Registry.Argument (Arguments, 1)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Initialize;

   procedure Create_Data_Channel (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.WebRTCDataChannel.WebRTCDataChannel'Class := Callback (Self,
           Godot.GString_At (Registry.Argument (Arguments, 1)), Godot.Dictionary_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Godot.Handle (Value);
         if Stored /= System.Null_Address then
            Runtime.Reference (Stored);  --  The engine takes this reference.
         end if;
      end;
   end Create_Data_Channel;

   procedure Create_Offer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self);
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Create_Offer;

   procedure Set_Remote_Description (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self, Godot.GString_At (Registry.Argument (Arguments,
           1)), Godot.GString_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Set_Remote_Description;

   procedure Set_Local_Description (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self, Godot.GString_At (Registry.Argument (Arguments,
           1)), Godot.GString_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Set_Local_Description;

   procedure Add_Ice_Candidate (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Sdp_Mline_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self, Godot.GString_At (Registry.Argument (Arguments,
           1)), Integer (Sdp_Mline_Index_Value), Godot.GString_At (Registry.Argument (Arguments, 3)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Add_Ice_Candidate;

   procedure Poll (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self);
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Poll;

   procedure Close (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Close;

end Godot.Virtuals.WebRTCPeerConnectionExtension;
